import 'package:flutter/material.dart';

void main() {
  runApp(const UASOrderingApp());
}

// Model Menu
class MenuItemModel {
  final String id;
  final String name;
  final int price; // rupiah
  final String imagePath;

  const MenuItemModel({
    required this.id,
    required this.name,
    required this.price,
    required this.imagePath,
  });
}

// Model Cart Item
class CartItemModel {
  final MenuItemModel menu;
  int qty;

  CartItemModel({required this.menu, this.qty = 1});

  int get total => menu.price * qty;
}

class UASOrderingApp extends StatefulWidget {
  // ignore: use_super_parameters
  const UASOrderingApp({Key? key}) : super(key: key);

  @override
  State<UASOrderingApp> createState() => _UASOrderingAppState();
}

class _UASOrderingAppState extends State<UASOrderingApp> {
  int _selectedIndex = 0;
  final List<CartItemModel> _cart = [];

  final List<MenuItemModel> _menus = const [
    MenuItemModel(
      id: "1",
      name: "Es Teh",
      price: 5000,
      imagePath: "assets/images/es_teh.jpg",
    ),
    MenuItemModel(
      id: "2",
      name: "Kopi",
      price: 7000,
      imagePath: "assets/images/kopi.jpg",
    ),
    MenuItemModel(
      id: "3",
      name: "Mie Ayam",
      price: 15000,
      imagePath: "assets/images/mie_ayam.jpg",
    ),
    MenuItemModel(
      id: "4",
      name: "Nasi Goreng",
      price: 20000,
      imagePath: "assets/images/nasi_goreng.jpg",
    ),
  ];

  void _addToCart(MenuItemModel menu) {
    setState(() {
      final index = _cart.indexWhere((item) => item.menu.id == menu.id);
      if (index >= 0) {
        _cart[index].qty++;
      } else {
        _cart.add(CartItemModel(menu: menu));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [_buildMenuPage(), _buildCartPage(), _buildProfilePage()];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Aplikasi Menu Pesanan")),
        body: pages[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: "Transaksi",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuPage() {
    return ListView.builder(
      itemCount: _menus.length,
      itemBuilder: (context, index) {
        final menu = _menus[index];
        return Card(
          child: ListTile(
            leading: Image.asset(
              menu.imagePath,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(menu.name),
            subtitle: Text("Rp ${menu.price}"),
            trailing: IconButton(
              icon: const Icon(Icons.add_shopping_cart),
              onPressed: () => _addToCart(menu),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCartPage() {
    if (_cart.isEmpty) {
      return const Center(child: Text("Keranjang kosong"));
    }
    return ListView.builder(
      itemCount: _cart.length,
      itemBuilder: (context, index) {
        final item = _cart[index];
        return Card(
          child: ListTile(
            leading: Image.asset(
              item.menu.imagePath,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(item.menu.name),
            subtitle: Text("Qty: ${item.qty} | Total: Rp ${item.total}"),
          ),
        );
      },
    );
  }

  Widget _buildProfilePage() {
    return const Center(
      child: Text("Profil Pengguna", style: TextStyle(fontSize: 20)),
    );
  }
}
