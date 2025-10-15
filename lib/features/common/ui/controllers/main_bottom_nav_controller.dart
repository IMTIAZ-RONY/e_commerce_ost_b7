import 'package:get/get.dart';
class MainBottomNavController extends GetxController{
  /*RxInt currentIndex=0.obs;
  void changeIndex(int index){
    currentIndex.value=index;
  }*/

   int _selectedIndex=0;
  int get selectedIndex=>_selectedIndex;
  void changeIndex(int index){
    if(index==selectedIndex)return;
    _selectedIndex=index;
    update();
  }
  void moveToCategory(){
    changeIndex(1);
  }
  void backToHome(){
    changeIndex(0);
  }

}

