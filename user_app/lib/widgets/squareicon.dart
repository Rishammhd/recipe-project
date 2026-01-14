import 'package:flutter/material.dart';

Widget squareiconbutton({
  required IconData icon,
  VoidCallback? onTap,
  double iconsize = 22,
  Color color = Colors.transparent,
}) {
  return Container(
    width: 40,
    height: 40,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: Colors.grey),
    ),
    child: IconButton(
      onPressed: onTap,
      icon: Icon(icon, color: color, size: iconsize),
    ),
  );
}
