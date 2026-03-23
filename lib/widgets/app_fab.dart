import 'package:flutter/material.dart';

class AppFab extends StatelessWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final String heroTag;
  final Color? backgroundColor;

  const AppFab({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.heroTag,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      heroTag: heroTag,
      onPressed: onPressed,
      backgroundColor: backgroundColor,
      child: Icon(icon),
    );
  }
}