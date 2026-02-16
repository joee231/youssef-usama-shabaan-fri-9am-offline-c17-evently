import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:intl/intl.dart';

import '../core/app_colors.dart';
import '../core/widgets/app_text_form_field.dart';
import 'event_model.dart';
import 'event_provider.dart';

class EditEventScreen extends StatefulWidget {
  const EditEventScreen({super.key, required this.event});

  final Event event;

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  late final TextEditingController titleController;
  late final TextEditingController descriptionController;

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.event.title);
    descriptionController = TextEditingController(text: widget.event.description);
    selectedDate = widget.event.dateTime;
    selectedTime = TimeOfDay.fromDateTime(widget.event.dateTime);
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final timeFmt = DateFormat('hh:mm a');

    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Event'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                widget.event.imageUrl,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Text('addEvent.eventTitle'.tr()),
            const SizedBox(height: 8),
            AppTextFormField(
              controller: titleController,
              labelText: 'addEvent.eventTitle'.tr(),
            ),
            const SizedBox(height: 16),
            Text('addEvent.eventDescription'.tr()),
            const SizedBox(height: 8),
            AppTextFormField(
              controller: descriptionController,
              hintText: 'addEvent.eventDescription'.tr(),
              maxLines: 5,
              labelText: '',
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.calendar_month, color: AppColors.mainColor),
                const SizedBox(width: 8),
                Text('addEvent.date'.tr()),
                const Spacer(),
                TextButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: selectedDate ?? DateTime.now(),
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
                Icon(Icons.timelapse, color: AppColors.mainColor),
                const SizedBox(width: 8),
                Text('addEvent.time'.tr()),
                const Spacer(),
                TextButton(
                  onPressed: () async {
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: selectedTime ?? TimeOfDay.now(),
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
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.mainColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () async {
                  if (selectedDate == null || selectedTime == null) return;

                  final dt = DateTime(
                    selectedDate!.year,
                    selectedDate!.month,
                    selectedDate!.day,
                    selectedTime!.hour,
                    selectedTime!.minute,
                  );

                  final updated = widget.event.copyWith(
                    title: titleController.text,
                    description: descriptionController.text,
                    dateTime: dt,
                  );

                  await context.read<EventProvider>().updateEvent(updated);

                  if (!context.mounted) return;
                  Navigator.pop(context);
                },
                child: const Text('Update'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
