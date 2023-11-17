import 'package:flutter/material.dart';

class BottomTabBar extends StatelessWidget {
  const BottomTabBar({
    super.key,
    required this.bottomListItems,
    required this.selectedIndex,
    this.iconSize,
    this.elevation,
    this.showSelectedLabels,
    this.showUnselectedLabels,
    this.selectedItemColour,
    this.unSelectedItemColour,
    this.barType,
    required this.onTapped,
  });

  final List<BottomNavigationBarItem> bottomListItems;
  final int selectedIndex;
  final double? iconSize;
  final double? elevation;
  final bool? showSelectedLabels;
  final bool? showUnselectedLabels;
  final Color? selectedItemColour;
  final Color? unSelectedItemColour;
  final BottomNavigationBarType? barType;
  final void Function(int)? onTapped; // Goo

  @override
  Widget build(BuildContext context) {
    final bottomNavigationBar = BottomNavigationBar(
      items: bottomListItems,
      type: barType ?? BottomNavigationBarType.fixed,
      iconSize: iconSize ?? 20,
      elevation: 10,
      currentIndex: selectedIndex,
      selectedItemColor: selectedItemColour ?? Colors.black,
      unselectedItemColor: unSelectedItemColour ?? Colors.grey,
      showSelectedLabels: showSelectedLabels ?? true,
      showUnselectedLabels: showUnselectedLabels ?? true,
      onTap: onTapped,
    );
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
            topRight: Radius.circular(30), topLeft: Radius.circular(30)),
        boxShadow: [
          BoxShadow(color: Colors.black38, blurRadius: 10),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        child: bottomNavigationBar,
      ),
    );
  }
}
