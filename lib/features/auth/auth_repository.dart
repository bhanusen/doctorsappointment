import '../../core/network/network_service.dart';
import '../../core/storage/storage_service.dart';
import 'user_model.dart';

class AuthRepository {
  final NetworkService _networkService;
  final StorageService _storageService;

  AuthRepository(this._networkService, this._storageService);

  Future<UserModel?> login(String email, String password) async {
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      // Mock successful login
      final mockUser = UserModel(
        id: '1',
        email: email,
        name: 'John Doe',
        role: UserRole.patient,
      );

      await _storageService.saveToken('mock_jwt_token');
      await _storageService.userBox.put('current_user', mockUser.toJson());
      
      return mockUser;
    } catch (e) {
      rethrow;
    }
  }

  Future<UserModel?> signup({
    required String name,
    required String email,
    required String password,
    required UserRole role,
  }) async {
    try {
      await Future.delayed(const Duration(seconds: 2));
      
      final mockUser = UserModel(
        id: '2',
        email: email,
        name: name,
        role: role,
      );

      await _storageService.saveToken('mock_jwt_token');
      await _storageService.userBox.put('current_user', mockUser.toJson());
      
      return mockUser;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> logout() async {
    await _storageService.deleteToken();
    await _storageService.clearAll();
  }

  Future<UserModel?> getCurrentUser() async {
    final userData = _storageService.userBox.get('current_user');
    if (userData != null) {
      return UserModel.fromJson(Map<String, dynamic>.from(userData));
    }
    return null;
  }
}
