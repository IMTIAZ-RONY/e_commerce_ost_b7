import 'package:flutter/material.dart';
import '../../../../app/app_colors.dart';
import '../../../product/ui/screens/product_list_screen.dart';

class CategoryItemWidget extends StatelessWidget {
  const CategoryItemWidget({
    super.key, required this.title,
  });
  final String title;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.pushNamed(context, ProductListScreen.routeName,arguments: title);

      },
      child: Column(
          children:[
            Container(
              width: 100,
              height: 100,
              decoration:BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: AppColors.themeColor.withValues(alpha:0.12 ),
              ) ,
              child: Center(child: Icon(Icons.computer_sharp,color: AppColors.themeColor,size: 48,)),

            ),
            SizedBox(height: 4,),
            Text(title,style:TextTheme.of(context).titleLarge?.copyWith(fontSize:16,letterSpacing:1,color:AppColors.themeColor ,  ),)
          ]

      ),
    );
  }
}