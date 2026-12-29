/// Error thrown by a calculation engine when input is invalid.
///
/// Engines never silently substitute a default for bad input: the caller
/// (UI) is expected to show [message] to the operator.
class EngineException implements Exception {
  const EngineException(this.code, this.message);

  /// Stable machine-readable code, e.g. `dip_out_of_range`.
  final String code;

  /// Human-readable explanation safe to show in the UI.
  final String message;

  @override
  String toString() => 'EngineException($code): $message';
}
