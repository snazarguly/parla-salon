import 'package:flutter/material.dart';

class CalendarProvider with ChangeNotifier {
  DateTime _selectedDate = DateTime(
    2026,
    5,
    23,
  ); // Default to match dummy data date
  // Support multi-select staff IDs; use 'All' to represent no filtering
  final Set<String> _selectedStaffIds = {'All'};
  int _selectedViewIndex = 0; // 0: Day, 1: 3 Day, 2: Week, 3: Month

  DateTime get selectedDate => _selectedDate;
  Set<String> get selectedStaffIds => _selectedStaffIds;
  int get selectedViewIndex => _selectedViewIndex;

  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void toggleStaffSelection(String id) {
    if (id == 'All') {
      _selectedStaffIds
        ..clear()
        ..add('All');
    } else {
      // If 'All' was selected, remove it when selecting a real staff
      if (_selectedStaffIds.contains('All')) {
        _selectedStaffIds.remove('All');
      }

      if (_selectedStaffIds.contains(id)) {
        _selectedStaffIds.remove(id);
      } else {
        _selectedStaffIds.add(id);
      }

      // If no specific staff left, revert to 'All'
      if (_selectedStaffIds.isEmpty) {
        _selectedStaffIds.add('All');
      }
    }

    notifyListeners();
  }

  void setSelectedViewIndex(int index) {
    _selectedViewIndex = index;
    notifyListeners();
  }
}
