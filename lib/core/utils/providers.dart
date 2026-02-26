import '../network/network_service.dart';
import '../storage/storage_service.dart';
import 'notification_service.dart';

final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService();
});

final networkServiceProvider = Provider<NetworkService>((ref) {
  return NetworkService();
});

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});
