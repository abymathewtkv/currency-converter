import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../config/routes.dart';
import '../bloc/auth_bloc.dart';
import '../../common/widgets/primary_button.dart';
import '../bloc/shake_cubit.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ShakeCubit(),
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF89CFF0), Color(0xFF6A5ACD)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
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
                    content: Text(state.error ?? "Login failed"),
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
                                "Welcome Back",
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepPurple,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                "Login to continue",
                                style: TextStyle(color: Colors.grey),
                              ),
                              const SizedBox(height: 30),

                              TextFormField(
                                onChanged: (val) => context
                                    .read<AuthBloc>()
                                    .add(UpdateLoginEmail(val)),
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
                                textInputAction: TextInputAction.next,
                              ),
                              const SizedBox(height: 16),

                              TextFormField(
                                onChanged: (val) => context
                                    .read<AuthBloc>()
                                    .add(UpdateLoginPassword(val)),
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
                                text: "Login",
                                onPressed: () {
                                  context.read<AuthBloc>().add(SubmitLogin());
                                },
                              ),
                              const SizedBox(height: 12),

                              TextButton(
                                onPressed: () => Navigator.pushNamed(
                                  context,
                                  Routes.register,
                                ),
                                child: const Text(
                                  "No account? Register",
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
