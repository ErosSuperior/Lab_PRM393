import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';

class SignupState {
  final bool isCheckingEmail;
  final String? errorMessage;
  final bool isSuccess;

  SignupState({
    this.isCheckingEmail = false,
    this.errorMessage,
    this.isSuccess = false,
  });

  SignupState copyWith({
    bool? isCheckingEmail,
    String? errorMessage,
    bool? isSuccess,
  }) {
    return SignupState(
      isCheckingEmail: isCheckingEmail ?? this.isCheckingEmail,
      errorMessage: errorMessage,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}

class SignupViewModel extends StateNotifier<SignupState> {
  SignupViewModel() : super(SignupState());

  Future<void> signup(UserModel user) async {
    state = state.copyWith(isCheckingEmail: true, errorMessage: null, isSuccess: false);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (user.email.toLowerCase().startsWith('taken')) {
      state = state.copyWith(
        isCheckingEmail: false,
        errorMessage: 'This email is already taken.',
      );
    } else {
      state = state.copyWith(
        isCheckingEmail: false,
        isSuccess: true,
      );
    }
  }

  void reset() {
    state = SignupState();
  }
}

final signupProvider = StateNotifierProvider<SignupViewModel, SignupState>((ref) {
  return SignupViewModel();
});
