import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/core/model/page_state.dart';
import 'package:document_management_system/app/core/widget/loading.dart';
import 'package:document_management_system/flavors/build_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

// ignore: use_key_in_widget_constructors
abstract class BaseView<Controller extends BaseController> extends GetView<Controller> {
  final GlobalKey<ScaffoldState> globalKey = GlobalKey<ScaffoldState>();

  final Logger logger = BuildConfig.instance.config.logger;

  ThemeData get appTheme => Theme.of(Get.context!);

  Widget vBuilder(BuildContext context, Controller controller);

  // PreferredSizeWidget? appBar(BuildContext context);

  @override
  Widget build(BuildContext context) {

    return GetBuilder<Controller>(
      builder: (controller) {
        return GestureDetector(
          child: Stack(
            children: [
              annotatedRegion(context, controller),
              Obx(() => controller.pageState == PageState.LOADING ? _showLoading() : Container()),
              Obx(() => controller.errorMessage.isNotEmpty ? showErrorSnackBar(controller.errorMessage) : Container()),
              Container(),
            ],
          ),
        );
      },
    );
  }

  Widget annotatedRegion(BuildContext context, controller) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle(
        //Status bar color for android
        statusBarColor: statusBarColor(),
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Material(
        color: Colors.transparent,
        child: pageScaffold(context, controller),
      ),
    );
  }

  Widget pageScaffold(BuildContext context, controller) {
    return Scaffold(
      //sets ios status bar color
      backgroundColor: pageBackgroundColor(),
      key: globalKey,
      // appBar: appBar(context),
      floatingActionButton: floatingActionButton(),
      body: pageContent(context, controller),
      bottomNavigationBar: bottomNavigationBar(),
      drawer: drawer(),
    );
  }

  Widget pageContent(BuildContext context, controller) {
    return SafeArea(
      child: vBuilder(context, controller),
    );
  }

  Widget showErrorSnackBar(String message) {
    final snackBar = SnackBar(content: Text(message));
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ScaffoldMessenger.of(Get.context!).showSnackBar(snackBar);
    });

    return Container();
  }

  Color pageBackgroundColor() {
    return Colors.white;
  }

  Color statusBarColor() {
    return appTheme.canvasColor;
  }

  Widget? floatingActionButton() {
    return null;
  }

  Widget? bottomNavigationBar() {
    return null;
  }

  Widget? drawer() {
    return null;
  }

  Widget _showLoading() {
    return const Loading();
  }
}
