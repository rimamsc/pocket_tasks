import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/common/widgets/widgets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/di/app_injection.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/utils/input_validators.dart';
import '../../domain/entities/entities.dart';
import '../cubits/cubits.dart';

/// Login screen with email and password
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LoginCubit>(create: (_) => di<LoginCubit>(), child: const _LoginScreenContent());
  }
}

class _LoginScreenContent extends StatefulWidget {
  const _LoginScreenContent();

  @override
  State<_LoginScreenContent> createState() => _LoginScreenContentState();
}

class _LoginScreenContentState extends State<_LoginScreenContent> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  Timer? _loadingTimer;
  bool _showButtonLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _loadingTimer?.cancel();
    super.dispose();
  }

  void _onInputChanged(LoginCubit cubit) {
    cubit.inputChanged(customerId: _emailController.text, password: _passwordController.text);
  }

  Future<void> _login(LoginCubit cubit) async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    await cubit.login(
      deviceId: 'device-${DateTime.now().millisecondsSinceEpoch}',
      deviceName: 'Mobile Device',
      deviceType: 'mobile',
      osVersion: '1.0',
      appVersion: '1.0.0',
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (BuildContext context, LoginState state) {
        // Handle login result (success / failure)
        if (state.hasResult) {
          state.result?.fold(
            (Failure failure) {
              AppToast.error(context, failure.message);
            },
            (LoginEntity loginEntity) {
              AppToast.success(context, AppStrings.loginSuccess);
            },
          );
        }

        // Show a loading indicator inside the button if loading lasts > 2s
        if (state.isLoading) {
          // start a 2-second timer; when it fires, show spinner if still loading
          _loadingTimer?.cancel();
          _loadingTimer = Timer(const Duration(seconds: 2), () {
            if (mounted && context.read<LoginCubit>().state.isLoading) {
              setState(() {
                _showButtonLoading = true;
              });
            }
          });
        } else {
          // loading finished — cancel timer and hide spinner
          _loadingTimer?.cancel();
          _loadingTimer = null;
          if (_showButtonLoading) {
            setState(() {
              _showButtonLoading = false;
            });
          }
        }
      },
      builder: (BuildContext context, LoginState state) {
        final LoginCubit cubit = context.read<LoginCubit>();

        return Scaffold(
          appBar: AppBar(title: const Text(AppStrings.appName)),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const SizedBox(height: 32),
                  Text(
                    AppStrings.appName,
                    style: Theme.of(context).textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppStrings.loginSubtitle,
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 48),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: AppStrings.emailLabel,
                      hintText: AppStrings.emailHint,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onChanged: (_) => _onInputChanged(cubit),
                    validator: InputValidators.validateEmailAddress,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: AppStrings.passwordLabel,
                      hintText: '••••••••',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onChanged: (_) => _onInputChanged(cubit),
                    validator: InputValidators.validatePassword,
                  ),
                  const SizedBox(height: 32),
                AppButton(
                  onPressed: state.isLoading ? null : () => _login(cubit),
                  loading: _showButtonLoading,
                  child: const Text(
                    AppStrings.login,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),

                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
