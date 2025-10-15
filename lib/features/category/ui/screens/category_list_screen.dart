import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/ui/controllers/main_bottom_nav_controller.dart';
import '../../../common/ui/widgets/category_item_widget.dart';

class CategoryListScreen extends StatelessWidget {
  const CategoryListScreen({super.key});
  static const String routeName = '/category-list-screen';

  @override
  Widget build(BuildContext context) {
    return PopScope(
     canPop: false,
      onPopInvokedWithResult: (_,__)=>_onPop(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Category List'),
          leading:IconButton(onPressed: _onPop, icon:Icon(Icons.arrow_back_ios,size:24,)) ,

        ),
        body:SafeArea(
           child: Padding(
             padding: const EdgeInsets.all(24.0),
             child: GridView.builder(
                itemCount: 35,
                //shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 4,
                  mainAxisSpacing: 16,
                ),
                itemBuilder: (context,index){
                  return FittedBox(child: CategoryItemWidget(title: 'Computer',));
                }),
           ),
        ),
      ),
    );
  }
  void _onPop(){
    Get.find<MainBottomNavController>().backToHome();
  }
}
