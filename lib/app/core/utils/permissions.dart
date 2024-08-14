import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class AppPermission {
  static Future<bool> checkStoragePermissionStatus() async {
    List<Permission> allPermission = [];

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidDeviceInfo = await DeviceInfoPlugin().androidInfo;
      // var androidInfo = await DeviceInfoPlugin().androidInfo;
      // var release = androidInfo.version.release;
      if (androidDeviceInfo.version.sdkInt < 30) {
        await Permission.storage.request();
        allPermission.add(Permission.storage);
      } else {
        await Permission.manageExternalStorage.request();
        allPermission.addAll([Permission.manageExternalStorage]);
        // allPermission.addAll([Permission.photos, Permission.videos, Permission.audio]);
      }
    } else {
      await Permission.storage.request();
      allPermission.add(Permission.storage);
    }

    var isAllGranted = true;

    for (var item in allPermission) {
      if (await item.isDenied) {
        isAllGranted = false;
      }
      if (await item.isPermanentlyDenied) {
        isAllGranted = false;
      }
    }

    return isAllGranted;
  }

  static Future<bool> checkPhotoPermissionStatus() async {
    List<Permission> allPermission = [];

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidDeviceInfo = await DeviceInfoPlugin().androidInfo;
      // var androidInfo = await DeviceInfoPlugin().androidInfo;
      // var release = androidInfo.version.release;
      if (androidDeviceInfo.version.sdkInt < 30) {
        await Permission.storage.request();
        allPermission.add(Permission.storage);
      } else {
        await Permission.photos.request();
        allPermission.addAll([Permission.photos]);
      }
    } else {
      await Permission.photos.request();
      allPermission.add(Permission.photos);
    }

    var isAllGranted = true;
    for (var item in allPermission) {
      if (await item.isDenied) {
        await item.request();
        isAllGranted = false;
      }
      if (await item.isPermanentlyDenied) {
        await openAppSettings();
        isAllGranted = false;
      }
    }

    return isAllGranted;
  }

  static Future<bool> checkVideoPermissionStatus() async {
    List<Permission> allPermission = [];

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidDeviceInfo = await DeviceInfoPlugin().androidInfo;
      // var androidInfo = await DeviceInfoPlugin().androidInfo;
      // var release = androidInfo.version.release;
      if (androidDeviceInfo.version.sdkInt < 30) {
        await Permission.storage.request();
        allPermission.add(Permission.storage);
      } else {
        await Permission.videos.request();
        allPermission.addAll([Permission.videos]);
      }
    } else {
      await Permission.videos.request();
      allPermission.add(Permission.videos);
    }

    var isAllGranted = true;
    for (var item in allPermission) {
      if (await item.isDenied) {
        await item.request();
        isAllGranted = false;
      }
      if (await item.isPermanentlyDenied) {
        await openAppSettings();
        isAllGranted = false;
      }
    }

    return isAllGranted;
  }

  static Future<bool> checkAudioPermissionStatus() async {
    List<Permission> allPermission = [];

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidDeviceInfo = await DeviceInfoPlugin().androidInfo;
      // var androidInfo = await DeviceInfoPlugin().androidInfo;
      // var release = androidInfo.version.release;
      if (androidDeviceInfo.version.sdkInt < 30) {
        await Permission.storage.request();
        allPermission.add(Permission.storage);
      } else {
        await Permission.audio.request();
        allPermission.addAll([Permission.audio]);
      }
    } else {
      await Permission.audio.request();
      allPermission.add(Permission.audio);
    }

    var isAllGranted = true;
    for (var item in allPermission) {
      if (await item.isDenied) {
        await item.request();
        isAllGranted = false;
      }
      if (await item.isPermanentlyDenied) {
        await openAppSettings();
        isAllGranted = false;
      }
    }

    return isAllGranted;
  }



  static showAlertDialog(context, String description) => showCupertinoDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) => CupertinoAlertDialog(
          title: Text(
            'Permission Denied',
            style: nexaTBold.copyWith(
              fontSize: 20.sp,
              color: AppColors.newColor1,
            ),
          ),
          content: Text(
            description,
            style: nexaTRegular.copyWith(
              fontSize: 14.sp,
              color: AppColors.newColor1,
            ),
          ),
          actions: <CupertinoDialogAction>[
            CupertinoDialogAction(
              onPressed: () => Get.back(),
              child: Text(
                'Cancel',
                style: nexaTRegular.copyWith(
                  fontSize: 18.sp,
                  color: AppColors.newColor1,
                ),
              ),
            ),
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () => openAppSettings(),
              child: Text(
                'Settings',
                style: nexaTRegular.copyWith(
                  fontSize: 18.sp,
                  color: AppColors.newColor2,
                ),
              ),
            ),
          ],
        ),
      );
}
