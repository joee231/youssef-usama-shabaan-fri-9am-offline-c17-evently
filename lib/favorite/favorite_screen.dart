import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/widgets/app_bottom_nav_bar.dart';
import '../core/widgets/app_text_form_field.dart';
import '../core/widgets/event_item.dart';
import '../core/widgets/app_fab.dart';
import '../events/event_provider.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              AppTextFormField(
                controller: searchController,
                labelText: 'search',
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                suffixIcon: const Icon(Icons.search),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Consumer<EventProvider>(
                  builder: (context, eventProvider, _) {
                    final events = eventProvider.favorites;
                    if (events.isEmpty) {
                      return const Center(child: Text('No favorites yet.'));
                    }
                    return ListView.builder(
                      itemCount: events.length,
                      itemBuilder: (context, index) {
                        final event = events[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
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
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 1),
      floatingActionButton: AppFAB(
      ),
    );
  }
}
