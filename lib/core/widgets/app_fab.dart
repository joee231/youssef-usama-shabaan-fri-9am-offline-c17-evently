import 'package:flutter/material.dart';

class AppFAB extends StatelessWidget {
  const AppFAB({super.key, this.icon = Icons.add});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        Navigator.of(context).pushNamed('/addEvent');
      },
      child: Icon(icon),
    );
  }
}
