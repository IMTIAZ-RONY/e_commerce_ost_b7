
import 'package:flutter/material.dart';

class AppBarIconButton extends StatelessWidget {
  const AppBarIconButton({
    super.key, this.colors, this.size, required this.icon, required this.onTap,
  });
  final IconData icon;
  final Color? colors;
  final double? size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, ) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        backgroundColor: Colors.grey.shade300,
        radius:16 ,
        child:Icon(
          icon,
          size: size??18,
          color: colors??Colors.black45,
        ) ,
      ),
    );
  }
}