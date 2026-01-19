// Auth States
abstract class Authstates {}

class AuthIntialState extends Authstates {}

class AuthLoadingState extends Authstates {}

class AuthSuccessState extends Authstates {
  String message;

  AuthSuccessState(this.message);
}

class AuthErrorState extends Authstates {
  String error;

  AuthErrorState(this.error);
}
