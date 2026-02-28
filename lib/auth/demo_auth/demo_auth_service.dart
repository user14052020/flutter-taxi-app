import '/app_state.dart';
import '/config/demo_auth_env.dart';

class DemoAuthResult {
  const DemoAuthResult._({
    required this.isSuccess,
    this.errorMessage,
  });

  const DemoAuthResult.success() : this._(isSuccess: true);

  const DemoAuthResult.failure(String message)
      : this._(
          isSuccess: false,
          errorMessage: message,
        );

  final bool isSuccess;
  final String? errorMessage;
}

class DemoAuthService {
  static const List<AppRole> _demoRoles = [
    AppRole.admin,
    AppRole.driver,
    AppRole.client,
  ];

  static AppRole? detectRoleByCredentials({
    required String email,
    required String password,
  }) {
    if (!DemoAuthEnv.isEnabled) {
      return null;
    }

    for (final role in _demoRoles) {
      if (matchesRoleCredentials(
        role: role,
        email: email,
        password: password,
      )) {
        return role;
      }
    }

    return null;
  }

  static DemoAuthResult validateRoleCredentials({
    required AppRole role,
    required String email,
    required String password,
  }) {
    if (!DemoAuthEnv.isEnabled) {
      return const DemoAuthResult.failure(
        'Demo-вход отключен. Установите DEMO_AUTH_ENABLED=true.',
      );
    }

    if (!isRoleConfigured(role)) {
      return DemoAuthResult.failure(
        _missingConfigMessage(role),
      );
    }

    final expectedEmail = _emailForRole(role);
    final expectedPassword = _passwordForRole(role);
    final isValid = _normalizeEmail(email) == _normalizeEmail(expectedEmail) &&
        password == expectedPassword;

    if (!isValid) {
      return const DemoAuthResult.failure(
        'Неверный логин или пароль для выбранной роли.',
      );
    }

    return const DemoAuthResult.success();
  }

  static bool matchesRoleCredentials({
    required AppRole role,
    required String email,
    required String password,
  }) {
    if (!DemoAuthEnv.isEnabled || !isRoleConfigured(role)) {
      return false;
    }
    return _normalizeEmail(email) == _normalizeEmail(_emailForRole(role)) &&
        password == _passwordForRole(role);
  }

  static bool isRoleConfigured(AppRole role) {
    final email = _emailForRole(role);
    final password = _passwordForRole(role);
    return email.trim().isNotEmpty && password.isNotEmpty;
  }

  static String _missingConfigMessage(AppRole role) {
    final vars = switch (role) {
      AppRole.admin => 'DEMO_ADMIN_EMAIL и DEMO_ADMIN_PASSWORD',
      AppRole.driver => 'DEMO_DRIVER_EMAIL и DEMO_DRIVER_PASSWORD',
      AppRole.client => 'DEMO_CLIENT_EMAIL и DEMO_CLIENT_PASSWORD',
      AppRole.none => 'DEMO_*',
    };
    return 'Не заданы переменные $vars (через --dart-define).';
  }

  static String _emailForRole(AppRole role) {
    return switch (role) {
      AppRole.admin => DemoAuthEnv.adminEmail,
      AppRole.driver => DemoAuthEnv.driverEmail,
      AppRole.client => DemoAuthEnv.clientEmail,
      AppRole.none => '',
    };
  }

  static String _passwordForRole(AppRole role) {
    return switch (role) {
      AppRole.admin => DemoAuthEnv.adminPassword,
      AppRole.driver => DemoAuthEnv.driverPassword,
      AppRole.client => DemoAuthEnv.clientPassword,
      AppRole.none => '',
    };
  }

  static String _normalizeEmail(String value) => value.trim().toLowerCase();
}
