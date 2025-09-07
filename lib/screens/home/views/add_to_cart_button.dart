import 'package:flutter/material.dart';
import 'package:pizza_app/components/cart_items.dart';

class AddToCartButton extends StatefulWidget {
  final String itemId;
  final String itemName;
  final double itemPrice;
  final int initNumber;
  final int minNumber;
  final int maxNumber;
  final Color backgroundColor;
  final Color buttonFillColor;
  final Color buttonIconColor;
  final Function(int) counterCallback;
  final Function(int) increaseCallback;
  final Function(int) decreaseCallback;

  const AddToCartButton({
    super.key,
    required this.itemId,
    required this.itemName,
    required this.itemPrice,
    required this.initNumber,
    required this.minNumber,
    required this.maxNumber,
    required this.backgroundColor,
    required this.buttonFillColor,
    required this.buttonIconColor,
    required this.counterCallback,
    required this.increaseCallback,
    required this.decreaseCallback,
  });

  @override
  State<AddToCartButton> createState() => _AddToCartButtonState();
}

class _AddToCartButtonState extends State<AddToCartButton> {
  late int quantity;

  @override
  void initState() {
    super.initState();
    quantity = widget.initNumber;

    // Listener يتابع فقط التغييرات المتعلقة بهذا العنصر
    cartItemsNotifier.addListener(_updateQuantityFromCart);
  }

  void _updateQuantityFromCart() {
    final itemExists = cartItemsNotifier.value.any(
      (item) => item.id == widget.itemId,
    );

    if (!itemExists) {
      // العنصر غير موجود في الكارت → quantity = 0
      if (quantity != 0) {
        setState(() {
          quantity = 0;
        });
      }
    } else {
      // العنصر موجود → نحدث quantity
      final existingItem = cartItemsNotifier.value.firstWhere(
        (item) => item.id == widget.itemId,
      );

      if (quantity != existingItem.quantity) {
        setState(() {
          quantity = existingItem.quantity;
        });
      }
    }
  }

  void increase() {
    if (quantity < widget.maxNumber) {
      setState(() => quantity++);
      widget.counterCallback(quantity);
      widget.increaseCallback(quantity);
    }
  }

  void decrease() {
    if (quantity > widget.minNumber) {
      setState(() => quantity--);
      widget.counterCallback(quantity);
      widget.decreaseCallback(quantity);
    }
  }

  @override
  void dispose() {
    cartItemsNotifier.removeListener(_updateQuantityFromCart);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (quantity == 0) {
      return InkWell(
        onTap: increase,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text(
            "Add to Cart",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.remove),
              onPressed: decrease,
              color: Colors.white,
              constraints: const BoxConstraints(minWidth: 1, minHeight: 1),
              padding: EdgeInsets.zero,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Text(
              "$quantity",
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.add),
              onPressed: increase,
              color: Colors.white,
              constraints: const BoxConstraints(minWidth: 10, minHeight: 10),
              padding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }
}
