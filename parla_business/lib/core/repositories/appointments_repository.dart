import '../../models/appointment.dart';

abstract class AppointmentsRepository {
  Future<List<Appointment>> fetchAll();
  Future<Appointment?> fetchById(String id);
  Future<void> save(Appointment appointment);
  Future<void> updateStatus(String id, AppointmentStatus status);
}

class DummyAppointmentsRepository implements AppointmentsRepository {
  final List<Appointment> _store;

  DummyAppointmentsRepository(this._store);

  @override
  Future<List<Appointment>> fetchAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return List.unmodifiable(_store);
  }

  @override
  Future<Appointment?> fetchById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    try {
      return _store.firstWhere((a) => a.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> save(Appointment appointment) async {
    _store.add(appointment);
  }

  @override
  Future<void> updateStatus(String id, AppointmentStatus status) async {
    final i = _store.indexWhere((a) => a.id == id);
    if (i != -1) _store[i] = _store[i].copyWith(status: status);
  }
}
