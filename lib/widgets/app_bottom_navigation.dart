import 'package:flutter/material.dart';

enum AppNavigationItem { home, messages, profile }

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({
    required this.selectedItem,
    required this.onItemSelected,
    this.height = 62,
    super.key,
  });

  final AppNavigationItem selectedItem;
  final ValueChanged<AppNavigationItem> onItemSelected;
  final double height;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: SizedBox(
      height: height,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavigationButton(
            tooltip: 'Home',
            iconAsset: 'assets/homeIcon.png',
            selectedIconAsset: 'assets/SelectedHomeIcon.png',
            isSelected: selectedItem == AppNavigationItem.home,
            onPressed: () => onItemSelected(AppNavigationItem.home),
          ),
          _NavigationButton(
            tooltip: 'Messages',
            iconAsset: 'assets/messageIcon.png',
            selectedIconAsset: 'assets/selectedMessageIcon.png',
            isSelected: selectedItem == AppNavigationItem.messages,
            onPressed: () => onItemSelected(AppNavigationItem.messages),
          ),
          _NavigationButton(
            tooltip: 'Profile',
            iconAsset: 'assets/profileIcon.png',
            selectedIconAsset: 'assets/selectedProfileIcon.png',
            isSelected: selectedItem == AppNavigationItem.profile,
            onPressed: () => onItemSelected(AppNavigationItem.profile),
          ),
        ],
      ),
    ),
  );
}

class _NavigationButton extends StatelessWidget {
  const _NavigationButton({
    required this.tooltip,
    required this.iconAsset,
    required this.selectedIconAsset,
    required this.isSelected,
    required this.onPressed,
  });

  final String tooltip;
  final String iconAsset;
  final String selectedIconAsset;
  final bool isSelected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: tooltip,
    onPressed: onPressed,
    icon: Image.asset(
      isSelected ? selectedIconAsset : iconAsset,
      width: 22,
      height: 22,
      fit: BoxFit.contain,
    ),
  );
}
