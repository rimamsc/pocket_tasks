import 'package:flutter/material.dart';

import '../../../../core/common/widgets/widgets.dart';

/// Simple scaffold wrapper for auth screens
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    required this.body,
    this.isLoading = false,
    super.key,
  });

  final Widget body;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return AppLoadingOverlay(
      isLoading: isLoading,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(child: body),
      ),
    );
  }
}

/// Simple primary button for auth screens
class AuthPrimaryButton extends StatelessWidget {
  const AuthPrimaryButton({
    required this.onPressed,
    required this.child,
    this.loading = false,
    this.enabled = true,
    super.key,
  });

  final VoidCallback onPressed;
  final Widget child;
  final bool loading;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: enabled && !loading ? onPressed : null,
      child: loading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : child,
    );
  }
}
