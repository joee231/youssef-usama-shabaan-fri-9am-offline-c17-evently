import 'package:evently/core/app_colors.dart';
import 'package:evently/core/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import '../core/theme_provider.dart';

import 'onboarding_provider.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OnboardingProvider(),
      child: Consumer<OnboardingProvider>(
        builder: (context, provider, _) {
          return Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            appBar: AppBar(
              backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
              leading: provider.canGoBack
                  ? IconButton(
                      onPressed: provider.previous,
                      icon: const Icon(Icons.arrow_back_ios_outlined),
                    )
                  : const SizedBox(),
              title: Center(
                child: Image.asset('assets/images/Evently_header_light.png'),
              ),
              actions: [
                !provider.isLast
                    ? TextButton(
                        onPressed: provider.skipToLast,
                        child: Text('onboarding.skip'.tr()),
                      )
                    : const SizedBox(width: 64),
              ],
            ),
            body: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: PageView.builder(
                      controller: provider.pageController,
                      itemCount: provider.pageCount,
                      onPageChanged: provider.onPageChanged,
                      itemBuilder: (context, i) {
                        return _OnboardingPage(
                          pageIndex: i,
                          provider: provider,
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SizedBox(
                      width: 300,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (provider.isLast) {
                            Navigator.of(context).pushReplacementNamed(AppRoutes.login);
                            return;
                          }
                          await provider.next();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.mainColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                        child: Text(
                          (provider.isLast
                                  ? 'onboarding.getStarted'
                                  : provider.index != 0
                                      ? 'onboarding.next'
                                      : 'onboarding.letStart')
                              .tr(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.pageIndex,
    required this.provider,
  });

  final int pageIndex;
  final OnboardingProvider provider;

  @override
  Widget build(BuildContext context) {
    final index = provider.index;
    final showLanguagePicker = index == 0;
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.themeMode == ThemeMode.dark;
    final imageColor = isDark ? Colors.white.withAlpha(204) : Colors.black.withAlpha(179);
    final blendMode = isDark ? BlendMode.srcIn : BlendMode.srcIn;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ColorFiltered(
            colorFilter: ColorFilter.mode(imageColor, blendMode),
            child: Image.asset(
              OnboardingProvider.images[pageIndex],
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 8),
          _Dots(index: index, count: provider.pageCount),
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              (index == 0
                      ? OnboardingProvider.titles[0]
                      : OnboardingProvider.titles[pageIndex])
                  .tr(),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            (index == 0
                    ? OnboardingProvider.descriptions[0]
                    : OnboardingProvider.descriptions[pageIndex])
                .tr(),
          ),
          showLanguagePicker
              ? Column(
                  children: [
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Text('onboarding.language'.tr()),
                        Spacer(),
                        TextButton(
                          onPressed: () => provider.setEnglish(context),
                          style: TextButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            backgroundColor: provider.isEnglish
                                ? AppColors.mainColor
                                : Colors.transparent,
                            foregroundColor: provider.isEnglish
                                ? Colors.white
                                : AppColors.mainColor,
                          ),
                          child: Text(
                            'onboarding.English'.tr(),
                            style: TextStyle(
                              fontWeight: provider.isEnglish
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () => provider.setArabic(context),
                          style: TextButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            backgroundColor: provider.isArabic
                                ? AppColors.mainColor
                                : Colors.transparent,
                            foregroundColor: provider.isArabic
                                ? Colors.white
                                : AppColors.mainColor,
                          ),
                          child: Text(
                            'onboarding.Arabic'.tr(),
                            style: TextStyle(
                              fontWeight: provider.isArabic
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text('onboarding.theme'.tr()),
                        const Spacer(),
                        TextButton(
                          onPressed: () => themeProvider.setTheme(ThemeMode.light),
                          style: TextButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            backgroundColor: !isDark
                                ? AppColors.mainColor
                                : Colors.transparent,
                            foregroundColor: !isDark
                                ? Colors.white
                                : AppColors.mainColor,
                          ),
                          child: Text('onboarding.light'.tr()),
                        ),
                        TextButton(
                          onPressed: () => themeProvider.setTheme(ThemeMode.dark),
                          style: TextButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            backgroundColor: isDark
                                ? AppColors.mainColor
                                : Colors.transparent,
                            foregroundColor: isDark
                                ? Colors.white
                                : AppColors.mainColor,
                          ),
                          child: Text('onboarding.dark'.tr()),
                        ),
                      ],
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.index, required this.count});

  final int index;
  final int count;

  @override
  Widget build(BuildContext context) {
    if (index == 0) return const SizedBox.shrink();

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count - 1, (i) {
        final selected = i + 1 == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: selected ? 18 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: selected ? AppColors.mainColor : Colors.black26,
            borderRadius: BorderRadius.circular(999),
          ),
        );
      }),
    );
  }
}
