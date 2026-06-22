import 'package:flutter/material.dart';
import '../models/order.dart';
import '../services/order_repository.dart';

class OrderDetailsScreen extends StatelessWidget {
  final Order order;
  const OrderDetailsScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final repo = OrderRepository.instance;
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Order')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'No Antre: ${order.queueNumber}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text('${order.name} • ${order.vehicleType}'),
            const SizedBox(height: 8),
            Text('Merek: ${order.brand}'),
            const SizedBox(height: 8),
            Text('Plat: ${order.licensePlate}'),
            const SizedBox(height: 8),
            Text('Jenis: ${order.washType}'),
            const SizedBox(height: 12),
            Text('Total: Rp ${order.price}'),
            const SizedBox(height: 24),
            Row(
              children: [
                ElevatedButton(
                  onPressed: order.completed
                      ? null
                      : () {
                          repo.markCompleted(order.queueNumber);
                          Navigator.of(context).pop();
                        },
                  child: const Text('Tandai Selesai'),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () {
                    repo.removeOrder(order.queueNumber);
                    Navigator.of(context).pop();
                  },
                  child: const Text('Batal / Hapus'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
