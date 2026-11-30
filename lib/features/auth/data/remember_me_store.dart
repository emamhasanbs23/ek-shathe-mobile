import 'package:ek_shathe_mobile/core/storage/secure_storage_service.dart';
import 'package:ek_shathe_mobile/core/storage/storage_keys.dart';

/// Email + password saved when the user opts into Remember me on login.
class RememberedCredentials {
  const RememberedCredentials({
    required this.email,
    required this.password,
  });

  final String email;
  final String password;
}

class RememberMeStore {
  RememberMeStore(this._storage);

  final SecureStorageService _storage;

  Future<RememberedCredentials?> read() async {
    final enabled = await _storage.read(StorageKeys.rememberMe);
    if (enabled != 'true') return null;

    final email = await _storage.read(StorageKeys.rememberedEmail);
    final password = await _storage.read(StorageKeys.rememberedPassword);
    if (email == null ||
        email.isEmpty ||
        password == null ||
        password.isEmpty) {
      return null;
    }
    return RememberedCredentials(email: email, password: password);
  }

  Future<void> save({
    required String email,
    required String password,
  }) async {
    await _storage.write(StorageKeys.rememberMe, 'true');
    await _storage.write(StorageKeys.rememberedEmail, email);
    await _storage.write(StorageKeys.rememberedPassword, password);
  }

  Future<void> clear() async {
    await _storage.delete(StorageKeys.rememberMe);
    await _storage.delete(StorageKeys.rememberedEmail);
    await _storage.delete(StorageKeys.rememberedPassword);
  }
}
