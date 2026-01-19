import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scholar_chat/features/auth/presentation/AuthBloc/AuthBloc.dart';
import 'package:scholar_chat/features/auth/presentation/AuthBloc/AuyhEvent.dart';
import 'package:scholar_chat/core/constants.dart';
import 'package:scholar_chat/legacy_code/cubitAuth/AuthStates.dart';
import 'package:scholar_chat/core/helper/show_snack_bar.dart';
import 'package:scholar_chat/features/auth/presentation/pages/resgister_page.dart';
import 'package:scholar_chat/features/auth/presentation/widgets/custom_button.dart';
import 'package:scholar_chat/features/auth/presentation/widgets/custom_text_field.dart';

import '../../../chat/presentation/pages/chat_page.dart';

// ignore: must_be_immutable
class LoginPage extends StatelessWidget {
  static String id = 'login page';

  GlobalKey<FormState> formKey = GlobalKey();

  late String email, password;

  LoginPage({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(),
      child: BlocConsumer<AuthBloc, Authstates>(
        listener: (context, state) {
          if (state is AuthSuccessState) {
            showSnackBar(context, 'login successfully', Colors.green);

            Navigator.pushNamed(context, ChatPage.id, arguments: email);
          }
          if (state is AuthErrorState) {
            showSnackBar(context, state.message, Colors.red);
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: kPrimaryColor,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Form(
                key: formKey,
                child: ListView(
                  children: [
                    const SizedBox(
                      height: 75,
                    ),
                    Image.asset(
                      'assets/images/scholar.png',
                      height: 100,
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Scholar Chat',
                          style: TextStyle(
                            fontSize: 32,
                            color: Colors.white,
                            fontFamily: 'pacifico',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 75,
                    ),
                    const Row(
                      children: [
                        Text(
                          'LOGIN',
                          style: TextStyle(
                            fontSize: 24,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    CustomFormTextField(
                      onChanged: (data) {
                        email = data;
                      },
                      hintText: 'Email',
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomFormTextField(
                      obscureText: true,
                      onChanged: (data) {
                        password = data;
                      },
                      hintText: 'Password',
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    state is AuthLoadingState
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: Colors.amber,
                            ),
                          )
                        : CustomButon(
                            onTap: () async {
                              if (formKey.currentState!.validate()) {
                                context
                                    .read<AuthBloc>()
                                    .add(AuthLoginEvent(email, password));

                                // AuthCubit.get(context).loginUser(
                                //     email: email, password: password);
                              }
                            },
                            text: 'LOGIN',
                          ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'dont\'t have an account?',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, RegisterPage.id);
                          },
                          child: const Text(
                            '  Register',
                            style: TextStyle(
                              color: Color(0xffC7EDE6),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
