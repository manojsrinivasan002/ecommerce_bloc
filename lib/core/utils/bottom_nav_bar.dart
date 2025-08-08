import 'dart:ui';
import 'package:ecommerce_bloc/features/cart/presentation/pages/cart.dart';
import 'package:ecommerce_bloc/features/favourites/presentation/pages/favourites.dart';
import 'package:ecommerce_bloc/features/home/presentation/pages/home.dart';
import 'package:ecommerce_bloc/features/order%20history/presentation/pages/order_history.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:hive/hive.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedBtmIndex = 0;

  final List<Widget> _btmPages = [
    const Home(),
    const Favourites(),
    const Cart(),
    const OrderHistory(),
  ];

  void onBtmBtnChange(int index) {
    setState(() {
      _selectedBtmIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        extendBody: true,
        bottomNavigationBar: GNav(
          backgroundColor: Colors.grey.shade200,
          onTabChange: onBtmBtnChange,
          selectedIndex: _selectedBtmIndex,
          tabs: [
            GButton(
              icon: _selectedBtmIndex == 0
                  ? Icons.store_rounded
                  : Icons.store_outlined,
              text: "Store",
              gap: 10,
            ),
            GButton(
              icon: _selectedBtmIndex == 1
                  ? Icons.favorite
                  : Icons.favorite_outline,
              text: "Favourites",
              gap: 10,
            ),
            GButton(
              icon: _selectedBtmIndex == 2
                  ? Icons.shopping_bag_rounded
                  : Icons.shopping_bag_outlined,
              text: "Cart",
              gap: 10,
            ),
            GButton(
              icon: _selectedBtmIndex == 3
                  ? Icons.receipt_rounded
                  : Icons.receipt_outlined,
              text: "Orders ",
              gap: 10,
            ),
          ],
        ),
        body: _btmPages[_selectedBtmIndex],
      ),
    );
  }
}
