import 'package:al_sultan_ecommerce/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/bindings/controller_binder.dart';
import 'core/utils/constants/app_sizer.dart';
import 'core/utils/constants/app_sizes.dart';
import 'core/utils/constants/app_translations.dart';
import 'core/utils/theme/theme.dart';
import 'features/language/controller/language_controller.dart';

class PlatformUtils {
  static bool get isIOS =>
      foundation.defaultTargetPlatform == TargetPlatform.iOS;
  static bool get isAndroid =>
      foundation.defaultTargetPlatform == TargetPlatform.android;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final LanguageController languageController = Get.put(LanguageController());
    AppSizes().init(context);
    return Directionality(
      textDirection: TextDirection.ltr, // Enforce LTR for the entire app
      child: Sizer(
        builder: (context, orientation, deviceType) {
          return GetMaterialApp(
            debugShowCheckedModeBanner: false,
            initialRoute: AppRoute.init,
            getPages: AppRoute.routes,
            initialBinding: ControllerBinder(),
            themeMode: ThemeMode.system,
            theme: _getLightTheme(),
            darkTheme: _getDarkTheme(),
            defaultTransition:
                PlatformUtils.isIOS ? Transition.cupertino : Transition.fade,
            builder: (context, child) {
              // Reinforce LTR directionality and handle platform-specific theming
              return Directionality(
                textDirection: TextDirection.ltr, // Double enforcement of LTR
                child:
                    PlatformUtils.isIOS
                        ? CupertinoTheme(
                          data: CupertinoThemeData(
                            textTheme: CupertinoTextThemeData(
                              textStyle: GoogleFonts.poppins(),
                            ),
                          ),
                          child: child!,
                        )
                        : child!,
              );
            },
            translations: AppTranslations(),
            locale: Locale(languageController.language.value),
            fallbackLocale: const Locale('en', 'US'),
            // Localization delegates without const
            localizationsDelegates: [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en', 'US'), // English
              // Add other supported locales as needed, e.g., Locale('ar', 'SA')
            ],
            // Prevent GetMaterialApp from applying RTL based on locale
            localeResolutionCallback: (locale, supportedLocales) {
              return Locale(languageController.language.value, '');
            },
          );
        },
      ),
    );
  }

  ThemeData _getLightTheme() {
    return PlatformUtils.isIOS
        ? AppTheme.lightTheme.copyWith(platform: TargetPlatform.iOS)
        : AppTheme.lightTheme;
  }

  ThemeData _getDarkTheme() {
    return PlatformUtils.isIOS
        ? AppTheme.darkTheme.copyWith(platform: TargetPlatform.iOS)
        : AppTheme.darkTheme;
  }
}
