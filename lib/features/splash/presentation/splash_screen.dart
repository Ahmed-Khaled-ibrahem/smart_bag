import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/startup/app_startup.dart';
import '../../../core/widgets/error_view.dart';

/// Shown while [appStartupProvider] runs, then replaced by home.
class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(appStartupProvider, (_, next) {
      if (next case AsyncData()) context.goNamed(AppRoutes.home);
    });

    final startup = ref.watch(appStartupProvider);

    return Scaffold(
      body: SafeArea(
        child: startup.hasError
            ? ErrorView(
                error: startup.error!,
                onRetry: () => ref.invalidate(appStartupProvider),
              )
            : const _SplashContent(),
      ),
    );
  }
}

class _SplashContent extends StatelessWidget {
  const _SplashContent();

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // TODO: replace with the real logo asset.
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(32),
            ),
            child: Icon(
              Icons.backpack_outlined,
              size: 64,
              color: colors.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 24),
          Text(context.l10n.appTitle, style: context.textTheme.headlineMedium),
          const SizedBox(height: 32),
          const SizedBox.square(
            dimension: 28,
            child: CircularProgressIndicator(strokeWidth: 3),
          ),
          const SizedBox(height: 12),
          Text(
            context.l10n.splashLoading,
            style: context.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
