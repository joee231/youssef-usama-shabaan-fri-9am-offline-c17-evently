import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../core/app_prefs.dart';

class OnboardingProvider extends ChangeNotifier {
  OnboardingProvider() : pageController = PageController();

  final PageController pageController;

  int index = 0;

  static const List<String> images = <String>[
    'assets/images/onboarding_image1_light.png',
    'assets/images/onboarding_image2_light.png',
    'assets/images/onboarding_image3_light.png',
    'assets/images/onboarding_image4_light.png',
  ];

  static const List<String> descriptions = <String>[
    'onboarding.desc1',
    'onboarding.desc2',
    'onboarding.desc3',
    'onboarding.desc4',
  ];

  static const List<String> titles = <String>[
    'onboarding.title1',
    'onboarding.title2',
    'onboarding.title3',
    'onboarding.title4',
  ];

  int get pageCount => images.length;
  bool get isLast => index == pageCount - 1;
  bool get canGoBack => index > 0;

  void onPageChanged(int value) {
    index = value;
    notifyListeners();
  }

  Future<void> next() async {
    if (isLast) return;
    await pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  Future<void> previous() async {
    if (!canGoBack) return;
    await pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  Future<void> skipToLast() async {
    await pageController.animateToPage(
      pageCount - 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  Locale selectedLocale = const Locale('en');
  bool get isEnglish => selectedLocale.languageCode == 'en';
  bool get isArabic => selectedLocale.languageCode == 'ar';

  Future<void> changeLanguage(BuildContext context, Locale locale) async {
    selectedLocale = locale;
    await context.setLocale(locale);
    notifyListeners();
  }

  Future<void> setEnglish(BuildContext context) async {
    selectedLocale = const Locale('en');
    await AppPrefs.setLocale(selectedLocale);
    await context.setLocale(selectedLocale);
    notifyListeners();
  }

  Future<void> setArabic(BuildContext context) async {
    selectedLocale = const Locale('ar');
    await AppPrefs.setLocale(selectedLocale);
    await context.setLocale(selectedLocale);
    notifyListeners();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
