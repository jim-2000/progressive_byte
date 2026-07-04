abstract class AuthEvent {}

// Dispatched on app start to restore cached user from local storage
class AuthStarted extends AuthEvent {}

class AuthRefresh extends AuthEvent {}

class SigninSubmitted extends AuthEvent {
  final String email;
  final String password;

  SigninSubmitted({required this.email, required this.password});
}

class SignupSubmitted extends AuthEvent {
  final String name;
  final String email;
  final String password;

  SignupSubmitted({required this.name, required this.email, required this.password});
}

class SignoutRequested extends AuthEvent {}
