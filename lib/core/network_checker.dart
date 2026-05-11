import 'dart:async';
import 'dart:io';

/// Basic network connectivity checker.
/// Avoids heavy dependencies like connectivity_plus if possible,
/// relying on standard Dart HTTP requests to verify actual internet access.
class NetworkChecker {
  static final NetworkChecker _instance = NetworkChecker._internal();
  static NetworkChecker get instance => _instance;

  NetworkChecker._internal();

  bool _isOnline = true;
  bool get isOnline => _isOnline;

  final _controller = StreamController<bool>.broadcast();
  Stream<bool> get onStatusChanged => _controller.stream;

  Timer? _timer;

  /// Starts periodic checks (useful for offline recovery)
  void startMonitoring({Duration interval = const Duration(seconds: 15)}) {
    _timer?.cancel();
    _check(); // Initial check
    _timer = Timer.periodic(interval, (_) => _check());
  }

  void stopMonitoring() {
    _timer?.cancel();
  }

  /// Performs an actual DNS lookup to verify internet access
  Future<bool> checkNow() async {
    return await _check();
  }

  Future<bool> _check() async {
    bool previousStatus = _isOnline;
    try {
      final result = await InternetAddress.lookup('google.com');
      _isOnline = result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      _isOnline = false;
    }

    if (previousStatus != _isOnline) {
      _controller.add(_isOnline);
    }
    return _isOnline;
  }
}
