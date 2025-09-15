import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pizza_app/components/cart_items.dart';
import 'package:pizza_app/screens/home/blocs/pizza_bloc/get_pizza_bloc_bloc.dart';
import 'package:pizza_app/screens/home/blocs/soft_drinks_bloc/get_soft_drinks_bloc_bloc.dart';
import 'package:pizza_app/screens/home/blocs/appetizers_bloc/get_appetizers_bloc_bloc.dart';
import 'package:pizza_app/screens/home/views/add_to_cart_button.dart';
import 'package:pizza_app/screens/home/views/appetizers_details_screen.dart';
import 'package:pizza_app/screens/home/views/cart.dart';
import 'package:pizza_app/screens/home/views/pizza_details_screen.dart';
import 'package:pizza_app/screens/home/views/soft_drinks_details_screen.dart';
import 'package:user_repository/user_repository.dart';

enum FoodCategory { Pizza, Appetizers, SoftDrinks }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  FoodCategory selectedCategory = FoodCategory.Pizza;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      drawer: Drawer(
        child: StreamBuilder<MyUser?>(
          stream: context.read<UserRepository>().user,
          initialData: context.read<UserRepository>().currentUser,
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
                const Divider(),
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
      appBar: _buildAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCategorySelector(),
          Expanded(child: _buildCategoryGrid()),
        ],
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.surface,
      leading: Builder(
        builder: (context) => IconButton(
          icon: Image.asset('assets/8.png', scale: 15),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      title: const Text(
        'Pizza App',
        style: TextStyle(fontWeight: FontWeight.w900, fontSize: 26),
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
    );
  }

  Padding _buildCategorySelector() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _categoryButton(FoodCategory.Pizza, "Pizza", 'assets/1.png'),
          _categoryButton(
            FoodCategory.Appetizers,
            "Appetizers",
            'assets/9.png',
          ),
          _categoryButton(FoodCategory.SoftDrinks, "Drinks", 'assets/10.png'),
        ],
      ),
    );
  }

  Widget _categoryButton(FoodCategory category, String label, String asset) {
    bool isSelected = category == selectedCategory;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = category;
        });
      },
      child: Column(
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              border: Border.all(color: isSelected ? Colors.blue : Colors.grey),
              borderRadius: BorderRadius.circular(16),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(asset, fit: BoxFit.contain),
            ),
          ),
          const SizedBox(height: 8),
          Text(label),
        ],
      ),
    );
  }

  Widget _buildCategoryGrid() {
    switch (selectedCategory) {
      case FoodCategory.Pizza:
        return BlocBuilder<GetPizzaBlocBloc, GetPizzaBlocState>(
          builder: (context, state) {
            if (state is GetPizzaBlocSuccess) {
              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 9 / 17,
                ),
                itemCount: state.pizzas.length,
                itemBuilder: (context, index) {
                  final pizza = state.pizzas[index];
                  return _buildItemCard(
                    image: 'assets/1.png',
                    name: pizza.name,
                    price: pizza.price,
                    discount: pizza.discount,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PizzaDetailsScreen(pizza: pizza),
                        ),
                      );
                    },
                  );
                },
              );
            } else if (state is GetPizzaBlocLoading) {
              return const Center(child: CircularProgressIndicator());
            } else {
              return const Center(child: Text('An error occurred'));
            }
          },
        );

      case FoodCategory.Appetizers:
        return BlocBuilder<GetAppetizersBlocBloc, GetAppetizersBlocState>(
          builder: (context, state) {
            if (state is GetAppetizersBlocSuccess) {
              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 9 / 17,
                ),
                itemCount: state.appetizers.length,
                itemBuilder: (context, index) {
                  final appetizer = state.appetizers[index];
                  return _buildItemCard(
                    image: 'assets/9.png',
                    name: appetizer.name,
                    price: appetizer.price,
                    discount: appetizer.discount,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              AppetizersDetailsScreen(appetizer: appetizer),
                        ),
                      );
                    },
                  );
                },
              );
            } else if (state is GetAppetizersBlocLoading) {
              return const Center(child: CircularProgressIndicator());
            } else {
              return const Center(child: Text('An error occurred'));
            }
          },
        );

      case FoodCategory.SoftDrinks:
        return BlocBuilder<GetSoftDrinksBlocBloc, GetSoftDrinksBlocState>(
          builder: (context, state) {
            if (state is GetSoftDrinksBlocSuccess) {
              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 9 / 17,
                ),
                itemCount: state.softdrinks.length,
                itemBuilder: (context, index) {
                  final drink = state.softdrinks[index];
                  return _buildItemCard(
                    image: 'assets/10.png',
                    name: drink.name,
                    price: drink.price,
                    discount: drink.discount,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SoftDrinksDetailsScreen(drink: drink),
                        ),
                      );
                    },
                  );
                },
              );
            } else if (state is GetSoftDrinksBlocLoading) {
              return const Center(child: CircularProgressIndicator());
            } else {
              return const Center(child: Text('An error occurred'));
            }
          },
        );
    }
  }

  Widget _buildItemCard({
    required String image,
    required String name,
    required int price,
    required int discount,
    required VoidCallback onTap,
  }) {
    return Material(
      elevation: 3,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              child: Image.asset(
                image,
                height: 100,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'JOD ${price - (price * discount / 100)}',
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (discount > 0)
              Text(
                'JOD $price',
                style: TextStyle(
                  color: Colors.grey.shade500,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 12.0,
              ),
              child: AddToCartButton(
                itemId: name,
                itemName: name,
                itemPrice: price.toDouble(),
                initNumber: 0,
                minNumber: 0,
                maxNumber: 10,
                backgroundColor: Theme.of(context).colorScheme.surface,
                buttonFillColor: Theme.of(context).colorScheme.primary,
                buttonIconColor: Colors.white,
                counterCallback: (qty) {
                  final existingItem = cartItemsNotifier.value.firstWhere(
                    (item) => item.id == name,
                    orElse: () => CartItem(
                      id: name,
                      name: name,
                      image: image,
                      price: price.toDouble(),
                    ),
                  );
                  if (!cartItemsNotifier.value.contains(existingItem)) {
                    existingItem.quantity = qty;
                    cartItemsNotifier.value = [
                      ...cartItemsNotifier.value,
                      existingItem,
                    ];
                  } else {
                    existingItem.quantity = qty;
                    cartItemsNotifier.value = [...cartItemsNotifier.value];
                  }
                },
                increaseCallback: (qty) {},
                decreaseCallback: (qty) {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
