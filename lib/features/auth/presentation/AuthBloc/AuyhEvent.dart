// Auth Events
abstract class AuthEvent {}

class AuthLoginEvent extends AuthEvent {
  String email;
  String password;

  AuthLoginEvent(this.email, this.password);
}

class AuthLogoutEvent extends AuthEvent {}

class AuthSignUpEvent extends AuthEvent {
  String email;
  String password;

  AuthSignUpEvent(this.email, this.password);
}

class AuthRegisterEvent extends AuthEvent {
  String email;
  String password;
  AuthRegisterEvent(this.email, this.password);
}
