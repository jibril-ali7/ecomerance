import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:flutter/material.dart';

class Mybotton extends StatefulWidget {
  final void Function(int)? onTabChange;

  const Mybotton({super.key, required this.onTabChange});

  @override
  State<Mybotton> createState() => _MybottonState();
}

class _MybottonState extends State<Mybotton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GNav(
        color: Colors.grey,
        activeColor: Colors.grey.shade700,
        tabActiveBorder: Border.all(color: Colors.white),
        tabBackgroundColor: Colors.grey.shade100,
        mainAxisAlignment: MainAxisAlignment.center,
        tabBorderRadius: 16,
        onTabChange: (value) => widget.onTabChange!(value), // ✅ fixed here
        tabs: const [
          GButton(
            icon: Icons.home,
            text: 'shop',
          ),
          GButton(
            icon: Icons.shopping_bag_rounded,
            text: 'cart',
          ),
        ],
      ),
    );
  }
}
