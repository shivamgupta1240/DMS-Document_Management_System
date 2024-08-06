import 'package:get/get.dart';

abstract class AppValues {
  static const double padding = 16;
  static const double padding_zero = 0;
  static const double halfPadding = 8;
  static const double smallPadding = 10;
  static const double extraSmallPadding = 6;
  static const double largePadding = 24;
  static const double extraLargePadding = 32;
  static const double padding_4 = 4;
  static const double padding_2 = 2;
  static const double padding_3 = 3;
  static const double buttonVerticalPadding = 12;

  static const double margin = 16;
  static const double margin_zero = 0;
  static const double smallMargin = 8;
  static const double extraSmallMargin = 6;
  static const double largeMargin = 24;
  static const double margin_40 = 40;
  static const double margin_32 = 32;
  static const double margin_18 = 18;
  static const double margin_2 = 2;
  static const double margin_4 = 4;
  static const double margin_6 = 6;
  static const double margin_12 = 12;
  static const double margin_10 = 10;
  static const double margin_30 = 30;
  static const double margin_20 = 20;
  static const double extraLargeMargin = 36;
  static const double marginBelowVerticalLine = 64;
  static const double extraLargeSpacing = 96;

  static const double radius = 16;
  static const double radius_zero = 0;
  static const double smallRadius = 8;
  static const double radius_6 = 6;
  static const double radius_12 = 12;
  static const double largeRadius = 24;
  static const double roundedButtonRadius = 24;
  static const double extraLargeRadius = 36;

  static const double elevation = 16;
  static const double smallElevation = 8;
  static const double extraSmallElevation = 4;
  static const double largeElevation = 24;

  static const double circularImageDefaultSize = 90;
  static const double circularImageSize_30 = 30;
  static const double circularImageDefaultBorderSize = 0;
  static const double circularImageDefaultElevation = 0;
  static const double momentThumbnailDefaultSize = 80;
  static const double momentSmallThumbnailDefaultSize = 32;
  static const double collectionThumbnailDefaultSize = 150;
  static const double defaultViewPortFraction = 0.9;
  static const int defaultAnimationDuration = 300;
  static const double listBottomEmptySpace = 200;
  static const double maxButtonWidth = 496;
  static const double stackedImageDefaultBorderSize = 4;
  static const double stackedImageDefaultSpaceFactor = 0.4;
  static const double stackedImageDefaultSize = 30;

  static const double iconDefaultSize = 24;
  static const double emoticonDefaultSize = 22;
  static const double iconSize_20 = 20;
  static const double iconSize_22 = 22;
  static const double iconSize_18 = 18;
  static const double iconSmallSize = 16;
  static const double iconSmallerSize = 12;
  static const double iconSize_14 = 14;
  static const double iconSize_28 = 28;
  static const double iconLargeSize = 36;
  static const double iconExtraLargerSize = 96;
  static const double appBarIconSize = 32;

  static const double customAppBarSize = 144.0;
  static const double collapsedAppBarSize = 70.0;

  static const int loggerLineLength = 120;
  static const int loggerErrorMethodCount = 8;
  static const int loggerMethodCount = 2;

  static const double fullViewPort = 1;
  static const double indicatorDefaultSize = 8;
  static const double indicatorShadowBlurRadius = 1;
  static const double indicatorShadowSpreadRadius = 0;
  static const double appbarActionRippleRadius = 50;
  static const double activeIndicatorSize = 8;
  static const double inactiveIndicatorSize = 10;
  static const double datePickerHeightOnIos = 270;
  static const int maxCharacterCountOfQuote = 108;
  static const double barrierColorOpacity = 0.4;

  static const int defaultPageSize = 10;
  static const int defaultPageNumber = 1;
  static const int defaultDebounceTimeInMilliSeconds = 1000;
  static const int defaultThrottleTimeInMilliSeconds = 500;

  static const double height_16 = 16;

  static String DEFAULT_ERROR_MESSAGE = 'Something went wrong';
  static const String IS_LOGGED_IN = 'IS_LOGGED_IN';
  // static const String IS_STUDENT_LOGIN = 'IS_STUDENT_LOGIN';
  static const String IS_TRIP_STARTED = 'IS_TRIP_STARTED';
  static const String REFRESH_TOKEN = 'JWT_SESSION_TOKEN';
  static const String API_TOKEN = 'TOKEN_STRING_KEY';
  static const String LAST_LOCATION_UPDATE = 'LAST_LOCATION_UPDATE';
  static const String DEVICE_ID = 'DEVICE_ID';
  static const String USER_DATA = 'USER_DATA';
  static const String USER_ID = 'USER_ID';
  static const String FIREBASE_TOKEN = 'FIREBASE_TOKEN';
  static const String IS_INTRO_DISPLAYED = 'IS_INTRO_DISPLAYED';

  static const String NOTIFICATION_TYPE_LIKE_POST = 'like_post';
  static const String NOTIFICATION_TYPE_LIKE_COMMENT = 'like_comment';
  static const String NOTIFICATION_TYPE_POST_COMMENT = 'post_comment';
  static const String NOTIFICATION_TYPE_START_FOLLOW = 'start_follow';
  static const String NOTIFICATION_TYPE_NEW_STORY = 'new_story';
  static const String NOTIFICATION_TYPE_NEW_TIPS = 'new_tips';
  static const String NOTIFICATION_TYPE_RECEIVED_COIN = 'recieved_coins';
  static const String NOTIFICATION_TYPE_UPDATE_WALLET = 'update_wallet';
  static const String NOTIFICATION_TYPE_WALLET_UPDATED = 'wallet_updated';
  static const String NOTIFICATION_TYPE_TRANSFER_COIN = 'transfer_coins';
  static const String NOTIFICATION_TYPE_CHATS = 'chat';
  static const String NOTIFICATION_TYPE_NEW_SUBS = 'new_subscription';
  static const String NOTIFICATION_TYPE_DOC_REJECTED = 'document_rejected';
  static const String NOTIFICATION_TYPE_DOC_APPROVED = 'document_approved';
  static const String NOTIFICATION_TYPE_VERIFICATION_UPDATES = 'VERIFICATION_UPDATES';
  static const String NOTIFICATION_TYPE_NEW_SUBSCRIBER = 'NEW_SUBSCRIBER';
  static const String NOTIFICATION_TYPE_PAYOUT_UPDATES = 'PAYOUT_UPDATES';
  static const String NOTIFICATION_TYPE_TAG_IN_POST = 'TAG_IN_POST';
  static const String NOTIFICATION_TYPE_LIVE_STREAM = 'live_stream';
  static const String NOTIFICATION_TYPE_NEW_LIVESTREAM = 'new_livestream';
  static const String NOTIFICATION_TYPE_POLL_VOTE = 'poll_vote';
  static const String CHAT_TOKEN_STRING_KEY = 'CHAT_TOKEN_STRING_KEY';
  static const String APP_LANGUAGE_KEY = 'APP_LANGUAGE_KEY';
  static const String TRACKING_ACTIVE = 'TRACKING_ACTIVE';
}
