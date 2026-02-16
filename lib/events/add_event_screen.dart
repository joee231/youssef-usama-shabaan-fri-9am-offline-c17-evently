import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:intl/intl.dart';

import '../core/app_colors.dart';
import '../core/widgets/app_text_form_field.dart';
import 'event_provider.dart';
import 'event_model.dart';

class AddEventScreen extends StatefulWidget {
   AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final List<String> headerTitles = [
    'All',
    'Sports',
    'Birthday',
    'Exhibition',
    'Meeting',
  ];

  final List<IconData> headerIcons = [
    Icons.category,
    Icons.sports,
    Icons.cake_outlined,
    Icons.emoji_events,
    Icons.meeting_room,
  ];

  final Map<String, String> categoryImages = {
    'All': 'assets/images/event_item.png',
    'Sports': 'assets/images/Sport_light.png',
    'Birthday': 'assets/images/Birthday_light.png',
    'Exhibition': 'assets/images/Exhibition_light.png',
    'Meeting': 'assets/images/Meeting_light.png',
  };
  final Map<String, String> categoryImagesDark = {
    'All': 'assets/images/book_club_dark.png',
    'Sports': 'assets/images/Sport_dark.png',
    'Birthday': 'assets/images/Birthday_dark.png',
    'Exhibition': 'assets/images/Exhibition_dark.png',
    'Meeting': 'assets/images/Meeting_dark.png',
  };
  int selectedTabIndex = 0;

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final timeFmt = DateFormat('hh:mm a');
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('addEvent.title'.tr()))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 32),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 180,
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    isDark
                      ? categoryImagesDark[headerTitles[selectedTabIndex]] ?? 'assets/images/event_item.png'
                      : categoryImages[headerTitles[selectedTabIndex]] ?? 'assets/images/event_item.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 40,
                width: double.infinity,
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
              const SizedBox(height: 16),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('addEvent.eventTitle'),
              ),
              const SizedBox(height: 8),
              AppTextFormField(
                controller: titleController,
                labelText: 'addEvent.eventTitle'.tr(),
              ),
              const SizedBox(height: 16),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('addEvent.eventDescription'),
              ),
              const SizedBox(height: 8),
              AppTextFormField(
                controller: descriptionController,
                hintText: 'addEvent.eventDescription'.tr(),
                maxLines: 5,
                labelText: '',
              ),
              const SizedBox(height: 16),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('addEvent.date'),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.calendar_month,
                    color: AppColors.mainColor,
                  ),
                  const SizedBox(width: 8),
                  Text('addEvent.date'.tr()),
                  const Spacer(),
                  TextButton(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2100),
                        builder: (context, child) {
                          if (!isDark) return child!;
                          final theme = Theme.of(context);
                          return Theme(
                            data: theme.copyWith(
                              colorScheme: theme.colorScheme.copyWith(
                                brightness: Brightness.dark,
                                primary: AppColors.mainColor,
                                onPrimary: Colors.white,
                                surface: theme.scaffoldBackgroundColor,
                                onSurface: Colors.white,
                              ),

                              textButtonTheme: TextButtonThemeData(
                                style: TextButton.styleFrom(
                                  foregroundColor: AppColors.mainColor,
                                ),
                              ),
                            ),
                            child: child!,
                          );
                        },
                      );
                      if (picked != null) setState(() => selectedDate = picked);
                    },
                    child: Text(
                      selectedDate == null
                          ? 'addEvent.chooseDate'.tr()
                          : selectedDate!.toString().split(' ')[0],
                    ),
                  ),

                ],
              ),
              Row(
                children: [
                  Icon(
                    Icons.timelapse,
                    color: AppColors.mainColor,
                  ),
                  const SizedBox(width: 8),
                  Text('addEvent.time'.tr()),
                  const Spacer(),
                  TextButton(
                    onPressed: () async {
                      final picked = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                        builder: (context, child) {
                          if (!isDark) return child!;
                          final theme = Theme.of(context);
                          return Theme(
                            data: theme.copyWith(
                              colorScheme: theme.colorScheme.copyWith(
                                brightness: Brightness.dark,
                                primary: AppColors.mainColor,
                                onPrimary: Colors.white,
                                surface: theme.scaffoldBackgroundColor,
                                onSurface: Colors.white,
                              ),

                              textButtonTheme: TextButtonThemeData(
                                style: TextButton.styleFrom(
                                  foregroundColor: AppColors.mainColor,
                                ),
                              ),
                            ),
                            child: child!,
                          );
                        },
                      );
                      if (picked != null) setState(() => selectedTime = picked);
                    },
                    child: Text(
                      selectedTime == null
                          ? 'addEvent.chooseTime'.tr()
                          : timeFmt.format(
                              DateTime(
                                0,
                                1,
                                1,
                                selectedTime!.hour,
                                selectedTime!.minute,
                              ),
                            ),
                    ),
                  ),

                ],
              ),
              SizedBox(
                width: 343,
                child: ElevatedButton(
                  onPressed: () async {
                    if (titleController.text.isEmpty || descriptionController.text.isEmpty || selectedDate == null || selectedTime == null) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('addEvent.fillAll'.tr())));
                      return;
                    }
                    final dateTime = DateTime(
                      selectedDate!.year,
                      selectedDate!.month,
                      selectedDate!.day,
                      selectedTime!.hour,
                      selectedTime!.minute,
                    );
                    final imageUrl = isDark
                      ? categoryImagesDark[headerTitles[selectedTabIndex]] ?? 'assets/images/event_item.png'
                      : categoryImages[headerTitles[selectedTabIndex]] ?? 'assets/images/event_item.png';
                    final event = Event(
                      id: '',
                      userId: '',
                      title: titleController.text,
                      description: descriptionController.text,
                      imageUrl: imageUrl,
                      dateTime: dateTime,
                      category: headerTitles[selectedTabIndex],
                      isFavorite: false,
                    );
                    await Provider.of<EventProvider>(context, listen: false).addEvent(event);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.mainColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: EdgeInsets.all(16),
                  ),
                  child: Text('addEvent.add'.tr()),
                ),
              ),


            ],
          ),
        ),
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
            _localizedCategory(title).tr(),
            style: TextStyle(color: contentColor),
          ),
        ],
      ),
    );
  }

  String _localizedCategory(String raw) {
    if (raw == 'All') return 'home.all';
    if (raw == 'Sports') return 'home.sports';
    if (raw == 'Birthday') return 'home.birthday';
    if (raw == 'Exhibition') return 'home.exhibition';
    if (raw == 'Meeting') return 'home.meeting';
    return raw;
  }
}
