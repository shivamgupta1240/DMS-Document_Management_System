import 'package:document_management_system/app/modules/change_password/change_password_binding.dart';
import 'package:document_management_system/app/modules/change_password/change_password_screen.dart';
import 'package:document_management_system/app/modules/dashboard/dashboard_binding.dart';
import 'package:document_management_system/app/modules/dashboard/dashboard_screen.dart';
import 'package:document_management_system/app/modules/edit_profile/edit_profile_binding.dart';
import 'package:document_management_system/app/modules/edit_profile/edit_profile_screen.dart';
import 'package:document_management_system/app/modules/file/file_binding.dart';
import 'package:document_management_system/app/modules/file/file_screen.dart';
import 'package:document_management_system/app/modules/forget_password/forget_password_binding.dart';
import 'package:document_management_system/app/modules/forget_password/forget_password_screen.dart';
import 'package:document_management_system/app/modules/intro/intro_binding.dart';
import 'package:document_management_system/app/modules/intro/intro_screen.dart';
import 'package:document_management_system/app/modules/login/login_binding.dart';
import 'package:document_management_system/app/modules/login/login_screen.dart';
import 'package:document_management_system/app/modules/my_favorite/my_favorite_binding.dart';
import 'package:document_management_system/app/modules/my_favorite/my_favorite_screen.dart';
import 'package:document_management_system/app/modules/my_uploads/my_uploads_binding.dart';
import 'package:document_management_system/app/modules/my_uploads/my_uploads_screen.dart';
import 'package:document_management_system/app/modules/notification/notification_binding.dart';
import 'package:document_management_system/app/modules/notification/notification_screen.dart';
import 'package:document_management_system/app/modules/privacy_policy/privacy_policy_binding.dart';
import 'package:document_management_system/app/modules/privacy_policy/privacy_policy_screen.dart';
import 'package:document_management_system/app/modules/profile/profile_binding.dart';
import 'package:document_management_system/app/modules/profile/profile_screen.dart';
import 'package:document_management_system/app/modules/project/project_screen.dart';
import 'package:document_management_system/app/modules/project_detail/project_detail_binding.dart';
import 'package:document_management_system/app/modules/project_detail/project_detail_screen.dart';
import 'package:document_management_system/app/modules/register/register_binding.dart';
import 'package:document_management_system/app/modules/register/register_screen.dart';
import 'package:document_management_system/app/modules/shared_with_me/shared_with_me_binding.dart';
import 'package:document_management_system/app/modules/shared_with_me/shared_with_me_screen.dart';
import 'package:document_management_system/app/modules/splash/splash_screen.dart';
import 'package:document_management_system/app/modules/trash/trash_binding.dart';
import 'package:document_management_system/app/modules/trash/trash_screen.dart';
import 'package:document_management_system/app/modules/upload/upload_binding.dart';
import 'package:document_management_system/app/modules/upload/upload_screen.dart';
import 'package:document_management_system/app/modules/verify_otp/verify_otp_binding.dart';
import 'package:document_management_system/app/modules/verify_otp/verify_otp_screen.dart';
import 'package:document_management_system/app/my_app/views/main_view.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:get/get.dart';

class AppPages {
  AppPages._();

  // ignore: constant_identifier_names
  static const INITIAL = RouterName.splash;

  static final routes = [
    GetPage(
      name: RouterName.splash,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: RouterName.main,
      page: () => MainView(),
    ),
    GetPage(
      name: RouterName.intro,
      page: () => IntroScreen(),
      binding: IntroBinding(),
    ),
    GetPage(
      name: RouterName.login,
      page: () => LoginScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: RouterName.register,
      page: () => RegisterScreen(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: RouterName.forgetPassword,
      page: () => ForgetPasswordScreen(),
      binding: ForgetPasswordBinding(),
    ),
    GetPage(
      name: RouterName.verifyOtp,
      page: () => VerifyOtpScreen(),
      binding: VerifyOtpBinding(),
    ),
    GetPage(
      name: RouterName.dashboard,
      page: () => DashboardScreen(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: RouterName.files,
      page: () => FileScreen(),
      binding: FileBinding(),
    ),
    GetPage(
      name: RouterName.project,
      page: () => ProjectScreen(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: RouterName.profile,
      page: () => ProfileScreen(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: RouterName.myFavorite,
      page: () => MyFavoriteScreen(),
      binding: MyFavoriteBinding(),
    ),
    GetPage(
      name: RouterName.notification,
      page: () => NotificationScreen(),
      binding: NotificationBinding(),
    ),
    GetPage(
      name: RouterName.myUploads,
      page: () => MyUploadsScreen(),
      binding: MyUploadsBinding(),
    ),
    GetPage(
      name: RouterName.sharedWithMe,
      page: () => SharedWithMeScreen(),
      binding: SharedWithMeBinding(),
    ),
    GetPage(
      name: RouterName.trash,
      page: () => TrashScreen(),
      binding: TrashBinding(),
    ),
    GetPage(
      name: RouterName.privacyPolicy,
      page: () => PrivacyPolicyScreen(),
      binding: PrivacyPolicyBinding(),
    ),
    GetPage(
      name: RouterName.upload,
      page: () => UploadScreen(),
      binding: UploadBinding(),
    ),
    GetPage(
      name: RouterName.changePassword,
      page: () => ChangePasswordScreen(),
      binding: ChangePasswordBinding(),
    ),
    GetPage(
      name: RouterName.editProfile,
      page: () => EditProfileScreen(),
      binding: EditProfileBinding(),
    ),
    GetPage(
      name: RouterName.projectDetail,
      page: () => ProjectDetailScreen(),
      binding: ProjectDetailBinding(),
    ),
  ];
}
