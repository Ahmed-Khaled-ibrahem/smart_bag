import '../../l10n/app_localizations.dart';
import 'failure.dart';
import 'failure_mapper.dart';

extension FailureMessage on Failure {
  /// Localized, user-facing text for this failure.
  String localizedMessage(AppLocalizations l10n) => switch (this) {
    NetworkFailure() => l10n.errorNetwork,
    TimeoutFailure() => l10n.errorTimeout,
    PermissionFailure() => l10n.errorPermissionDenied,
    NotFoundFailure() => l10n.errorNotFound,
    ServerFailure() => l10n.errorServer,
    UnknownFailure() => l10n.errorUnknown,
  };
}

/// Localized message for any error object (e.g. from `AsyncValue.error`).
String errorMessageOf(Object error, AppLocalizations l10n) =>
    mapToFailure(error).localizedMessage(l10n);
