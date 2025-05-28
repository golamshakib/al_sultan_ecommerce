import 'package:get/get.dart';
import 'app_texts.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      AppText.onboradingTitle: "Get the Best Experience",
      AppText.onboradingSubtitle:
          "Allow access to get personalized service recommendations and real-time updates.",
      AppText.login: "Log in",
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
    },
  };
}
