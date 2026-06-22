import 'package:flutter/material.dart';
import '../services/order_repository.dart';
import 'order_details_screen.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final repo = OrderRepository.instance;
    return Scaffold(
      appBar: AppBar(title: const Text('Order')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Order', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Cari nama atau nomor antre',
              ),
              onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async => await repo.init(),
                child: ValueListenableBuilder<List>(
                  valueListenable: repo.orders,
                  builder: (context, list, _) {
                    final filtered = list
                        .where(
                          (o) =>
                              o.name.toLowerCase().contains(_query) ||
                              o.queueNumber.contains(_query),
                        )
                        .toList();
                    if (filtered.isEmpty) {
                      return const Center(child: Text('Belum ada order'));
                    }
                    return ListView.separated(
                      itemCount: filtered.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 8),
                      itemBuilder: (context, i) {
                        final o = filtered[i];
                        return Card(
                          child: ListTile(
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => OrderDetailsScreen(order: o),
                              ),
                            ),
                            title: Text('${o.name} — ${o.vehicleType}'),
                            subtitle: Text(
                              'No antre ${o.queueNumber} • Rp ${o.price}',
                            ),
                            trailing: o.completed
                                ? const Icon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                  )
                                : ElevatedButton(
                                    onPressed: () =>
                                        repo.markCompleted(o.queueNumber),
                                    child: const Text('Selesai'),
                                  ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
