import '../../models/sale.dart';

abstract class SalesRepository {
  Future<List<Sale>> fetchAll();
  Future<Sale?> fetchById(String id);
  Future<void> save(Sale sale);
}

class DummySalesRepository implements SalesRepository {
  final List<Sale> _store;

  DummySalesRepository(this._store);

  @override
  Future<List<Sale>> fetchAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return List.unmodifiable(_store);
  }

  @override
  Future<Sale?> fetchById(String id) async {
    try {
      return _store.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> save(Sale sale) async {
    _store.add(sale);
  }
}
