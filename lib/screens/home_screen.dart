import 'package:flutter/material.dart';
import '../services/order_repository.dart';
import '../services/api_client.dart';
import 'order_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _nameCtl = TextEditingController();
  final _plateCtl = TextEditingController();

  String _vehicle = 'Motor';
  String _subtype = 'Motor Kecil';
  String _brand = 'Honda';
  String _washType = 'Standard';

  int get _price {
    if (_vehicle == 'Motor') {
      return _subtype == 'Motor Besar' ? 20000 : 15000;
    }
    // Mobil
    return _washType == 'Standard' ? 40000 : 50000;
  }

  @override
  void dispose() {
    _nameCtl.dispose();
    _plateCtl.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _nameCtl.text.trim();
    final plate = _plateCtl.text.trim();
    if (name.isEmpty || plate.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama dan plat harus diisi')),
      );
      return;
    }

    final repo = OrderRepository.instance;
    final order = repo.createAndAdd(
      name: name,
      vehicleType: _vehicle,
      subtype: _vehicle == 'Motor' ? _subtype : null,
      brand: _brand,
      licensePlate: plate,
      washType: _vehicle == 'Motor' ? 'Motor $_subtype' : _washType,
      price: _price,
    );

    // Fire-and-forget send to backend stub
    ApiClient.instance.sendOrder(order.toJson());

    _nameCtl.clear();
    _plateCtl.clear();

    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pesanan dibuat',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text('No antre: ${order.queueNumber}'),
            const SizedBox(height: 8),
            Text('${order.name} • ${order.vehicleType} • Rp ${order.price}'),
            const SizedBox(height: 16),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text('Tutup'),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const OrderScreen()),
                    );
                  },
                  child: const Text('Lihat Order'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView(
        children: [
          const SizedBox(height: 8),
          Text('Buat Order', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          TextField(
            controller: _nameCtl,
            decoration: const InputDecoration(labelText: 'Nama'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _vehicle,
            items: const [
              DropdownMenuItem(value: 'Motor', child: Text('Motor')),
              DropdownMenuItem(value: 'Mobil', child: Text('Mobil')),
            ],
            onChanged: (v) => setState(() => _vehicle = v ?? 'Motor'),
            decoration: const InputDecoration(labelText: 'Jenis Kendaraan'),
          ),
          const SizedBox(height: 12),
          if (_vehicle == 'Motor') ...[
            DropdownButtonFormField<String>(
              initialValue: _subtype,
              items: const [
                DropdownMenuItem(
                  value: 'Motor Besar',
                  child: Text('Motor Besar (PCX, NMAX...)'),
                ),
                DropdownMenuItem(
                  value: 'Motor Kecil',
                  child: Text('Motor Kecil'),
                ),
              ],
              onChanged: (v) => setState(() => _subtype = v ?? 'Motor Kecil'),
              decoration: const InputDecoration(labelText: 'Ukuran Motor'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _brand,
              items: const [
                DropdownMenuItem(value: 'Honda', child: Text('Honda')),
                DropdownMenuItem(value: 'Yamaha', child: Text('Yamaha')),
                DropdownMenuItem(value: 'Suzuki', child: Text('Suzuki')),
              ],
              onChanged: (v) => setState(() => _brand = v ?? 'Honda'),
              decoration: const InputDecoration(labelText: 'Merek'),
            ),
          ] else ...[
            DropdownButtonFormField<String>(
              initialValue: _brand,
              items: const [
                DropdownMenuItem(value: 'Toyota', child: Text('Toyota')),
                DropdownMenuItem(value: 'Honda', child: Text('Honda')),
                DropdownMenuItem(value: 'Daihatsu', child: Text('Daihatsu')),
              ],
              onChanged: (v) => setState(() => _brand = v ?? 'Toyota'),
              decoration: const InputDecoration(labelText: 'Merek Mobil'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _washType,
              items: const [
                DropdownMenuItem(
                  value: 'Standard',
                  child: Text('Cuci Standard - 40.000'),
                ),
                DropdownMenuItem(
                  value: 'Bersih',
                  child: Text('Cuci Bersih - 50.000'),
                ),
              ],
              onChanged: (v) => setState(() => _washType = v ?? 'Standard'),
              decoration: const InputDecoration(labelText: 'Jenis Pencucian'),
            ),
          ],
          const SizedBox(height: 12),
          TextField(
            controller: _plateCtl,
            decoration: const InputDecoration(labelText: 'Plat Nomor'),
          ),
          const SizedBox(height: 20),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Rp $_price',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Buat Order'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
