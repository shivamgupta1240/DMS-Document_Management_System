import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProjectGridWidget extends StatefulWidget {
  const ProjectGridWidget({super.key});

  @override
  State<ProjectGridWidget> createState() => _ProjectGridWidgetState();
}

class _ProjectGridWidgetState extends State<ProjectGridWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              "Project",
              style: TextStyle(
                fontSize: 15.r,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              width: 5.r,
            ),
            Icon(Icons.arrow_upward)
          ],
        ),
        SizedBox(
          height: 10.r,
        ),
        Container(
          // color: Colors.red,
          height: 410,
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.9,
              crossAxisSpacing: 25.r,
              mainAxisSpacing: 25.r,
            ),
            itemCount: 4,
            itemBuilder: (BuildContext context, int index) {
              return Container(
                decoration: BoxDecoration(
                  // color: Colors.orange,
                  borderRadius: BorderRadius.circular(30.r),
                    gradient: LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                      stops: [
                        0.01,
                        // 0.4,
                        // 0.6,
                        0.35,
                      ],
                      colors: [
                        // Colors.yellow,
                        // Colors.red,
                        Colors.white,
                        Colors.orange,
                      ],
                    )
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.r),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(Icons.folder, color: Colors.white),
                          Icon(
                            Icons.more_vert,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Gujarat Project',
                            style: TextStyle(color: Colors.white),
                          ),
                          // SizedBox(
                          //   height: 5.r,
                          // ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.r,
                              vertical: 5.r,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(100.r),
                            ),
                            child: Text(
                              '45 Docs',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 10.r),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 1.r,
                      color: Colors.white,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Collaboration : ',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9.sp,
                          ),
                        ),
                        SizedBox(
                          width: 55.r,
                          child: Stack(
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.blue.withOpacity(0.8),
                                radius: 10.r,
                                child: Text(
                                  "SG",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 8.sp,
                                  ),
                                ),
                                // child: ,
                              ),
                              Positioned(
                                left: 15.r,
                                child: CircleAvatar(
                                  backgroundColor: Colors.blue.withOpacity(0.8),
                                  radius: 10.r,
                                  child: Text(
                                    "SG",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 8.sp,
                                    ),
                                  ),
                                  // child: ,
                                ),
                              ),
                              Positioned(
                                left: 30.r,
                                child: CircleAvatar(
                                  backgroundColor: Colors.blue.withOpacity(0.8),
                                  radius: 10.r,
                                  child: Text(
                                    "4",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 8.sp,
                                    ),
                                  ),
                                  // child: ,
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
