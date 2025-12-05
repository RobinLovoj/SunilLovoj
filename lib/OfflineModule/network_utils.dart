import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;

Future<bool> checkInternetConnection() async {
  var connectivityResult = await Connectivity().checkConnectivity();
  return connectivityResult != ConnectivityResult.none;
}

Future<bool> checkInternetSpeed() async {
  try {
    final stopwatch = Stopwatch()..start();
    final response = await http.get(Uri.parse('https://www.google.com'));
    stopwatch.stop();

    return response.statusCode == 200 && stopwatch.elapsedMilliseconds < 1000;
  } catch (e) {
    return false;
  }
}
