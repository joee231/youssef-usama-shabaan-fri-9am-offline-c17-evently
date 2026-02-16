import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'event_model.dart';
import '../core/app_toast.dart';

class EventProvider with ChangeNotifier {
  final CollectionReference eventsRef =
      FirebaseFirestore.instance.collection('events');

  String? userId;

  List<Event> events = [];
  List<Event> get favorites => events.where((e) => e.isFavorite).toList();

  void setUserId(String? id) {
    userId = id;
    fetchEvents();
  }

  Future<void> addEvent(Event event) async {
    try {
      final uid = userId ?? FirebaseAuth.instance.currentUser?.uid;
      if (uid == null || uid.isEmpty) {
        await AppToast.show('Please login first');
        return;
      }

      final docRef = eventsRef.doc();
      final newEvent = event.copyWith(id: docRef.id, userId: uid);

      await docRef.set(newEvent.toMap());
      await fetchEvents();
      await AppToast.show('Event added');
    } catch (e) {
      await AppToast.show('Failed to add event');
    }
  }

  Future<void> fetchEvents() async {
    try {
      final uid = userId ?? FirebaseAuth.instance.currentUser?.uid;
      if (uid == null || uid.isEmpty) {
        events = [];
        notifyListeners();
        return;
      }

      final snapshot = await eventsRef.where('userId', isEqualTo: uid).get();
      events = snapshot.docs
          .map((doc) => Event.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
      notifyListeners();
    } catch (e) {
      await AppToast.show('Failed to load events');
    }
  }

  Future<void> toggleFavorite(Event event) async {
    try {
      final updated = event.copyWith(isFavorite: !event.isFavorite);
      await eventsRef.doc(event.id).update({'isFavorite': updated.isFavorite});

      final index = events.indexWhere((e) => e.id == event.id);
      if (index != -1) {
        events[index] = updated;
        notifyListeners();
      } else {
        await fetchEvents();
      }

      await AppToast.show(updated.isFavorite ? 'Added to favorites' : 'Removed from favorites');
    } catch (e) {
      await AppToast.show('Failed to update favorite');
    }
  }

  Future<void> deleteEvent(String eventId) async {
    try {
      await eventsRef.doc(eventId).delete();
      events.removeWhere((e) => e.id == eventId);
      notifyListeners();
      await AppToast.show('Event deleted');
    } catch (e) {
      await AppToast.show('Failed to delete event');
    }
  }

  Future<void> updateEvent(Event event) async {
    try {
      await eventsRef.doc(event.id).update(event.toMap());
      final index = events.indexWhere((e) => e.id == event.id);
      if (index != -1) {
        events[index] = event;
        notifyListeners();
      } else {
        await fetchEvents();
      }
      await AppToast.show('Event updated');
    } catch (e) {
      await AppToast.show('Failed to update event');
    }
  }
}
