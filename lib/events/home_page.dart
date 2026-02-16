import 'package:evently/core/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';

import '../core/widgets/app_bottom_nav_bar.dart';
import '../core/widgets/app_fab.dart';
import '../core/widgets/event_item.dart';
import 'event_provider.dart';
import '../auth/auth_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedTabIndex = 0;

  final List<IconData> headerIcons = [
    Icons.category,
    Icons.sports,
    Icons.cake_outlined,
    Icons.emoji_events,
    Icons.meeting_room,
  ];

  final List<String> headerTitles = [
    'All',
    'Sports',
    'Birthday',
    'Exhibition',
    'Meeting',
  ];

  @override
  void initState() {
    super.initState();
    Future.microtask(
        () => Provider.of<EventProvider>(context, listen: false).fetchEvents());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:  [
                      Text('home.welcomeBack'.tr()),
                      SizedBox(height: 8),
                      Consumer<AuthProvider>(
                        builder: (context, auth, _) {
                          return Text(auth.displayName);
                        },
                      ),
                    ],
                  ),
                  const Spacer(),
                  SizedBox(
                    width: 40,
                    height: 38,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 8,
                        ),
                      ),
                      child: const Icon(Icons.light_mode_outlined),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 40,
                    height: 38,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.mainColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 8,
                        ),
                      ),
                      child: const Text('EN'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: headerIcons.length,
                  itemBuilder: (context, index) {
                    final isSelected = index == selectedTabIndex;
                    return Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: GestureDetector(
                        onTap: () {
                          setState(() => selectedTabIndex = index);
                        },
                        child: headerTab(
                          isSelected: isSelected,
                          icon: headerIcons[index],
                          title: headerTitles[index],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Consumer<EventProvider>(
                  builder: (context, eventProvider, _) {
                    final events = selectedTabIndex == 0
                        ? eventProvider.events
                        : eventProvider.events
                            .where((e) => e.category == headerTitles[selectedTabIndex])
                            .toList();
                    if (events.isEmpty) {
                      return Center(child: Text('home.noEvents'.tr()));
                    }
                    return ListView.builder(
                      itemCount: events.length,
                      itemBuilder: (context, index) {
                        final event = events[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: eventItem(event: event),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 0),
      floatingActionButton: AppFAB(
      ),
    );
  }

  Widget headerTab({
    required bool isSelected,
    required IconData icon,
    required String title,
  }) {
    final backgroundColor =
        isSelected ? AppColors.mainColor : Colors.transparent;
    final borderColor = isSelected ? AppColors.mainColor : Colors.black26;
    final contentColor = isSelected ? Colors.white : Colors.black87;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: contentColor, size: 18),
          const SizedBox(width: 8),
          Text(
            localizedCategory(title).tr(),
            style: TextStyle(color: contentColor),
          ),
        ],
      ),
    );
  }

  String localizedCategory(String raw) {
    if (raw == 'All') return 'home.all';
    if (raw == 'Sports') return 'home.sports';
    if (raw == 'Birthday') return 'home.birthday';
    if (raw == 'Exhibition') return 'home.exhibition';
    if (raw == 'Meeting') return 'home.meeting';
    return raw;
  }
}
