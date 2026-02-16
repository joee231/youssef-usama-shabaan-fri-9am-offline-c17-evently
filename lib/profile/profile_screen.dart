import 'package:easy_localization/easy_localization.dart';
import 'package:evently/auth/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_prefs.dart';
import '../core/theme_provider.dart';
import '../core/widgets/app_bottom_nav_bar.dart';
import '../core/widgets/app_fab.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.themeMode == ThemeMode.dark;
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children:  [
            SizedBox(height: 100),
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/images/profile.png'),
            ),
            Consumer<AuthProvider>(
              builder: (context, auth, _) {
                return Text(
                  auth.displayName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
            SizedBox(height: 8),
            Text('profile.title'.tr(), style: TextStyle(fontSize: 16, color: Colors.grey),),
            SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('profile.darkMode'.tr()),
                  Spacer(),
                  Switch(
                    value: isDark,
                    onChanged: (value) {
                      themeProvider.toggleTheme(value);
                    },
                  ),
                ]
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('profile.languages'.tr()),
                  Spacer(),
                  IconButton(
                    onPressed: () async {
                      showModalBottomSheet(
                        context: context,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                        ),
                        builder: (context) {
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ListTile(
                                title: Text('onboarding.English'.tr()),
                                onTap: () async {
                                  await AppPrefs.setLocale(const Locale('en'));
                                  await EasyLocalization.of(context)!.setLocale(const Locale('en'));
                                  Navigator.of(context).pop();
                                },
                              ),
                              ListTile(
                                title: Text('onboarding.Arabic'.tr()),
                                onTap: () async {
                                  await AppPrefs.setLocale(const Locale('ar'));
                                  await EasyLocalization.of(context)!.setLocale(const Locale('ar'));
                                  Navigator.of(context).pop();
                                },
                              ),
                            ],
                          );
                        },
                      );
                    },
                    icon: Icon(Icons.arrow_forward_ios),
                  )
                ]
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('profile.logout'.tr()),
                  Spacer(),
                  IconButton(
                    onPressed: () async {
                      await context.read<AuthProvider>().signOut();
                      if (!context.mounted) return;
                      Navigator.of(context)
                          .pushNamedAndRemoveUntil('/login', (r) => false);
                    },
                    icon: Icon(Icons.logout),
                  )
                ]
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 2),
      floatingActionButton: AppFAB(
      ),
    );
  }
}
