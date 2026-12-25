import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart';

class ServerpodService {
  static const String _serverUrl =
      'https://skillbridge-mits-2026.api.serverpod.space/';

  static const FlutterSecureStorage _secureStorage =
      FlutterSecureStorage();

  static final Client client = Client(_serverUrl);

  static final ClientAuthSessionManager sessionManager =
      ClientAuthSessionManager(
    storage: KeyValueClientAuthSuccessStorage(
      keyValueStorage: _SecureKeyValueStorage(_secureStorage),
    ),
  );

  static bool _attached = false;

  static Future<bool> initialize() async {
    if (!_attached) {
      client.authSessionManager = sessionManager;
      _attached = true;
    }

    return sessionManager.initialize(
      timeout: const Duration(seconds: 5),
    );
  }

  static bool get isLoggedIn => sessionManager.isAuthenticated;

  static Future<void> login({
  required String email,
  required String password,
}) async {
  final authSuccess = await client.emailIdp.login(
    email: email,
    password: password,
  );

  await sessionManager.updateSignedInUser(authSuccess);
}

static Future<dynamic> startRegistration({
  required String email,
}) {
  return client.emailIdp.startRegistration(email: email);
}

static Future<String> verifyRegistrationCode({
  required dynamic accountRequestId,
  required String verificationCode,
}) {
  return client.emailIdp.verifyRegistrationCode(
    accountRequestId: accountRequestId,
    verificationCode: verificationCode,
  );
}

static Future<void> finishRegistration({
  required String registrationToken,
  required String password,
}) async {
  final authSuccess = await client.emailIdp.finishRegistration(
    registrationToken: registrationToken,
    password: password,
  );

  await sessionManager.updateSignedInUser(authSuccess);
}

  static Future<void> logout() async {
    await sessionManager.signOutDevice();
  }
}

class _SecureKeyValueStorage implements KeyValueStorage {
  final FlutterSecureStorage storage;

  _SecureKeyValueStorage(this.storage);

  @override
  Future<String?> get(String key) {
    return storage.read(key: key);
  }

  @override
  Future<void> set(String key, String? value) async {
    if (value == null) {
      await storage.delete(key: key);
    } else {
      await storage.write(key: key, value: value);
    }
  }
}
