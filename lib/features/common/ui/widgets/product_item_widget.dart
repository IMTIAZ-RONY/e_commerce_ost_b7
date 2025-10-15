import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/assets_path.dart';
import '../../../product/ui/screens/product_details_screen.dart';

class ProductItemWidget extends StatelessWidget {
  const ProductItemWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, ProductDetailsScreen.routeName, arguments: 1);
      },
      child: SizedBox(
        width: 140,
        child: Card(
          color: Colors.white,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration:BoxDecoration(
                  color: AppColors.themeColor.withValues(alpha:0.12 ),
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(16),topRight: Radius.circular(16)),
                ),
                child: Image.asset(AssetsPath.shoesImagePng,width:140,height:80,),),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Nike shoe latest edition -RF45GH",maxLines: 1,style:TextStyle(
                        overflow: TextOverflow.ellipsis,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ) ,),
                      SizedBox(height: 2,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildAmountText(),
                          Wrap(
                            children: [
                              Icon(Icons.star,color: Colors.amberAccent,size: 20,),
                              Text("4.5",style:TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              )),
                            ],
                          ),
                          Container(
                              padding: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: AppColors.themeColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Icon(Icons.favorite_border,color: Colors.white,size: 16,)
                          ),
                        ],
                      ),
                      SizedBox(height: 4,),
                    ]
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Text _buildAmountText() {
    return Text("\$100", style: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: AppColors.themeColor,
    ));
  }
}