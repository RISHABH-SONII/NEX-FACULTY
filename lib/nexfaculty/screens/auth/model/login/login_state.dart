import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_state.freezed.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState({
    @Default('john@gmail.com') String email,
    @Default('123456789') String password,
    @Default(false) bool isLoading,
    @Default(true) bool obscurePassword,
    String? errorMessage,
  }) = _LoginState;
}
