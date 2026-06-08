import 'package:flutter/material.dart';
import '../models/models.dart';
import '../core/utils/dummy_data.dart';
import '../core/repositories/appointments_repository.dart';

class AppointmentsProvider with ChangeNotifier {
  final AppointmentsRepository _repository;
  List<Appointment> _appointments = [...dummyAppointments];
  bool _isLoading = false;
  String? _error;

  List<Appointment> get appointments => _appointments;
  bool get isLoading => _isLoading;
  String? get error => _error;

  AppointmentsProvider({AppointmentsRepository? repository})
      : _repository = repository ?? DummyAppointmentsRepository([...dummyAppointments]) {
    _load();
  }

  Future<void> _load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _appointments = await _repository.fetchAll();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() => _load();

  List<Appointment> getAppointmentsForDate(DateTime date) {
    return _appointments.where((apt) {
      return apt.startTime.year == date.year &&
          apt.startTime.month == date.month &&
          apt.startTime.day == date.day;
    }).toList();
  }

  Appointment? getById(String id) {
    try {
      return _appointments.firstWhere((apt) => apt.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> addAppointment(Appointment appointment) async {
    await _repository.save(appointment);
    _appointments = [..._appointments, appointment];
    notifyListeners();
  }

  Future<void> updateAppointmentStatus(String id, AppointmentStatus status) async {
    await _repository.updateStatus(id, status);
    final index = _appointments.indexWhere((apt) => apt.id == id);
    if (index != -1) {
      _appointments[index] = _appointments[index].copyWith(status: status);
      notifyListeners();
    }
  }

  void removeAppointment(String id) {
    _appointments.removeWhere((apt) => apt.id == id);
    notifyListeners();
  }
}
