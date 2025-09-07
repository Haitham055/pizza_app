import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pizza_app/components/cart_items.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  double getTotal() {
    return cartItemsNotifier.value.fold<double>(
      0.0,
      (total, item) => total + (item.price * item.quantity),
    );
  }

  Future<void> saveCartToFirebase({
    required String name,
    required String address,
    required String phone,
    required String omraNumber,
  }) async {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    final cartCollection = FirebaseFirestore.instance.collection('carts');

    final cartData = cartItemsNotifier.value
        .map(
          (item) => {
            'id': item.id,
            'name': item.name,
            'image': item.image,
            'price': item.price,
            'quantity': item.quantity,
          },
        )
        .toList();

    await cartCollection.doc(userId).set({
      'items': cartData,
      'total': getTotal(),
      'timestamp': FieldValue.serverTimestamp(),
      'name': name,
      'address': address,
      'phone': phone,
      'omraNumber': omraNumber,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: ValueListenableBuilder<List<CartItem>>(
        valueListenable: cartItemsNotifier,
        builder: (context, cartItems, _) {
          if (cartItems.isEmpty) {
            return const Center(child: Text('Your cart is empty'));
          }
          return ListView.builder(
            itemCount: cartItems.length,
            itemBuilder: (context, index) {
              final item = cartItems[index];
              return Dismissible(
                key: Key(item.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (direction) {
                  cartItemsNotifier.value = List.from(cartItemsNotifier.value)
                    ..removeAt(index);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${item.name} removed from cart')),
                  );
                },
                child: ListTile(
                  leading: Image.asset(item.image, width: 50, height: 50),
                  title: Text(item.name),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          // زر إنقاص الكمية
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: () {
                              if (item.quantity > 1) {
                                setState(() {
                                  item.quantity -= 1;
                                  cartItemsNotifier.value = List.from(
                                    cartItemsNotifier.value,
                                  );
                                });
                              }
                            },
                          ),
                          Text('${item.quantity}'),
                          // زر زيادة الكمية
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline),
                            onPressed: () {
                              setState(() {
                                item.quantity += 1;
                                cartItemsNotifier.value = List.from(
                                  cartItemsNotifier.value,
                                );
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  trailing: Text(
                    'JOD ${(item.price * item.quantity).toStringAsFixed(2)}',
                  ),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: ValueListenableBuilder<List<CartItem>>(
        valueListenable: cartItemsNotifier,
        builder: (context, cartItems, _) {
          if (cartItems.isEmpty) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Total: JOD ${getTotal().toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    final nameController = TextEditingController();
                    final addressController = TextEditingController();
                    final phoneController = TextEditingController();
                    final omraNumberController = TextEditingController();

                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text('Enter your details'),
                          content: SingleChildScrollView(
                            child: Column(
                              children: [
                                TextField(
                                  controller: nameController,
                                  decoration: const InputDecoration(
                                    labelText: 'Name',
                                  ),
                                ),
                                TextField(
                                  controller: addressController,
                                  decoration: const InputDecoration(
                                    labelText: 'Address',
                                  ),
                                ),
                                TextField(
                                  controller: phoneController,
                                  decoration: const InputDecoration(
                                    labelText: 'Phone Number',
                                  ),
                                  keyboardType: TextInputType.phone,
                                ),
                                TextField(
                                  controller: omraNumberController,
                                  decoration: const InputDecoration(
                                    labelText: 'Omra Number',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () async {
                                await saveCartToFirebase(
                                  name: nameController.text,
                                  address: addressController.text,
                                  phone: phoneController.text,
                                  omraNumber: omraNumberController.text,
                                );

                                // مسح الكارت
                                cartItemsNotifier.value = [];

                                Navigator.of(context).pop(); // إغلاق الديالوج
                                Navigator.of(context).pop(); // العودة للهوم

                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Order sent successfully!'),
                                  ),
                                );
                              },
                              child: const Text('Done'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  child: const Text('Confirm Order'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
