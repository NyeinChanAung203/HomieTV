enum ApiFailureKind { offline, http, rejected, malformed }

final class ApiFailure implements Exception {
  const ApiFailure(this.kind, {this.statusCode});

  final ApiFailureKind kind;
  final int? statusCode;

  @override
  String toString() => 'ApiFailure(${kind.name}, statusCode: $statusCode)';
}
