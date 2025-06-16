import 'package:get/get.dart';
import 'app_texts.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      AppText.onboradingTitle: "Get the Best Experience",
      AppText.onboradingSubtitle:
          "Allow access to get personalized service recommendations and real-time updates.",
      AppText.login: "Log In",
      AppText.register: "Register",
      AppText.languageTitle: 'Choose Your Preferred Language',
      AppText.next: 'Next',
      AppText.english: 'English',
      AppText.arabic: 'Arabic',
      AppText.buyer: 'Be a Buyer',
      AppText.seller: 'Be a Seller',
      AppText.onborading2Title: "Unlock a Better Experience",
      AppText.onborading2Subtitle:
          "Access Personalized Recommendations & Live Updates",
      AppText.buyerLoginTitle: "Log In to Your Buyer Account",
      AppText.sellerLoginTitle: "Log In to Your Seller Account",
      AppText.noAccount: "Don’t have an account?",
      AppText.signUp: "Sign Up",
      AppText.email: "Email",
      AppText.or: "or",
      AppText.phone: "Phone",
      AppText.enter: "Enter your",
      AppText.number: "number",
      AppText.password: "Password",
      AppText.enterPassword: "Enter your password",
      AppText.remember: "Remember me",
      AppText.forget: "Forget Password",

      /// sing up
      AppText.confirm: "Confirm",
      AppText.buyerSingUpTitle: "Create Your Buyer Account",
      AppText.sellerSingUpTitle: "Create Your Seller Account",
      AppText.haveAccount: "Already have an account?",
      AppText.name: "Name",

      /// otp
      AppText.otpVerification: "OTP Verification",
      AppText.otpTitle:
          "We’ve sent a 6-digit verification code to your email. Enter it below to confirm your account",
      AppText.enterOtp: "Enter the OTP",
      AppText.send: "Send again",
      AppText.rememberPassword: "Remember Password?",

      /// location
      AppText.addLocation: 'Store Details',
      AppText.locationSubTitle:
          'Please provide the Details of your shop or Business',
      AppText.selectLocation: 'Select Your Location',
      AppText.location: 'Business Location',
      AppText.businessName: 'Business Name',
      AppText.productCategory: 'Product Category',
      AppText.enterbusinessName: 'Enter your Business name',
      AppText.selectproductCategory: 'Select Your Product Category',

      /// reset Password
      AppText.resetPassword: 'Reset your password',
      AppText.resetPasswordTitle:
          'Enter your new password below. Make sure it’s strong and secure',
      AppText.resetPasswordButton: 'Reset Password',

      /// verificaiton
      AppText.receiveCode: 'Didn’t receive a code? ',
      AppText.requestAgain: 'Request again',
      AppText.resendCode: 'Resend code in',

      /// Product Category
      AppText.electronics: 'Electronics',
      AppText.food: 'Food & Groceries',
      AppText.clothing: 'Clothing & Shoes',
      AppText.home: 'Home & Living',
      AppText.health: 'Health & Beauty',
      AppText.sports: 'Sports & Outdoors',
      AppText.car: 'Car & Spare Parts',
      AppText.construction: 'Construction & Hardware',
      AppText.pharmacy: 'Pharmacy & Medical Supplies',
      AppText.logistics: 'Logistics & Service',

      /// Nav Bar
      AppText.homeNav: 'Home',
      AppText.posts: 'My Posts',
      AppText.chat: 'Chat',
      AppText.profile: 'Profile',

      /// profile
      AppText.language: 'Language',
      AppText.passwordManager: 'Password Manager',
      AppText.help: 'Help Center',
      AppText.policy: 'Privacy Policy',
      AppText.delete: 'Delete Account',
      AppText.logOut: 'Log Out',
      AppText.subcription: 'Subscription',

      ///logout
      AppText.yes: 'Yes, Logout',
      AppText.cancel: 'Cancel',
      AppText.areYou: 'Are you sure you want to log out?',

      /// Delete
      AppText.yesDelete: 'Yes, Delete',
      AppText.areDelete: 'Are you sure you want to Delete Account?',
      AppText.saveChanges: 'Save Change',
      AppText.languageSuccessful: 'Language has been Change Successfully',
      AppText.new1: 'New',
      AppText.current: 'Current',

      /// chat
      AppText.messages: "Inbox",

      /// help
      AppText.helpCenter:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. ',

      /// Subscription
      AppText.subscribe: "Subscribe",
      AppText.month: "One Month",
      AppText.year: "One Year",
      AppText.monthly: "Billed monthly",
      AppText.yearly: "Billed Yearly",
      AppText.access: "Full access to rituals, meditations and journeys",

      /// Seller Home Screen
      AppText.recentPost: 'Recent Post',
      AppText.productName: 'Product Name',
      AppText.brand: 'Brand',
      AppText.address: 'Address',

      /// post
      AppText.postDetail: 'Post Details',
      AppText.buyerName: 'Buyer Name',
      AppText.category: 'Category',
      AppText.description: 'Description',
      AppText.comment: 'Comment',
      AppText.viewComment: 'View Offer',
      AppText.createComment: 'Create Offer',
      AppText.distance: 'Distance',
      AppText.enterComment: 'Please Enter the Offer',
      AppText.sameBrand: 'Same Brand',

      /// Buyer Home Screen
      AppText.categories: 'Categories',
      AppText.userGuideline: 'User Guideline',
      AppText.homeScreenTitle:
          'In this marketplace app, buyers initiate the process by submitting a request, selecting their desired item category from a dropdown list that includes options like electronics, food, pharmaceuticals, and more. The request is then published and made visible to relevant sellers, who are notified and can browse active requests. Interested sellers submit offers with detailed information, pricing, and availability. The app facilitates geographic connections using tools like Google Maps, allowing buyers to consider offers based on price, quality, seller ratings, and location. Once a buyer selects an offer, secure payment is processed through the app, with an option for onsite payment if the seller is subscribed. Sellers handle delivery, and the app provides real-time shipping updates. After completion, both parties can leave ratings and feedback, fostering trust and improving the platform’s reliability.',

      /// Buyer Post
      AppText.closePost: 'Close Post',
      AppText.comments: 'Offers',
      AppText.sendMessage: 'Send Message',

      /// Seller Detail
      AppText.sellerDetails: "Seller Details",
      AppText.sellerTitle: "Seller",
      AppText.shopName: "Shop Name",

      /// Notification
      AppText.notifications: 'Notification',
      AppText.yesterday: 'Yesterday',
      AppText.noNotifications: 'No notifications available',
      AppText.hour: 'hour',
      AppText.newNotifications: 'New Notifications',
      AppText.notificationRead: 'Notification marked as read',

      /// AppSnackBar
      AppText.error: 'Error',
      AppText.success: 'Success',
      AppText.submitOffer: 'Submit Offer',
    },
    'ar_AR': {
      AppText.onboradingTitle: "احصل على أفضل تجربة",
      AppText.onboradingSubtitle:
          "اسمح بالوصول للحصول على توصيات خدمات مخصصة وتحديثات في الوقت الفعلي.",
      AppText.login: "تسجيل الدخول",
      AppText.register: "التسجيل",
      AppText.languageTitle: "اختر لغتك المفضلة",
      AppText.next: "التالي",
      AppText.english: "الإنجليزية",
      AppText.arabic: "العربية",
      AppText.buyer: "كن مشتريًا",
      AppText.seller: "كن بائعًا",
      AppText.onborading2Title: "احصل على تجربة أفضل",
      AppText.onborading2Subtitle: "الوصول إلى توصيات مخصصة وتحديثات مباشرة",
      AppText.buyerLoginTitle: "تسجيل الدخول إلى حساب المشتري الخاص بك",
      AppText.sellerLoginTitle: "تسجيل الدخول إلى حساب البائع الخاص بك",
      AppText.noAccount: "ليس لديك حساب؟",
      AppText.signUp: "تسجيل",
      AppText.email: "البريد الإلكتروني",
      AppText.or: "أو",
      AppText.phone: "الهاتف",
      AppText.enter: "أدخل رقمك",
      AppText.number: "رقم",
      AppText.password: "كلمة المرور",
      AppText.enterPassword: "أدخل كلمة مرورك",
      AppText.remember: "تذكرني",
      AppText.forget: "نسيت كلمة المرور",

      ///
      AppText.confirm: "تأكيد",
      AppText.buyerSingUpTitle: "أنشئ حساب المشتري",
      AppText.sellerSingUpTitle: "أنشئ حساب البائع",
      AppText.haveAccount: "هل لديك حساب بالفعل؟",
      AppText.name: "الاسم",

      /// otp
      AppText.otpVerification: "التحقق من كلمة المرور لمرة واحدة",
      AppText.otpTitle:
          "لقد أرسلنا رمز تحقق مكونًا من 6 أرقام إلى بريدك الإلكتروني. أدخله أدناه لتأكيد حسابك",
      AppText.enterOtp: "أدخل كلمة المرور لمرة واحدة",
      AppText.send: "أرسل مرة أخرى",
      AppText.rememberPassword: "تذكر كلمة المرور؟",

      /// location
      AppText.addLocation: "تفاصيل المتجر",
      AppText.locationSubTitle: "يرجى إدخال تفاصيل متجرك أو عملك",
      AppText.selectLocation: "حدد موقعك",
      AppText.location: "موقع العمل",
      AppText.businessName: "اسم العمل",
      AppText.productCategory: "فئة المنتج",
      AppText.enterbusinessName: "أدخل اسم عملك",
      AppText.selectproductCategory: "اختر فئة المنتج الخاص بك",

      /// reset Password
      AppText.resetPassword: "إعادة تعيين كلمة المرور",
      AppText.resetPasswordTitle:
          "أدخل كلمة المرور الجديدة أدناه. تأكد من أنها قوية وآمنة",
      AppText.resetPasswordButton: 'إعادة تعيين كلمة المرور',

      /// verificaiton
      AppText.receiveCode: 'لم تستلم الرمز؟',
      AppText.requestAgain: 'طلب مرة أخرى',
      AppText.resendCode: 'إعادة إرسال الرمز في',

      /// Product Category
      AppText.electronics: "إلكترونيات",
      AppText.food: "أطعمة وبقالة",
      AppText.clothing: "ملابس وأحذية",
      AppText.home: "المنزل والمعيشة",
      AppText.health: "الصحة والجمال",
      AppText.sports: "الرياضة والأنشطة الخارجية",
      AppText.car: "سيارات وقطع غيار",
      AppText.construction: "إنشاءات ومعدات",
      AppText.pharmacy: "صيدليات ولوازم طبية",
      AppText.logistics: 'الخدمات اللوجستية والخدمات',

      /// Nav Bar
      AppText.homeNav: "الرئيسية",
      AppText.posts: "منشوراتي",
      AppText.chat: "دردشة",
      AppText.profile: "الملف الشخصي",

      /// profile
      AppText.language: "اللغة",
      AppText.passwordManager: "مدير كلمات المرور",
      AppText.help: "مركز المساعدة",
      AppText.policy: "سياسة الخصوصية",
      AppText.delete: "حذف الحساب",
      AppText.logOut: "تسجيل الخروج",
      AppText.subcription: 'الاشتراك',

      ///logout
      AppText.yes: ' نعم، تسجيل الخروج',
      AppText.cancel: 'إلغاء',
      AppText.areYou: ' هل أنت متأكد من رغبتك في تسجيل الخروج؟',

      /// Delete
      AppText.yesDelete: ' نعم، حذف',
      AppText.areDelete: ' هل أنت متأكد من رغبتك في حذف الحساب؟',
      AppText.saveChanges: 'حفظ التغيير',
      AppText.languageSuccessful: 'تم تغيير اللغة بنجاح',
      AppText.new1: 'جديد',
      AppText.current: 'حاضِر',

      /// chat
      AppText.messages: "صندوق الوارد",

      /// help
      AppText.helpCenter:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut Labore et dolore magna aliqua. إننا لا نسمح إلا بالحد الأدنى من النشاط الذي نمارسه من خلال العمل، ولا نتركه بعيدًا عن أي شيء يترتب على ذلك.',

      /// Subscription
      AppText.subscribe: "يشترك",
      AppText.month: "شهر واحد",
      AppText.year: "سنة واحدة",
      AppText.monthly: "يتم دفع الفاتورة شهريًا",
      AppText.yearly: "يتم الفوترة سنويًا",
      AppText.access: "الوصول الكامل إلى الطقوس والتأملات والرحلات",

      /// Seller Home Screen
      AppText.recentPost: 'آخر المشاركات',
      AppText.productName: 'اسم المنتج',
      AppText.brand: 'ماركة',
      AppText.address: 'عنوان',

      /// Post
      AppText.postDetail: 'تفاصيل المنشور',
      AppText.buyerName: 'اسم المشتري',
      AppText.category: 'فئة',
      AppText.description: 'وصف',
      AppText.comment: 'تعليق',
      AppText.viewComment: 'عرض العرض',
      AppText.createComment: 'إنشاء عرض',
      AppText.distance: 'مسافة',
      AppText.enterComment: 'الرجاء إدخال العرض',
      AppText.sameBrand: 'نفس العلامة التجارية',

      /// Buyer Home Screen
      AppText.categories: 'فئات',
      AppText.userGuideline: 'دليل المستخدم',
      AppText.homeScreenTitle:
          'في تطبيق السوق هذا، يبدأ المشترون عملية الشراء بإرسال طلب، واختيار فئة المنتج المطلوبة من قائمة منسدلة تتضمن خيارات مثل الإلكترونيات، والمواد الغذائية، والأدوية، وغيرها. يُنشر الطلب بعد ذلك ويُتاح للبائعين المعنيين، الذين يتلقون إشعارًا ويتمكنون من تصفح الطلبات النشطة. يُقدم البائعون المهتمون عروضًا تتضمن معلومات مفصلة، ​​والأسعار، والتوافر. يُسهّل التطبيق التواصل الجغرافي باستخدام أدوات مثل خرائط جوجل، مما يسمح للمشترين بتقييم العروض بناءً على السعر، والجودة، وتقييمات البائع، والموقع. بمجرد اختيار المشتري لعرض ما، تتم معالجة الدفع الآمن من خلال التطبيق، مع إمكانية الدفع في الموقع إذا كان البائع مشتركًا. يتولى البائعون عملية التسليم، ويوفر التطبيق تحديثات فورية للشحن. بعد إتمام عملية الشراء، يمكن لكلا الطرفين ترك تقييماتهم وملاحظاتهم، مما يعزز الثقة ويعزز موثوقية المنصة.',

      /// Buyer Post
      AppText.closePost: 'إغلاق المنشور',
      AppText.comments: 'العروض',
      AppText.sendMessage: 'إرسال رسالة',

      /// Seller Detail
      AppText.sellerDetails: "تفاصيل البائع",
      AppText.sellerTitle: "بائع",
      AppText.shopName: "اسم المتجر",

      /// Notification
      AppText.notifications: 'إشعار',
      AppText.yesterday: 'أمس',
      AppText.noNotifications: 'لا توجد إشعارات متاحة',
      AppText.hour: 'ساعة',
      AppText.newNotifications: 'الإشعارات الجديدة',
      AppText.notificationRead: 'تم وضع علامة على الإشعار كمقروء',

      /// AppSnackBar
      AppText.error: 'خطأ',
      AppText.success: 'نجاح',
      AppText.submitOffer: 'إرسال العرض',
    },
  };
}
