import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_login/provider/control.dart';

void main() {
  test('login provider starts idle with empty form controllers', () {
    final provider = Loginprovider();

    expect(provider.isLoading, isFalse);
    expect(provider.emailTextController.text, isEmpty);
    expect(provider.passwordTextController.text, isEmpty);
    expect(provider.usernameTextController.text, isEmpty);

    provider.dispose();
  });
}
