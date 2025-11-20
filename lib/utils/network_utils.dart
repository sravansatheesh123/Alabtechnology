
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkUtils {
  static Future<bool> hasConnection() async {
    final conn = await Connectivity().checkConnectivity();
    return conn != ConnectivityResult.none;
  }
}
