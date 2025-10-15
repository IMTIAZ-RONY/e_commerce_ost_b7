import 'package:e_comerce_ost_b7/app/app_colors.dart';
import 'package:flutter/material.dart';

class ProductQuantityIncreDecreButton extends StatefulWidget {
  const ProductQuantityIncreDecreButton({super.key, required this.onChange});
 final Function(int)onChange;

  @override
  State<ProductQuantityIncreDecreButton> createState() =>
      _ProductQuantityIncreDecreButtonState();
}

class _ProductQuantityIncreDecreButtonState
    extends State<ProductQuantityIncreDecreButton> {
  int _count = 1;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildIconButton(
          icon: Icons.remove,
          onTap: () {
            if (_count > 1) {
              _count--;
             widget.onChange(_count);
              setState(() {});
            }

          },
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            "$_count",
            style: TextTheme.of(context).titleLarge?.copyWith(
              fontSize: 18,
              letterSpacing: 1,
              color: AppColors.themeColor,
              fontWeight:FontWeight.w500,
            ),
          ),
        ),
        _buildIconButton(
          icon: Icons.add,
          onTap: () {
            if (_count < 20) {
              _count++;
              widget.onChange(_count);
              setState(() {});
            }

          },
        ),
      ],
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.themeColor,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }
}
