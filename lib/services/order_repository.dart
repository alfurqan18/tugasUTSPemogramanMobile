import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/order.dart';

class OrderRepository {
  OrderRepository._private();
  static final OrderRepository instance = OrderRepository._private();

  final ValueNotifier<List<Order>> orders = ValueNotifier<List<Order>>([]);
  SharedPreferences? _prefs;
  static const _kOrdersKey = 'doorsmeer_orders';
  static const _kLastQueueKey = 'doorsmeer_last_queue';
  int _lastQueue = 1000;

  String _generateQueue() {
    _lastQueue += 1;
    _prefs?.setInt(_kLastQueueKey, _lastQueue);
    return _lastQueue.toString();
  }

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _lastQueue = _prefs?.getInt(_kLastQueueKey) ?? _lastQueue;
    final raw = _prefs?.getString(_kOrdersKey);
    if (raw != null && raw.isNotEmpty) {
      try {
        final list = jsonDecode(raw) as List<dynamic>;
        orders.value = list
            .map((e) => Order.fromJson(e as Map<String, dynamic>))
            .toList();
      } catch (_) {
        orders.value = [];
      }
    }
  }

  void addOrder(Order o) {
    orders.value = [...orders.value, o];
    _save();
  }

  Order createAndAdd({
    required String name,
    required String vehicleType,
    String? subtype,
    required String brand,
    required String licensePlate,
    required String washType,
    required int price,
  }) {
    final q = _generateQueue();
    final o = Order(
      name: name,
      vehicleType: vehicleType,
      subtype: subtype,
      brand: brand,
      licensePlate: licensePlate,
      washType: washType,
      price: price,
      queueNumber: q,
    );
    addOrder(o);
    return o;
  }

  void markCompleted(String queue) {
    orders.value = orders.value.map((o) {
      if (o.queueNumber == queue) {
        o.completed = true;
      }
      return o;
    }).toList();
    _save();
  }

  void removeOrder(String queue) {
    orders.value = orders.value.where((o) => o.queueNumber != queue).toList();
    _save();
  }

  void _save() {
    try {
      final list = orders.value.map((e) => e.toJson()).toList();
      _prefs?.setString(_kOrdersKey, jsonEncode(list));
    } catch (_) {}
  }
}
