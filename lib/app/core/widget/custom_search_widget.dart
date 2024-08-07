import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomSearchWidget extends StatefulWidget {
  const CustomSearchWidget({super.key});

  @override
  State<CustomSearchWidget> createState() => _CustomSearchWidgetState();
}

class _CustomSearchWidgetState extends State<CustomSearchWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            width: Get.width,
            padding: EdgeInsets.symmetric(
                vertical: 10.r, horizontal: 15.r),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5.r),
                border: Border.all(
                  color: Colors.grey,
                )),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration.collapsed(
                        hintText: "Search"),
                  ),
                ),
                Icon(Icons.search),
              ],
            ),
          ),
        ),
        SizedBox(
          width: 10.r,
        ),
        const Icon(
          Icons.filter_list,
        ),
      ],
    );
  }
}
