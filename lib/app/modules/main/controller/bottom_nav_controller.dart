import 'package:get/get.dart';

class BottomNavController extends GetxController {
  // Index to store the current selected index of the bottom navigation bar
  var selectedIndex = 0.obs;

  // Method to change the selected index
  void changeIndex(int index) {
    selectedIndex.value = index;
  }
}
