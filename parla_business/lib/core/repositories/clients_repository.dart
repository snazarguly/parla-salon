import '../../models/client.dart';

abstract class ClientsRepository {
  Future<List<Client>> fetchAll();
  Future<Client?> fetchById(String id);
}

class DummyClientsRepository implements ClientsRepository {
  final List<Client> _store;

  DummyClientsRepository(this._store);

  @override
  Future<List<Client>> fetchAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return List.unmodifiable(_store);
  }

  @override
  Future<Client?> fetchById(String id) async {
    try {
      return _store.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }
}
