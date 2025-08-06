import 'package:flutter/material.dart';
import '/pages/all_routes_page.dart';
import '/pages/favorite_routes_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int pageIndex = 0;
  final pages = [const AllRoutesPage(), const FavoriteRoutesPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kufa Bus'),
        backgroundColor: Colors.deepPurple,
      ),
      body: pages[pageIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: pageIndex,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "كل الطرق"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "المفضلة"),
        ],
        onTap: (index) => setState(() => pageIndex = index),
      ),
    );
  }
}
