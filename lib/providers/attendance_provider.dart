import 'package:flutter/material.dart';

class AttendanceProvider extends ChangeNotifier {
  final Map<String, bool> _attendance = {}; // key: title pertemuan

  bool isPresent(String key) {
    return _attendance[key] ?? false;
  }

  void toggle(String key) {
    _attendance[key] = !(_attendance[key] ?? false);
    notifyListeners();
  }
}