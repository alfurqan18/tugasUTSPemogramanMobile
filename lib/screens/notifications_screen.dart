import 'package:flutter/material.dart';
import '../services/order_repository.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = OrderRepository.instance;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Notifikasi', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          Expanded(
            child: ValueListenableBuilder<List>(
              valueListenable: repo.orders,
              builder: (context, list, _) {
                final completed = list.where((o) => o.completed).toList();
                if (completed.isEmpty) {
                  return const Center(child: Text('Belum ada notifikasi'));
                }
                return ListView.builder(
                  itemCount: completed.length,
                  itemBuilder: (context, i) {
                    final o = completed[i];
                    return ListTile(
                      leading: const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                      ),
                      title: Text('Pesanan ${o.queueNumber} selesai'),
                      subtitle: Text('${o.name} • Rp ${o.price}'),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
