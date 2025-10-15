import 'package:e_comerce_ost_b7/features/product/ui/widgets/color_picker_widget.dart';
import 'package:e_comerce_ost_b7/features/product/ui/widgets/product_image_carousel_slider.dart';
import 'package:e_comerce_ost_b7/features/product/ui/widgets/product_quantity_incre_decre_button.dart';
import 'package:e_comerce_ost_b7/features/product/ui/widgets/size_picker_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../../../app/app_colors.dart';

class ProductDetailsScreen extends StatefulWidget {
  static const String routeName = "product/product-details";

  const ProductDetailsScreen({super.key, required this.productId});

  final int productId;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text("Product Details")),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ProductImageCarouselSlider(),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(
                                      "Nike Shoe A2ERF - New year special deal",
                                      style: textTheme.titleMedium,
                                    ),
                                    Row(
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.star,
                                              color: Colors.amberAccent,
                                              size: 20,
                                            ),
                                            SizedBox(width: 4),
                                            Text(
                                              "4.8",
                                              style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black45,
                                              ),
                                            ),
                                          ],
                                        ),
                                        TextButton(
                                          onPressed: () {},
                                          child: Text(
                                            "Reviews",
                                            style: textTheme.titleMedium
                                                ?.copyWith(
                                                  color: AppColors.themeColor,
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                        ),
                                        Container(
                                          padding: EdgeInsets.all(4),
                                          decoration: BoxDecoration(
                                            color: AppColors.themeColor,
                                            borderRadius: BorderRadius.circular(
                                              4,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.favorite_border,
                                            color: Colors.white,
                                            size: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 8),
                              ProductQuantityIncreDecreButton(
                              onChange: (int value) {
                                if (kDebugMode) {
                                  print("Value: $value");
                                }
                                //by this value you do anything
                                // এখানে তুমি:
                                // - Total price calculate করতে পারো
                                // - Cart-এ save করতে পারো
                                // - API call করতে পারো
                              },
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          Text(
                            "Color",
                            style: textTheme.titleMedium?.copyWith(
                              letterSpacing: 1,
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 8),
                          ColorPickerWidget(
                            colors: ['Red', 'Green', 'Yellow', 'Pink'],
                            onColorSelected: (String selectedColor) {},
                          ),
                          SizedBox(height: 16),
                          Text(
                            "Size",
                            style: textTheme.titleMedium?.copyWith(
                              letterSpacing: 1,
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 8),
                          SizePickerWidget(
                            sizes: ['S', 'M', 'L', 'XL'],
                            onColorSelected: (String selectedColor) {},
                          ),
                          SizedBox(height: 16),
                          Text(
                            '''Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec pellentesque euismod lorem. In lobortis eros sed nisl hendrerit, vitae interdum ante accumsan. Duis rutrum sodales libero vel ullamcorper. Vivamus fermentum libero magna, et molestie quam fermentum id. ''',
                            style: textTheme.titleMedium?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.black45,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            _buildPriceAndAddToCartSection(textTheme),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceAndAddToCartSection(TextTheme textTheme) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.themeColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text("Price", style: textTheme.titleMedium),
              SizedBox(height: 4),
              Text(
                "\$100",
                style: textTheme.titleMedium?.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.themeColor,
                ),
              ),
            ],
          ),

          SizedBox(
            width: 120,
            child: ElevatedButton(onPressed: () {}, child: Text("Add to Cart")),
          ),
        ],
      ),
    );
  }
}
