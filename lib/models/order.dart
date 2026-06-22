class Order {
  final String name;
  final String vehicleType; // 'Motor' or 'Mobil'
  final String? subtype; // Motor Besar / Motor Kecil
  final String brand;
  final String licensePlate;
  final String washType;
  final int price;
  final String queueNumber;
  final DateTime createdAt;
  bool completed;

  Order({
    required this.name,
    required this.vehicleType,
    this.subtype,
    required this.brand,
    required this.licensePlate,
    required this.washType,
    required this.price,
    required this.queueNumber,
    DateTime? createdAt,
    this.completed = false,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'name': name,
    'vehicleType': vehicleType,
    'subtype': subtype,
    'brand': brand,
    'licensePlate': licensePlate,
    'washType': washType,
    'price': price,
    'queueNumber': queueNumber,
    'createdAt': createdAt.toIso8601String(),
    'completed': completed,
  };

  factory Order.fromJson(Map<String, dynamic> j) => Order(
    name: j['name'] as String,
    vehicleType: j['vehicleType'] as String,
    subtype: j['subtype'] as String?,
    brand: j['brand'] as String,
    licensePlate: j['licensePlate'] as String,
    washType: j['washType'] as String,
    price: (j['price'] as num).toInt(),
    queueNumber: j['queueNumber'] as String,
    createdAt: DateTime.parse(j['createdAt'] as String),
    completed: j['completed'] as bool? ?? false,
  );
}
