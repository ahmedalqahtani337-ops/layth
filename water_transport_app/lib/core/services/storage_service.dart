import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:water_transport_app/features/auth/domain/entities/user.dart';

class StorageService {
  final _secureStorage = const FlutterSecureStorage();

  Future<void> saveUserData(User user) async {
    await _secureStorage.write(key: 'user_id', value: user.id);
    await _secureStorage.write(key: 'user_name', value: user.name);
    await _secureStorage.write(key: 'user_email', value: user.email);
    await _secureStorage.write(key: 'user_role', value: user.role);
  }

  Future<User?> getUserData() async {
    final id = await _secureStorage.read(key: 'user_id');
    if (id == null) return null;

    final name = await _secureStorage.read(key: 'user_name') ?? '';
    final email = await _secureStorage.read(key: 'user_email') ?? '';
    final role = await _secureStorage.read(key: 'user_role') ?? '';

    return User(
      id: id,
      name: name,
      email: email,
      role: role,
    );
  }

  Future<void> clearUserData() async {
    await _secureStorage.delete(key: 'user_id');
    await _secureStorage.delete(key: 'user_name');
    await _secureStorage.delete(key: 'user_email');
    await _secureStorage.delete(key: 'user_role');
  }

  Future<bool> get isLoggedIn async {
    final id = await _secureStorage.read(key: 'user_id');
    return id != null;
  }

  Future<String?> get userRole async {
    return await _secureStorage.read(key: 'user_role');
  }
}
