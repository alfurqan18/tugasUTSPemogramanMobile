// Simple stub for backend integration. Implement real endpoints as needed.
class ApiClient {
  ApiClient._private();
  static final ApiClient instance = ApiClient._private();

  Future<void> sendOrder(Map<String, dynamic> order) async {
    // TODO: send `order` to backend. Currently a no-op / placeholder.
    await Future.delayed(const Duration(milliseconds: 200));
  }
}
