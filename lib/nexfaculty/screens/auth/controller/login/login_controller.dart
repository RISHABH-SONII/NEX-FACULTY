import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../model/login/login_state.dart';
import '../../services/login/login_service.dart';

part 'login_controller.g.dart';

@riverpod
class LoginController extends _$LoginController {
  late final LoginService _loginService;

  @override
  LoginState build() {
    // In a real app, this would be injected via a provider
    _loginService = MockLoginService();
    return const LoginState(obscurePassword: true);
  }

  void onEmailChanged(String value) {
    state = state.copyWith(email: value, errorMessage: null);
  }

  void onPasswordChanged(String value) {
    state = state.copyWith(password: value, errorMessage: null);
  }

  void togglePasswordVisibility() {
    state = state.copyWith(obscurePassword: !state.obscurePassword);
  }

  Future<bool> login() async {
    if (state.email.isEmpty || state.password.isEmpty) {
      state = state.copyWith(errorMessage: 'Please enter both email and password');
      return false;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);
    
    try {
      final success = await _loginService.login(state.email, state.password);
      if (success) {
        state = state.copyWith(isLoading: false);
        return true;
      } else {
        state = state.copyWith(
          isLoading: false, 
          errorMessage: 'Invalid credentials or password too short'
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: 'An error occurred during login');
      return false;
    }
  }
}
