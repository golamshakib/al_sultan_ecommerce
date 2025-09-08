class AppUrls {
  AppUrls._();

  // static const String _baseUrl = 'https://employee-beryl.vercel.app/api/v1';
  // static const String login = '$_baseUrl/auth/login';

  static const String _baseUrl = 'http://102.213.182.126:8601/api/v1';
  // static const String _baseUrl = 'http://10.0.30.6:8601/api/v1';

  /// auth
  static const String login = '$_baseUrl/auth/login';
  static const String createUser = "$_baseUrl/auth/create-account";
  static const String verifyOTP = "$_baseUrl/auth/email-verify";
  static const String resendOTP = "$_baseUrl/auth/resend-otp";
  static const String forgotPassword = "$_baseUrl/auth/forgot-password";
  static const String resetPassword = "$_baseUrl/auth/reset-password";
  static const String changePassword = "$_baseUrl/auth/change-password";

  /// store
  static const String stores = '$_baseUrl/stores/create';

  /// post
  static const String post = '$_baseUrl/posts/create';
  static const String myPost = '$_baseUrl/posts/my-post';
  static const String forSeller = '$_baseUrl/posts/for-seller';
  static const String detail = '$_baseUrl/posts/detail';

  /// review
  static const String reviews = '$_baseUrl/reviews';

  /// user
  static const String seller = "$_baseUrl/users/seller";
  static const String profile = "$_baseUrl/users/me";
  static const String updateProfile = "$_baseUrl/users/update-profile";
  static const String uploadsProfilePhoto =
      "$_baseUrl/users/me/uploads-profile-photo";

  /// notification
  static const String notifications = "$_baseUrl/notifications";

  /// chat
  static const String chat = "$_baseUrl/chats/getMyChat";
  static const String sendFileMessage = "$_baseUrl/chats/send-file-message";

  /// Payment
  static const String payments = "$_baseUrl/payments/initiate";
  static const String confirm = "$_baseUrl/payments/confirm";

  /// ws
  static String socketUrl = "ws://102.213.182.126:8601";
  // static String socketUrl = "ws://10.0.20.19:8602";
}
