import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../error/error_reporter.dart';

/// Reports every provider failure (thrown in `build`, or a failed
/// Future/Stream) to [ErrorReporter].
final class AppProviderObserver extends ProviderObserver {
  const AppProviderObserver();

  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) {
    ErrorReporter.report(
      error,
      stackTrace,
      reason: 'Provider failed: ${context.provider.name ?? context.provider}',
    );
  }
}
