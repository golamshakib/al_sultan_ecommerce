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

      AppText.pleaseFillAllFields: 'Please fill all the fields',
      AppText.passwordsDoNotMatch: 'Password and Confirm Password do not match',
      AppText.otpSentToMail: 'OTP has been sent to your mail',
      AppText.failedToCreateAccount: 'Failed to create account',
      AppText.registrationError:
          'An error occurred during registration. Please try again.',
      AppText.emailExist: 'This email is already registered',
      AppText.emailRequired: 'Email is required.',
      AppText.invalidEmailAddress: 'Invalid email address.',
      AppText.passwordRequired: 'Password is required.',
      AppText.passwordMinLength: 'Password must be at least 6 characters long.',
      AppText.passwordUppercase:
          'Password must contain at least one uppercase letter.',
      AppText.passwordNumber: 'Password must contain at least one number.',
      AppText.passwordSpecialChar:
          'Password must contain at least one special character.',
      AppText.phoneNumberRequired: 'Phone number is required.',
      AppText.invalidPhoneNumber:
          'Invalid phone number format (10 digits required).',
      AppText.nameRequired: 'Name is required.',
      AppText.nameMinLength: 'Name must be at least 2 characters long.',
      AppText.usernameRequired: 'Username is required.',
      AppText.invalidUsername:
          'Username must be 3–15 characters and contain only letters, numbers, and underscores.',
      AppText.confirmPasswordRequired: 'Please confirm your password.',
      AppText.fieldRequired: '%s is required.',
      AppText.addressRequired: 'Address is required.',
      AppText.addressMinLength: 'Address must be at least 10 characters.',
      AppText.zipCodeRequired: 'ZIP Code is required.',
      AppText.invalidZipCode: 'Invalid ZIP Code format.',

      AppText.otpResentSuccess: 'OTP resent successfully',
      AppText.failedToResendOtp: 'Failed to resend OTP',
      AppText.requestTimedOut: 'Request timed out. Please try again.',
      AppText.errorResendingOtp: 'An error occurred while resending OTP',
      AppText.pleaseEnterOtp: 'Please enter your OTP',
      AppText.otpInvalid: 'OTP must be 6 digits',
      AppText.otpIncorrect: 'OTP is incorrect',
      AppText.otpExpired: 'OTP is expired',
      AppText.otpVerificationSuccess: 'OTP verification has been successful',
      AppText.failedToRetrieveAccessToken: 'Failed to retrieve access token',
      AppText.emailVerificationSuccess:
          'Email verification has been successful',
      AppText.errorVerifyingOtp: 'An error occurred during OTP verification',

      AppText.selectServices: 'Select Category',
      AppText.locationServicesDisabled: 'Location services are disabled',
      AppText.locationPermissionDenied: 'Location permission denied',
      AppText.locationPermissionPermanentlyDenied:
          'Location permission permanently denied',
      AppText.errorGettingLocation: 'Error getting location: %s',
      AppText.errorFetchingAddress: 'Error fetching address: %s',
      AppText.pleaseSelectLocation: 'Please select a location on the map',
      AppText.invalidStoreCategory: 'Invalid store category selected',
      AppText.storeCreatedSuccess: 'Store created successfully',
      AppText.failedToCreateStore: 'Failed to create store',
      AppText.errorStoringLocation: 'Error storing location: %s',
      AppText.pleaseEnterEmail: 'Please enter your email address',
      AppText.emailNotExist: 'Email does not exist',
      AppText.errorProcessingRequest:
          'An error occurred while processing your request',
      AppText.passwordChangedSuccess: 'Password changed successfully!',
      AppText.failedToResetPassword: 'Failed to reset password',
      AppText.errorResettingPassword: 'An error occurred. Please try again',

      AppText.pleaseEnterEmailAndPassword: 'Please enter the email & password',
      AppText.passwordNotMatch: 'Password does not match',
      AppText.userNotExist: 'User does not exist',
      AppText.userBlocked: 'User is blocked',
      AppText.confirmEmailVerification: 'Please confirm verify your email',
      AppText.updateStoreLocation: 'Please update store location',
      AppText.invalidUserType: 'Invalid user type',
      AppText.errorDuringLogin: 'An error occurred during login',

      AppText.oldAndNewPasswordSame:
          'Your old and new password are the same. Change password',
      AppText.passwordUpdatedSuccess: 'Password updated successfully',
      AppText.failedToUpdatePassword: 'Failed to update password',
      AppText.errorChangingPassword:
          'An error occurred while changing password',

      AppText.createPost: "Create Post",
      AppText.postInformation: "Post Information",
      AppText.enterProductName: "Enter Product Name",
      AppText.brandName: "Brand Name",
      AppText.enterBrandName: "Enter Brand Name",
      AppText.enterProductDescription: "Enter Product Description",
      AppText.uploadImage: "Upload Image",
      AppText.photo: "Photo",
      AppText.post: "Post",

      AppText.invalidFileType: 'Invalid file type: %s',
      AppText.postCreatedSuccess: 'Post created successfully',
      AppText.failedToCreatePost: 'Failed to create post',
      AppText.errorCreatingPost: 'An error occurred while creating post',

      AppText.sellerReviewTitle: 'Seller Review',
      AppText.sellerLabel: 'Seller',
      AppText.sellerExperienceQuestion: 'How was Seller Experience with you?',
      AppText.overallRating: 'Your overall rating',
      AppText.addDetailedReview: 'Add detailed review',
      AppText.enterReviewHint: 'Enter Your Review',
      AppText.cancelButton: 'Cancel',
      AppText.submitButton: 'Submit',
      AppText.pleaseGiveReview: 'Please Give Your Review',
      AppText.reviewSubmittedSuccess: 'Review has been submitted successfully',
      AppText.alreadyRatedUser: 'You have already rated this user',
      AppText.errorOccurred: 'An error occurred',
      AppText.failedReview: "Failed to Review submit",

      AppText.noSellerList: 'No Seller List available',
      AppText.noCommentsFound: 'No comments found',
      AppText.unknownUser: 'Unknown User',
      AppText.offerSentSuccessfully: 'Offer Has been Sent Successfully',
      AppText.failedToSendOffer: 'Failed to send Offer',

      AppText.noProfileAvailbe: "No Profile Data Available",
      AppText.nameError: "Name cannot be empty.",

      AppText.updateProfile: "Name has beed update Successfully",
      AppText.failedProfile: "Failed to update name",
      AppText.updateImage: "Profile Image has beed update Successfully",
      AppText.failedImage: "Failed to update profile Image",
      AppText.markaSRead: "Notification has been Mark as Read Successfully",
      AppText.failedMark: "Failed to mark as read",

      /// Message
      AppText.typeMessage: 'Type a message...',
      AppText.image: 'Image',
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

      AppText.pleaseFillAllFields: 'يرجى ملء جميع الحقول',
      AppText.passwordsDoNotMatch:
          'كلمة المرور وتأكيد كلمة المرور غير متطابقتين',
      AppText.otpSentToMail: 'تم إرسال رمز التحقق إلى بريدك الإلكتروني',
      AppText.failedToCreateAccount: 'فشل في إنشاء الحساب',
      AppText.registrationError:
          'حدث خطأ أثناء التسجيل. يرجى المحاولة مرة أخرى.',
      AppText.emailRequired: 'البريد الإلكتروني مطلوب.',
      AppText.invalidEmailAddress: 'عنوان بريد إلكتروني غير صالح.',
      AppText.passwordRequired: 'كلمة المرور مطلوبة.',
      AppText.passwordMinLength:
          'يجب أن تكون كلمة المرور مكونة من 6 أحرف على الأقل.',
      AppText.passwordUppercase:
          'يجب أن تحتوي كلمة المرور على حرف كبير واحد على الأقل.',
      AppText.passwordNumber:
          'يجب أن تحتوي كلمة المرور على رقم واحد على الأقل.',
      AppText.passwordSpecialChar:
          'يجب أن تحتوي كلمة المرور على رمز خاص واحد على الأقل.',
      AppText.phoneNumberRequired: 'رقم الهاتف مطلوب.',
      AppText.invalidPhoneNumber: 'تنسيق رقم الهاتف غير صالح (مطلوب 10 أرقام).',
      AppText.nameRequired: 'الاسم مطلوب.',
      AppText.nameMinLength: 'يجب أن يكون الاسم مكونًا من حرفين على الأقل.',
      AppText.usernameRequired: 'اسم المستخدم مطلوب.',
      AppText.invalidUsername:
          'يجب أن يكون اسم المستخدم مكونًا من 3-15 حرفًا ويحتوي فقط على حروف وأرقام وشرطات سفلية.',
      AppText.confirmPasswordRequired: 'يرجى تأكيد كلمة المرور.',
      AppText.fieldRequired: '%s مطلوب.',
      AppText.addressRequired: 'العنوان مطلوب.',
      AppText.addressMinLength:
          'يجب أن يكون العنوان مكونًا من 10 أحرف على الأقل.',
      AppText.zipCodeRequired: 'الرمز البريدي مطلوب.',
      AppText.invalidZipCode: 'تنسيق الرمز البريدي غير صالح.',
      AppText.emailExist: 'عنوان البريد الإلكترونى هذا مسجل بالفعل',

      AppText.otpResentSuccess: 'تم إعادة إرسال رمز التحقق بنجاح',
      AppText.failedToResendOtp: 'فشل في إعادة إرسال رمز التحقق',
      AppText.requestTimedOut: 'انتهت مهلة الطلب. يرجى المحاولة مرة أخرى.',
      AppText.errorResendingOtp: 'حدث خطأ أثناء إعادة إرسال رمز التحقق',
      AppText.pleaseEnterOtp: 'يرجى إدخال رمز التحقق',
      AppText.otpInvalid: 'يجب أن يكون رمز التحقق مكونًا من 6 أرقام',
      AppText.otpIncorrect: 'رمز التحقق غير صحيح',
      AppText.otpExpired: 'انتهت صلاحية رمز التحقق',
      AppText.otpVerificationSuccess: 'تم التحقق من رمز التحقق بنجاح',
      AppText.failedToRetrieveAccessToken: 'فشل في استرداد رمز الوصول',
      AppText.emailVerificationSuccess: 'تم التحقق من البريد الإلكتروني بنجاح',
      AppText.errorVerifyingOtp: 'حدث خطأ أثناء التحقق من رمز التحقق',

      AppText.selectServices: 'اختر الفئة',
      AppText.locationServicesDisabled: 'خدمات الموقع معطلة',
      AppText.locationPermissionDenied: 'تم رفض إذن الموقع',
      AppText.locationPermissionPermanentlyDenied:
          'تم رفض إذن الموقع بشكل دائم',
      AppText.errorGettingLocation: 'خطأ في الحصول على الموقع: %s',
      AppText.errorFetchingAddress: 'خطأ في جلب العنوان: %s',
      AppText.pleaseSelectLocation: 'يرجى تحديد موقع على الخريطة',
      AppText.invalidStoreCategory: 'تم تحديد فئة متجر غير صالحة',
      AppText.storeCreatedSuccess: 'تم إنشاء المتجر بنجاح',
      AppText.failedToCreateStore: 'فشل في إنشاء المتجر',
      AppText.errorStoringLocation: 'خطأ في تخزين الموقع: %s',
      AppText.pleaseEnterEmail: 'يرجى إدخال عنوان بريدك الإلكتروني',
      AppText.emailNotExist: 'البريد الإلكتروني غير موجود',
      AppText.errorProcessingRequest: 'حدث خطأ أثناء معالجة طلبك',
      AppText.passwordChangedSuccess: 'تم تغيير كلمة المرور بنجاح!',
      AppText.failedToResetPassword: 'فشل في إعادة تعيين كلمة المرور',
      AppText.errorResettingPassword: 'حدث خطأ. يرجى المحاولة مرة أخرى',

      AppText.pleaseEnterEmailAndPassword:
          'يرجى إدخال البريد الإلكتروني وكلمة المرور',
      AppText.passwordNotMatch: 'كلمة المرور غير متطابقة',
      AppText.userNotExist: 'المستخدم غير موجود',
      AppText.userBlocked: 'المستخدم محظور',
      AppText.confirmEmailVerification: 'يرجى تأكيد التحقق من بريدك الإلكتروني',
      AppText.updateStoreLocation: 'يرجى تحديث موقع المتجر',
      AppText.invalidUserType: 'نوع المستخدم غير صالح',
      AppText.errorDuringLogin: 'حدث خطأ أثناء تسجيل الدخول',

      AppText.oldAndNewPasswordSame:
          'كلمة المرور القديمة والجديدة متطابقتان. قم بتغيير كلمة المرور',
      AppText.passwordUpdatedSuccess: 'تم تحديث كلمة المرور بنجاح',
      AppText.failedToUpdatePassword: 'فشل في تحديث كلمة المرور',
      AppText.errorChangingPassword: 'حدث خطأ أثناء تغيير كلمة المرور',

      AppText.createPost: "إنشاء منشور",
      AppText.postInformation: "معلومات النشر",
      AppText.enterProductName: "أدخل اسم المنتج",
      AppText.brandName: "اسم العلامة التجارية",
      AppText.enterBrandName: "أدخل اسم العلامة التجارية",
      AppText.enterProductDescription: "أدخل وصف المنتج",
      AppText.uploadImage: "رفع صورة",
      AppText.photo: "الصورة",
      AppText.post: "بريد",

      AppText.invalidFileType: 'نوع الملف غير صالح: %s',
      AppText.postCreatedSuccess: 'تم إنشاء المنشور بنجاح',
      AppText.failedToCreatePost: 'فشل في إنشاء المنشور',
      AppText.errorCreatingPost: 'حدث خطأ أثناء إنشاء المنشور',

      AppText.sellerReviewTitle: 'مراجعة البائع',
      AppText.sellerLabel: 'البائع',
      AppText.sellerExperienceQuestion: 'كيف كانت تجربتك مع البائع؟',
      AppText.overallRating: 'تقييمك العام',
      AppText.addDetailedReview: 'أضف مراجعة مفصلة',
      AppText.enterReviewHint: 'أدخل مراجعتك',
      AppText.cancelButton: 'إلغاء',
      AppText.submitButton: 'إرسال',
      AppText.pleaseGiveReview: 'يرجى إعطاء مراجعتك',
      AppText.reviewSubmittedSuccess: 'تم إرسال المراجعة بنجاح',
      AppText.alreadyRatedUser: 'لقد قمت بالفعل بتقييم هذا المستخدم',
      AppText.errorOccurred: 'حدث خطأ',
      AppText.failedReview: "فشل في مراجعة الإرسال",

      AppText.noSellerList: 'لا توجد قائمة بائعين متاحة',
      AppText.noCommentsFound: 'لا توجد تعليقات',
      AppText.unknownUser: 'مستخدم غير معروف',
      AppText.offerSentSuccessfully: 'تم إرسال العرض بنجاح',
      AppText.failedToSendOffer: 'فشل في إرسال العرض',

      AppText.noProfileAvailbe: "لا توجد بيانات ملف تعريف متاحة",
      AppText.nameError: "لا يمكن أن يكون الإسم فارغًا.",
      AppText.updateProfile: "تم تحديث الاسم بنجاح",
      AppText.failedProfile: "فشل تحديث الاسم",
      AppText.updateImage: "تم تحديث صورة الملف الشخصي بنجاح",
      AppText.failedImage: "فشل تحديث صورة الملف الشخصي",
      AppText.markaSRead: "تم وضع علامة مقروءة على الإشعار بنجاح",
      AppText.failedMark: "فشل وضع علامة مقروءة",

      /// Message
      AppText.typeMessage: 'اكتب رسالة...',
      AppText.image: 'صورة',
    },
  };
}
