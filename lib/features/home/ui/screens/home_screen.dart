import 'package:e_comerce_ost_b7/app/assets_path.dart';
import 'package:e_comerce_ost_b7/features/common/ui/controllers/main_bottom_nav_controller.dart';
import 'package:e_comerce_ost_b7/features/home/ui/widgets/product_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../widgets/app_bar_icon_button.dart';
import '../../../common/ui/widgets/category_item_widget.dart';
import '../widgets/home_carousel_slider.dart';
import '../widgets/home_section_header.dart';
import '../../../common/ui/widgets/product_item_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchBarController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                SizedBox(height: 16),
                ProductSearchBar(controller: _searchBarController),
                SizedBox(height: 16),
                HomeCarouselSlider(),
                SizedBox(height: 16),
                HomeSectionHeader(title: "All Categories", onTap: () {
                  Get.find<MainBottomNavController>().moveToCategory();
                }),
                SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(children: _getCategoryList()),
                ),
                SizedBox(height: 16),
                HomeSectionHeader(title: "Popular", onTap: () {}),
                SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(children: _getProductList()),
                ),
                HomeSectionHeader(title: "Special", onTap: () {}),
                SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(children: _getProductList()),
                ),
                HomeSectionHeader(title: "New", onTap: () {}),
                SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(children: _getProductList()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _getProductList() {
    List<Widget> productList = [];
    for (int i = 0; i < 10; i++) {
      productList.add(
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: ProductItemWidget(),
        ),
      );
    }
    return productList;
  }

  List<Widget> _getCategoryList() {
    List<Widget> categoryList = [];
    for (int i = 0; i < 10; i++) {
      categoryList.add(
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: CategoryItemWidget(title: 'Computer'),
        ),
      );
    }
    return categoryList;
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: SvgPicture.asset(AssetsPath.appLogoNavSvg),
      actions: [
        AppBarIconButton(icon: Icons.person_outline, onTap: () {}),
        SizedBox(width: 16),
        AppBarIconButton(icon: Icons.call_outlined, onTap: () {}),
        SizedBox(width: 16),
        AppBarIconButton(
          icon: Icons.notifications_active_outlined,
          onTap: () {},
        ),
        SizedBox(width: 16),
      ],
    );
  }
}
