import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

enum AppViewState { loading, empty, error, noInternet }

class AppStateView extends StatelessWidget {
  const AppStateView({
    super.key,
    required this.state,
    this.message,
    this.onRetry,
  });

  final AppViewState state;
  final String? message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    if (state == AppViewState.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    final config = switch (state) {
      AppViewState.empty => (
          icon: Icons.inbox_outlined,
          messageKey: 'states.empty',
        ),
      AppViewState.noInternet => (
          icon: Icons.wifi_off_rounded,
          messageKey: 'states.noInternet',
        ),
      AppViewState.error => (
          icon: Icons.error_outline_rounded,
          messageKey: 'states.error',
        ),
      AppViewState.loading => throw StateError('Loading is handled above.'),
    };

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(config.icon, size: 48, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 12),
            Text(
              message ?? config.messageKey.tr(),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: Text('states.retry'.tr()),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
