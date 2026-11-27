/// Typed application errors. [message] is technical and for logs only;
/// the UI maps the error type to a localized, friendly message.
sealed class AppError implements Exception {
  const AppError(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => '$runtimeType: $message';
}

final class StorageError extends AppError {
  const StorageError(super.message, {super.cause});
}

final class ConfigurationError extends AppError {
  const ConfigurationError(super.message, {super.cause});
}

final class WidgetError extends AppError {
  const WidgetError(super.message, {super.cause});
}

final class NetworkError extends AppError {
  const NetworkError(super.message, {super.cause});
}

final class PermissionError extends AppError {
  const PermissionError(super.message, {super.cause});
}

final class PurchaseError extends AppError {
  const PurchaseError(super.message, {super.cause});
}
