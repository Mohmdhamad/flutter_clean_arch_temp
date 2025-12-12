import 'package:data_connection_checker_tv/data_connection_checker.dart';

abstract class NetworksInfo {
  Future<bool>? get isConnected;
}

class NetworksInfoImpl implements NetworksInfo {
  final DataConnectionChecker connectionChecker;
  NetworksInfoImpl(this.connectionChecker);

  @override
  Future<bool> get isConnected => connectionChecker.hasConnection;
}
