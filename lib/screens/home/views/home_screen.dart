import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pizza_app/components/cart_items.dart';
import 'package:pizza_app/screens/home/blocs/bloc/get_pizza_bloc_bloc.dart';
import 'package:pizza_app/screens/home/views/add_to_cart_button.dart';
import 'package:pizza_app/screens/home/views/cart.dart';
import 'package:pizza_app/screens/home/views/details_screen.dart';
import 'package:user_repository/user_repository.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      drawer: Drawer(
        child: StreamBuilder<MyUser?>(
          stream: context.read<UserRepository>().user,
          initialData: context
              .read<UserRepository>()
              .currentUser, // ✅ التعديل الوحيد
          builder: (context, snapshot) {
            final myUser = snapshot.data;

            return ListView(
              padding: EdgeInsets.zero,
              children: [
                SafeArea(
                  child: ListTile(
                    title: Text(
                      myUser?.name ?? "No Name",
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      myUser?.email ?? "No Email",
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 16,
                      ),
                    ),
                    leading: const CircleAvatar(
                      backgroundColor: Colors.grey,
                      child: Icon(Icons.person, size: 40, color: Colors.white),
                    ),
                  ),
                ),
                Divider(),
                ListTile(
                  leading: const Icon(Icons.settings),
                  title: const Text('Settings'),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.info),
                  title: const Text('Info'),
                  onTap: () {},
                ),
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text('Sign Out'),
                  onTap: () async {
                    bool confirm =
                        await showDialog<bool>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Center(child: Text('Sign Out')),
                            content: const Text(
                              'Are you sure you want to sign out?',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 15,
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () =>
                                    Navigator.of(context).pop(false),
                                child: const Text(
                                  'Cancel',
                                  style: TextStyle(fontSize: 18),
                                ),
                              ),
                              TextButton(
                                onPressed: () =>
                                    Navigator.of(context).pop(true),
                                child: const Text(
                                  'Sign Out',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.red,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ) ??
                        false;

                    if (confirm) {
                      Navigator.pop(context);
                      await context.read<UserRepository>().logOut();
                    }
                  },
                ),
              ],
            );
          },
        ),
      ),
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Image.asset('assets/8.png', scale: 15),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text(
          'Pizza',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 30),
        ),
        actions: [
          ValueListenableBuilder<List<CartItem>>(
            valueListenable: cartItemsNotifier,
            builder: (context, cartItems, _) {
              return Stack(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Cart()),
                      );
                    },
                    icon: const Icon(CupertinoIcons.cart),
                  ),
                  if (cartItems.isNotEmpty)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 20,
                          minHeight: 20,
                        ),
                        child: Center(
                          child: Text(
                            '${cartItems.fold<int>(0, (sum, item) => sum + item.quantity)}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<GetPizzaBlocBloc, GetPizzaBlocState>(
        builder: (context, state) {
          if (state is GetPizzaBlocSuccess) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Popular Pizzas',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 180,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.pizzas.length,
                      itemBuilder: (context, index) {
                        final pizza = state.pizzas[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    DetailsScreen(pizza: pizza),
                              ),
                            );
                          },
                          child: Container(
                            width: 140,
                            margin: const EdgeInsets.only(right: 16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withValues(alpha: 0.3),
                                  blurRadius: 5,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.asset(
                                    'assets/1.png',
                                    height: 100,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  pizza.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'JOD ${(pizza.price - (pizza.price * pizza.discount / 100))}',
                                  style: TextStyle(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 9 / 17,
                        ),
                    itemCount: state.pizzas.length,
                    itemBuilder: (context, i) {
                      final pizza = state.pizzas[i];
                      return Material(
                        elevation: 3,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    DetailsScreen(pizza: pizza),
                              ),
                            );
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset('assets/1.png'),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12.0,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        color: pizza.isVeg
                                            ? Colors.green
                                            : Colors.red,
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 4,
                                          vertical: 8,
                                        ),
                                        child: Text(
                                          pizza.isVeg ? 'VEG' : 'NoN-VEG',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.green.shade100,
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 4,
                                          vertical: 8,
                                        ),
                                        child: Text(
                                          pizza.spicy == 1
                                              ? '🌶 BlAND'
                                              : pizza.spicy == 2
                                              ? "🌶 BALANCE"
                                              : "🌶 SPICY",
                                          style: TextStyle(
                                            color: pizza.spicy == 1
                                                ? Colors.green
                                                : pizza.spicy == 2
                                                ? Colors.orange
                                                : Colors.red,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12.0,
                                ),
                                child: Text(
                                  pizza.name,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12.0,
                                ),
                                child: Text(
                                  pizza.description,
                                  style: TextStyle(
                                    color: Colors.grey.shade900,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12.0,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          'JOD ${(pizza.price - (pizza.price * pizza.discount / 100))}',
                                          style: TextStyle(
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          'JOD ${pizza.price}',
                                          style: TextStyle(
                                            color: Colors.grey.shade500,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700,
                                            decoration:
                                                TextDecoration.lineThrough,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12.0,
                                  vertical: 8.0,
                                ),
                                child: Center(
                                  child: AddToCartButton(
                                    itemId: pizza.pizzaId,
                                    itemName: pizza.name,
                                    itemPrice: pizza.price.toDouble(),
                                    initNumber: 0,
                                    minNumber: 0,
                                    maxNumber: 10,
                                    backgroundColor: Theme.of(
                                      context,
                                    ).colorScheme.surface,
                                    buttonFillColor: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                    buttonIconColor: Colors.white,
                                    counterCallback: (qty) {
                                      final existingItem = cartItemsNotifier
                                          .value
                                          .firstWhere(
                                            (item) => item.id == pizza.pizzaId,
                                            orElse: () => CartItem(
                                              id: pizza.pizzaId,
                                              name: pizza.name,
                                              image: 'assets/1.png',
                                              price: pizza.price.toDouble(),
                                            ),
                                          );
                                      if (!cartItemsNotifier.value.contains(
                                        existingItem,
                                      )) {
                                        existingItem.quantity = qty;
                                        cartItemsNotifier.value = [
                                          ...cartItemsNotifier.value,
                                          existingItem,
                                        ];
                                      } else {
                                        existingItem.quantity = qty;
                                        cartItemsNotifier.value = [
                                          ...cartItemsNotifier.value,
                                        ];
                                      }
                                    },
                                    increaseCallback: (qty) {},
                                    decreaseCallback: (qty) {},
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          } else if (state is GetPizzaBlocLoading) {
            return const Center(child: CircularProgressIndicator());
          } else {
            return const Center(child: Text('An error has occured'));
          }
        },
      ),
    );
  }
}
