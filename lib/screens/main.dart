import 'package:flutter/material.dart';
import 'package:mvp/screens/favorite.dart';
import 'package:mvp/screens/views/profil.dart';
import 'package:mvp/screens/views/shop.dart';
import 'package:mvp/utils/custom_page_route.dart';
import 'package:mvp/screens/views/home.dart';
import 'package:mvp/screens/views/cart.dart';
import 'package:mvp/screens/search.dart';

class MainNavigation extends StatefulWidget {
  @override
  _MainNavigationState createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomeView(),
    ShopView(),
    CartView(),
    ProfilView(),
  ];

  void _onPageChanged(int index) {
    setState(() => _currentIndex = index);
  }

  void _onTap(int index) {
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('MVP'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(
                CustomPageRoute(
                  child: FavorisScreen()
                )
              );
            }, 
            icon: Icon(Icons.favorite)
          ),
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              Navigator.of(
                context,
              ).push(
                CustomPageRoute(
                  child: SearchScreen()
                )
              );
            },
          ),
        ],
      ),
      body: PageView(
        controller: _pageController,
        children: _pages,
        onPageChanged: _onPageChanged,
        physics: BouncingScrollPhysics(),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Shop'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
        onTap: _onTap,
      ),
    );
  }
}
