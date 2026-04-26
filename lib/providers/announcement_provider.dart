import 'package:flutter/material.dart';
import '../models/announcement.dart';
import '../services/dummy_data.dart';
import 'package:uuid/uuid.dart';

class AnnouncementProvider extends ChangeNotifier {
  List<Announcement> _announcements = [];
  bool _isLoading = false;

  List<Announcement> get announcements => _announcements;
  bool get isLoading => _isLoading;
  int get unreadCount => _announcements.where((a) => !a.isRead).length;

  void loadAnnouncements() {
    _isLoading = true;
    notifyListeners();
    _announcements = DummyData.getAnnouncements();
    _isLoading = false;
    notifyListeners();
  }

  void addAnnouncement(Announcement announcement) {
    final newAnnouncement = announcement.copyWith(id: const Uuid().v4());
    _announcements.insert(0, newAnnouncement);
    notifyListeners();
  }

  void markAsRead(String id) {
    final index = _announcements.indexWhere((a) => a.id == id);
    if (index != -1) {
      _announcements[index] = _announcements[index].copyWith(isRead: true);
      notifyListeners();
    }
  }

  void markAllAsRead() {
    _announcements = _announcements
        .map((a) => a.copyWith(isRead: true))
        .toList();
    notifyListeners();
  }

  void deleteAnnouncement(String id) {
    _announcements.removeWhere((a) => a.id == id);
    notifyListeners();
  }
}
