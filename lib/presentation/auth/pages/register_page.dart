import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../config/routes.dart';
import '../bloc/auth_bloc.dart';
import '../../common/widgets/primary_button.dart';
import '../bloc/shake_cubit.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ShakeCubit(),
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6A5ACD), Color(0xFF89CFF0)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
          ),
          child: BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is Authenticated) {
                Navigator.pushReplacementNamed(context, Routes.home);
              } else if (state is Unauthenticated && state.error != null) {
                context.read<ShakeCubit>().shake();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.error ?? "Registration failed"),
                    backgroundColor: Colors.redAccent,
                  ),
                );
              }
            },
            child: Center(
              child: SingleChildScrollView(
                child: BlocBuilder<ShakeCubit, double>(
                  builder: (context, offset) {
                    return Transform.translate(
                      offset: Offset(offset, 0),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        elevation: 12,
                        margin: const EdgeInsets.symmetric(horizontal: 24),
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                "Create Account",
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepPurple,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                "Sign up to get started",
                                style: TextStyle(color: Colors.grey),
                              ),
                              const SizedBox(height: 30),

                              TextFormField(
                                onChanged: (val) => context
                                    .read<AuthBloc>()
                                    .add(UpdateRegisterEmail(val)),
                                decoration: InputDecoration(
                                  prefixIcon: const Icon(
                                    Icons.email,
                                    color: Colors.deepPurple,
                                  ),
                                  labelText: "Email",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey.shade100,
                                ),
                                keyboardType: TextInputType.emailAddress,
                              ),
                              const SizedBox(height: 16),

                              TextFormField(
                                onChanged: (val) => context
                                    .read<AuthBloc>()
                                    .add(UpdateRegisterPassword(val)),
                                decoration: InputDecoration(
                                  prefixIcon: const Icon(
                                    Icons.lock,
                                    color: Colors.deepPurple,
                                  ),
                                  labelText: "Password",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey.shade100,
                                ),
                                obscureText: true,
                              ),
                              const SizedBox(height: 24),

                              PrimaryButton(
                                text: "Sign Up",
                                onPressed: () {
                                  context.read<AuthBloc>().add(
                                    SubmitRegister(),
                                  );
                                },
                              ),
                              const SizedBox(height: 12),

                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text(
                                  "Already have an account? Login",
                                  style: TextStyle(color: Colors.deepPurple),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
