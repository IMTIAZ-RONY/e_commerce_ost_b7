import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';

class HomeSectionHeader extends StatelessWidget {
  const HomeSectionHeader({
    super.key, required this.title, required this.onTap,
  });
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,style:TextTheme.of(context).titleLarge?.copyWith(fontSize:24 ),),
          TextButton(
            onPressed: onTap,child: Text("See all",style:TextTheme.of(context).titleLarge?.copyWith(
            fontSize:18 ,
            color: AppColors.themeColor,
          ),),),
        ]
    );
  }
}