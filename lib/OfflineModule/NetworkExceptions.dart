class NetworkExceptionsDraft implements Exception {
  final String? message;

  NetworkExceptionsDraft._(this.message);

  static NetworkExceptionsDraft noInternetConnection([String? message]) {
    return NetworkExceptionsDraft._(message ?? "No internet connection");
  }

  @override
  String toString() => message ?? "Network error";
}
