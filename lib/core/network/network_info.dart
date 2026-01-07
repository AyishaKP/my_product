/// Abstract class for network info checking
abstract class NetworkInfo {
  Future<bool> get isConnected;
}

/// Implementation of NetworkInfo
class NetworkInfoImpl implements NetworkInfo {
  @override
  Future<bool> get isConnected async {
    // For now, always return true since we're using a fake API
    // In production, this would check actual network connectivity
    return true;
  }
}
