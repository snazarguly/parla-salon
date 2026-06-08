import '../../models/models.dart';
import '../../models/notification_item.dart';

final dummyStaff = [
  const Staff(id: '1', name: 'Süleýman Nazargulyýew', color: '#7c6cfa', role: 'owner'),
  const Staff(id: '2', name: 'Aýgül',  color: '#3ecf8e', role: 'staff'),
  const Staff(id: '3', name: 'Merdan', color: '#f59e0b', role: 'staff'),
];

final dummyClients = [
  Client(id: '1', name: 'Parla',    phone: '+993 65 390773', createdAt: DateTime.now()),
  Client(id: '2', name: 'Jane Doe', email: 'jane@example.com', createdAt: DateTime.now(), allergyNotes: 'Allergic to specific shampoos', tags: ['Regular', 'Vip']),
  Client(id: '3', name: 'John Doe', email: 'john@example.com', createdAt: DateTime.now()),
];

final dummyCategories = [
  const ServiceCategory(id: '1', name: 'Saç bejeriş', color: '#A8527E', count: 2),
  const ServiceCategory(id: '2', name: 'Gözellik & Estetika', color: '#6F5CC2', count: 3),
];

final dummyServices = [
  Service(id: '1', name: 'Saç kesim',          durationMinutes: 50, price: 40, categoryId: '1', category: dummyCategories[0]),
  Service(id: '2', name: 'Saç reňki',          durationMinutes: 55, price: 57, categoryId: '1', category: dummyCategories[0]),
  Service(id: '3', name: 'Manikýur',           durationMinutes: 30, price: 25, categoryId: '2', category: dummyCategories[1]),
  Service(id: '4', name: 'Pediküre',           durationMinutes: 40, price: 30, categoryId: '2', category: dummyCategories[1]),
  Service(id: '5', name: 'Manikýur + Pediküre',durationMinutes: 50, price: 45, categoryId: '2', category: dummyCategories[1]),
];

final _today = DateTime.now();

final dummyAppointments = [
  Appointment(
    id: '1', staffId: '1', serviceId: '1',
    status: AppointmentStatus.confirmed,
    startTime: DateTime(_today.year, _today.month, _today.day, 11, 0),
    endTime:   DateTime(_today.year, _today.month, _today.day, 11, 50),
    price: 40, refNumber: 'APT-9A6F0FA5',
    client: dummyClients[2], staff: dummyStaff[0], service: dummyServices[0],
  ),
  Appointment(
    id: '2', staffId: '1', serviceId: '1',
    status: AppointmentStatus.started,
    startTime: DateTime(_today.year, _today.month, _today.day, 12, 30),
    endTime:   DateTime(_today.year, _today.month, _today.day, 13, 20),
    price: 40, refNumber: 'APT-393A51BD',
    client: dummyClients[0], staff: dummyStaff[0], service: dummyServices[0],
  ),
  Appointment(
    id: '3', staffId: '1', serviceId: '2',
    status: AppointmentStatus.booked,
    startTime: DateTime(_today.year, _today.month, _today.day, 13, 0),
    endTime:   DateTime(_today.year, _today.month, _today.day, 13, 55),
    price: 57, refNumber: 'APT-D45EF515',
    client: dummyClients[1], staff: dummyStaff[0], service: dummyServices[1],
  ),
];

final dummyNotifications = [
  NotificationItem(
    id: 'n1',
    title: 'Täze ýazgy',
    body: 'John Doe — Saç kesim, 13:00',
    time: DateTime(2026, 5, 23, 9, 0),
    clientInitial: 'J',
    isUnread: true,
    category: 'appointments',
  ),
  NotificationItem(
    id: 'n2',
    title: 'Syn galdy',
    body: 'Parla — 5 ýyldyz',
    time: DateTime(2026, 5, 22, 18, 30),
    clientInitial: 'P',
    category: 'reviews',
  ),
  NotificationItem(
    id: 'n3',
    title: 'Bahşyş aldy',
    body: 'Jane Doe — ₸10.00',
    time: DateTime(2026, 5, 22, 14, 0),
    clientInitial: 'J',
    category: 'tips',
  ),
];

final dummySales = [
  Sale(
    id: '1',
    appointmentId: '1',
    clientId: '3',
    staffId: '1',
    subtotal: 40.0,
    discount: 5.0,
    tip: 10.0,
    serviceCharge: 2.0,
    tax: 3.5,
    total: 50.5,
    status: 'completed',
    saleNumber: 1001,
    createdAt: DateTime(2026, 5, 23, 11, 55),
    payments: [
      Payment(
        id: 'p1',
        saleId: '1',
        method: PaymentMethod.cash,
        amount: 50.5,
        createdAt: DateTime(2026, 5, 23, 11, 55),
      ),
    ],
  ),
];
