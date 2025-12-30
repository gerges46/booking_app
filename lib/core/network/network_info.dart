import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Simple network status helper with a global singleton.
///
/// - Caches the last known connectivity status.
/// - Exposes a broadcast stream to listen for changes.
/// - Lightweight enough to use anywhere in the app.
class NetworkInfo {
  NetworkInfo._internal() {
    _connectivity = Connectivity();
  }

  static final NetworkInfo _instance = NetworkInfo._internal();

  /// Global singleton instance.
  static NetworkInfo get instance => _instance;

  late final Connectivity _connectivity;
  final StreamController<bool> _statusController =
      StreamController<bool>.broadcast();

  bool _isInitialized = false;
  bool _isConnected = true;

  /// Must be called once at app startup (e.g. in `main()`).
  ///
  /// If the connectivity plugin is not available (e.g. in certain test
  /// environments), this method will fail silently and keep the app running
  /// with the default "online" assumption instead of crashing.
  Future<void> initialize() async {
    if (_isInitialized) return;
    _isInitialized = true;

    try {
      final result = await _connectivity.checkConnectivity();
      _updateStatus(result);

      _connectivity.onConnectivityChanged.listen(_updateStatus);
    } on MissingPluginException catch (e) {
      // In unit tests or unsupported platforms, the connectivity plugin
      // might not be registered. Log and continue with the default value.
      debugPrint('⚠️ Connectivity plugin missing: $e');
    }
  }

  void _updateStatus(List<ConnectivityResult> results) {
    // If the list is empty, we assume no connection? Or wait.
    // Usually it returns [ConnectivityResult.none] if no connection.
    // If it contains anything other than none, we are connected.
    final connected = !results.contains(ConnectivityResult.none);
    if (connected != _isConnected) {
      _isConnected = connected;
      _statusController.add(_isConnected);
      debugPrint(
        '🌐 Network status changed: ${_isConnected ? 'ONLINE' : 'OFFLINE'}',
      );
    }
  }

  /// Synchronous last-known status.
  bool get isConnectedSync => _isConnected;

  /// On-demand check (does not rely on cached value).
  Future<bool> get isConnected async {
    final results = await _connectivity.checkConnectivity();
    return !results.contains(ConnectivityResult.none);
  }

  /// Stream of connectivity changes.
  Stream<bool> get onStatusChange => _statusController.stream.distinct();

  void dispose() {
    _statusController.close();
  }
}
