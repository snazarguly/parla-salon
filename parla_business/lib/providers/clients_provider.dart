import 'package:flutter/material.dart';
import '../models/models.dart';
import '../core/utils/dummy_data.dart';
import '../core/repositories/clients_repository.dart';

class ClientStats {
  final int appointmentCount;
  final double totalSpent;
  const ClientStats({this.appointmentCount = 0, this.totalSpent = 0});
}

class ClientsProvider with ChangeNotifier {
  final ClientsRepository _repository;
  List<Client> _clients = [...dummyClients];
  bool _isLoading = false;
  String? _error;

  List<Client> get clients => _clients;
  bool get isLoading => _isLoading;
  String? get error => _error;

  ClientsProvider({ClientsRepository? repository})
      : _repository = repository ?? DummyClientsRepository([...dummyClients]) {
    _load();
  }

  Future<void> _load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _clients = await _repository.fetchAll();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  ClientStats getStatsForClient(String id) {
    const map = {
      '1': ClientStats(appointmentCount: 12, totalSpent: 480),
      '2': ClientStats(appointmentCount: 5, totalSpent: 285),
      '3': ClientStats(appointmentCount: 8, totalSpent: 320),
    };
    return map[id] ?? const ClientStats();
  }

  List<Client> searchClients(String query) {
    if (query.isEmpty) return _clients;
    final lower = query.toLowerCase();
    return _clients.where((c) {
      return c.name.toLowerCase().contains(lower) ||
          (c.phone?.toLowerCase().contains(lower) ?? false) ||
          (c.email?.toLowerCase().contains(lower) ?? false);
    }).toList();
  }

  Client? getById(String id) {
    try {
      return _clients.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  void addClient(Client client) {
    _clients.add(client);
    notifyListeners();
  }

  void updateClientBlock(String id, bool isBlocked) {
    final index = _clients.indexWhere((c) => c.id == id);
    if (index != -1) {
      final old = _clients[index];
      _clients[index] = Client(
        id: old.id,
        name: old.name,
        phone: old.phone,
        email: old.email,
        notes: old.notes,
        allergyNotes: old.allergyNotes,
        tags: old.tags,
        isBlocked: isBlocked,
        createdAt: old.createdAt,
      );
      notifyListeners();
    }
  }

  void removeClient(String id) {
    _clients.removeWhere((c) => c.id == id);
    notifyListeners();
  }
}
