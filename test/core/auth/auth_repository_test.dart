import 'package:flutter_test/flutter_test.dart';

import 'package:waspro_m/core/auth/infrastructure/auth_repository.dart';
import 'package:waspro_m/core/network/api_client.dart';
import 'package:waspro_m/core/network/network_info.dart';
import 'package:waspro_m/core/storage/secure_storage_service.dart';

class _FakeSecureStorageService extends SecureStorageService {
  @override
  Future<bool> hasValidToken() async => false;
}

class _FakeNetworkInfo extends NetworkInfo {
  @override
  Future<bool> get isConnected async => true;
}

void main() {
  late AuthRepository repository;

  setUp(() {
    final secureStorage = _FakeSecureStorageService();
    repository = AuthRepository(
      networkInfo: _FakeNetworkInfo(),
      apiClient: ApiClient(secureStorage: secureStorage),
      secureStorage: secureStorage,
    );
  });

  group('AuthRepository validation', () {
    test('accepts valid email addresses', () {
      expect(repository.isValidEmail('user@example.com'), isTrue);
    });

    test('rejects invalid email addresses', () {
      expect(repository.isValidEmail('invalid-email'), isFalse);
    });

    test('accepts strong passwords', () {
      expect(repository.isValidPassword('Password123'), isTrue);
    });

    test('rejects passwords without numbers', () {
      expect(repository.isValidPassword('Password'), isFalse);
    });

    test('validateLoginInput returns error for empty email', () {
      expect(
        repository.validateLoginInput(email: '', password: 'secret123'),
        'Email is required',
      );
    });

    test('validateLoginInput returns null for valid input', () {
      expect(
        repository.validateLoginInput(
          email: 'user@example.com',
          password: 'secret123',
        ),
        isNull,
      );
    });
  });
}
