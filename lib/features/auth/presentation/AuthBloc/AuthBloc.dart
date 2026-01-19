// ignore_for_file: unused_local_variable

import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:scholar_chat/features/auth/presentation/AuthBloc/AuyhEvent.dart';
import 'package:scholar_chat/legacy_code/cubitAuth/AuthStates.dart';

class AuthBloc extends Bloc<AuthEvent, Authstates> {
  AuthBloc() : super(AuthIntialState()) {
    // Handle Login Event
    on<AuthLoginEvent>((event, emit) async {
      emit(AuthLoadingState());
      try {
        UserCredential user = await FirebaseAuth.instance
            .signInWithEmailAndPassword(
                email: event.email, password: event.password);

        emit(AuthSuccessState());
      } on FirebaseAuthException catch (ex) {
        if (ex.code == 'user-not-found') {
          emit(AuthErrorState(message: 'No user found with this email'));
        } else if (ex.code == 'wrong-password') {
          emit(AuthErrorState(message: 'Wrong password'));
        } else if (ex.code == 'invalid-email') {
          emit(AuthErrorState(message: 'Invalid email address'));
        } else if (ex.code == 'user-disabled') {
          emit(AuthErrorState(message: 'This account has been disabled'));
        } else {
          emit(AuthErrorState(message: 'Login failed: ${ex.message}'));
        }
      } catch (e) {
        emit(AuthErrorState(message: 'An error occurred. Please try again'));
      }
    });

    on<AuthRegisterEvent>((event, emit) async {
      emit(AuthLoadingState());
      try {
        UserCredential user = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
                email: event.email, password: event.password);

        emit(AuthSuccessState());
        if (kDebugMode) {
          print(event.email);
        }
        if (kDebugMode) {
          print(event.password);
        }
      } on FirebaseAuthException catch (ex) {
        if (ex.code == 'email-already-in-use') {
          emit(AuthErrorState(message: 'This email is already registered'));
        } else if (ex.code == 'weak-password') {
          emit(AuthErrorState(message: 'Password is too weak'));
        } else if (ex.code == 'invalid-email') {
          emit(AuthErrorState(message: 'Invalid email address'));
        } else {
          emit(AuthErrorState(message: 'Registration failed: ${ex.message}'));
        }
      } catch (e) {
        emit(AuthErrorState(message: 'An error occurred. Please try again'));
      }
    });
  }
}
