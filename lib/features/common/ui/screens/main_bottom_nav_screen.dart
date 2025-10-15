import 'package:e_comerce_ost_b7/features/category/ui/screens/category_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../home/ui/screens/home_screen.dart';
import '../controllers/main_bottom_nav_controller.dart';

class MainBottomNavScreen extends StatefulWidget {
  const MainBottomNavScreen({super.key});
  static const String routeName="/main-bottom-nav";

  @override
  State<MainBottomNavScreen> createState() => _MainBottomNavScreenState();
}

class _MainBottomNavScreenState extends State<MainBottomNavScreen> {
 // final MainBottomNavController bottomNavController=Get.find<MainBottomNavController>();
  final List<Widget> _screens=[
    HomeScreen(),
    CategoryListScreen(),
    HomeScreen(),
    HomeScreen(),

  ];
  @override
  Widget build(BuildContext context) {
    return  GetBuilder<MainBottomNavController>(
      builder: (bottomNavController) {
        return Scaffold(
          body: _screens[bottomNavController.selectedIndex],
          bottomNavigationBar:NavigationBar(
            selectedIndex: bottomNavController.selectedIndex,
            onDestinationSelected:bottomNavController.changeIndex ,
              destinations:[
            NavigationDestination(icon: Icon(Icons.home),label: "Home"),
            NavigationDestination(icon: Icon(Icons.category_outlined),label: "Categories"),
            NavigationDestination(icon: Icon(Icons.shopping_cart),label: "Cart"),
            NavigationDestination(icon: Icon(Icons.wallet_giftcard_sharp),label: "WishList"),
          ]) ,

        );
      }
    );
  }
}
