import 'package:document_management_system/app/modules/main/controller/bottom_nav_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomBottomNavBar extends StatelessWidget {
  final BottomNavController bottomNavController = Get.find();

  final List<Map<String, dynamic>> _navItems = [
    {'icon': Icons.home, 'label': 'Dashboard'},
    {'icon': Icons.search, 'label': 'Files'},
    {'icon': Icons.person, 'label': 'Projects'},
    {'icon': Icons.account_circle, 'label': 'Profile'},
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(vertical: 10.r),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: _navItems.map((item) {
            int index = _navItems.indexOf(item);
            return GestureDetector(
              onTap: () => bottomNavController.changeIndex(index),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    item['icon'],
                    color: bottomNavController.selectedIndex.value == index
                        ? Colors.blue
                        : Colors.black,
                  ),
                  Text(
                    item['label'],
                    style: TextStyle(
                      color: bottomNavController.selectedIndex.value == index
                          ? Colors.blue
                          : Colors.black,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      );
    });
  }
}

class BottomNavPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    Path path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width * 0.35, 0)
      ..quadraticBezierTo(
          size.width * 0.40, 0, size.width * 0.40, 10) // Minor curve
      ..arcToPoint(Offset(size.width * 0.60, 10),
          radius: Radius.circular(20.0), clockwise: false) // Minor curve
      ..quadraticBezierTo(size.width * 0.60, 0, size.width * 0.65, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawShadow(path, Colors.black, 5, true);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
