import 'package:application/helper/colors.dart';
import 'package:flutter/material.dart';

class BottomItem extends StatelessWidget {
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  const BottomItem({
    super.key,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active
          ? kprimarycolor.withOpacity(0.1)
          : Colors.grey.withOpacity(0.1),
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Icon(
            icon,
            color: active ? kprimarycolor : Colors.grey,
            size: 30,
          ),
        ),
      ),
    );
  }
}
