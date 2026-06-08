import 'package:flutter/material.dart';
import '../models/models.dart';
import '../core/utils/dummy_data.dart';
import '../core/repositories/sales_repository.dart';

class CheckoutProvider with ChangeNotifier {
  final SalesRepository _salesRepository;
  Client? _selectedClient;
  final List<Service> _cartItems = [];
  double _discount = 0.0;
  double _tip = 0.0;
  final double _taxRate = 0.08;
  final double _serviceCharge = 2.00;
  List<Sale> _completedSales = [...dummySales];

  CheckoutProvider({SalesRepository? salesRepository})
      : _salesRepository = salesRepository ?? DummySalesRepository([...dummySales]) {
    _loadSales();
  }

  Future<void> _loadSales() async {
    try {
      _completedSales = await _salesRepository.fetchAll();
      notifyListeners();
    } catch (_) {}
  }

  Client? get selectedClient => _selectedClient;
  List<Service> get cartItems => _cartItems;
  double get discount => _discount;
  double get tip => _tip;
  List<Sale> get completedSales => _completedSales;

  double get subtotal => _cartItems.fold(0.0, (sum, item) => sum + item.price);

  double get tax => (subtotal - _discount) * _taxRate;

  double get serviceCharge => _cartItems.isEmpty ? 0.0 : _serviceCharge;

  double get total {
    if (_cartItems.isEmpty) return 0.0;
    final value = subtotal - _discount + tax + _serviceCharge + _tip;
    return value < 0.0 ? 0.0 : value;
  }

  void setSelectedClient(Client? client) {
    _selectedClient = client;
    notifyListeners();
  }

  void addToCart(Service service) {
    _cartItems.add(service);
    notifyListeners();
  }

  void removeFromCart(String serviceId) {
    _cartItems.removeWhere((item) => item.id == serviceId);
    notifyListeners();
  }

  void setDiscount(double amount) {
    _discount = amount;
    notifyListeners();
  }

  void setTip(double amount) {
    _tip = amount;
    notifyListeners();
  }

  void clearCart() {
    _selectedClient = null;
    _cartItems.clear();
    _discount = 0.0;
    _tip = 0.0;
    notifyListeners();
  }

  void loadFromAppointment(Appointment appointment) {
    _selectedClient = appointment.client;
    _cartItems.clear();
    if (appointment.service != null) {
      _cartItems.add(appointment.service!);
    }
    _discount = 0.0;
    _tip = 0.0;
    notifyListeners();
  }

  Sale? getSaleById(String id) {
    try {
      return _completedSales.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> completeSale(PaymentMethod method, String staffId, {String? appointmentId}) async {
    final saleId = 'sale_${DateTime.now().millisecondsSinceEpoch}';
    final payments = [
      Payment(
        id: 'pay_${DateTime.now().millisecondsSinceEpoch}',
        saleId: saleId,
        method: method,
        amount: total,
        createdAt: DateTime.now(),
      ),
    ];

    final newSale = Sale(
      id: saleId,
      appointmentId: appointmentId,
      clientId: _selectedClient?.id,
      staffId: staffId,
      subtotal: subtotal,
      discount: _discount,
      tip: _tip,
      serviceCharge: serviceCharge,
      tax: tax,
      total: total,
      status: 'completed',
      saleNumber: 1000 + _completedSales.length + 1,
      createdAt: DateTime.now(),
      payments: payments,
    );

    await _salesRepository.save(newSale);
    _completedSales = [..._completedSales, newSale];
    notifyListeners();
  }
}
