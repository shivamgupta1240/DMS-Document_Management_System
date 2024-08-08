import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatefulWidget {
  final String title;

  const CustomAppBar({super.key, required this.title});

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();
}

class _CustomAppBarState extends State<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Icon(
              Icons.menu,
              color: Colors.blue,
            ),
            SizedBox(
              width: 15.r,
            ),
            Text(
              widget.title,
              style: TextStyle(
                fontSize: 20.r,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ],
        ),
        Row(
          children: [
            Icon(
              Icons.notifications,
            ),
            SizedBox(
              width: 15.r,
            ),
            Icon(
              Icons.more_vert,
            ),
          ],
        )
      ],
    );
  }
}
