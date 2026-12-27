// Example: credentials come from HITECHCLOUD_TOKEN.
// Run: dart run example/example.dart
import 'package:hitechcloud_network/hitechcloud_network.dart';

Future<void> main() async {
  final client = Network();
  try {
    final result = await client.services.service();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
