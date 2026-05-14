import 'dart:io';

/// Returns true if the exception is a network/connectivity error
/// (SocketException, timeout, DNS failure, etc.)
bool isNetworkError(Object error) {
  final msg = error.toString().toLowerCase();
  return error is SocketException ||
      msg.contains('socketexception') ||
      msg.contains('failed host lookup') ||
      msg.contains('connection refused') ||
      msg.contains('connection timed out') ||
      msg.contains('network is unreachable') ||
      msg.contains('no address associated');
}
