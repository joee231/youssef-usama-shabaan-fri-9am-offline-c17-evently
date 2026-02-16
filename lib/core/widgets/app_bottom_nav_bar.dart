import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../app_routes.dart';

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({super.key, required this.currentIndex});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) {
        if (index == currentIndex) return;

        final route = switch (index) {
          0 => AppRoutes.home,
          1 => AppRoutes.favorite,
          2 => AppRoutes.profile,
          _ => AppRoutes.home,
        };

        // Replace so back button doesn't stack pages on every tab switch.
        Navigator.of(context).pushReplacementNamed(route);
      },
      items: [
        BottomNavigationBarItem(
          icon: const Icon(Icons.home),
          label: 'bottomNav.home'.tr(),
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.favorite_border),
          label: 'bottomNav.favorite'.tr(),
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.person),
          label: 'bottomNav.profile'.tr(),
        ),
      ],
    );
  }
}
