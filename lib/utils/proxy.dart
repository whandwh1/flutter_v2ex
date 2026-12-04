import 'dart:io';
import 'package:system_proxy/system_proxy.dart';

class CustomProxy {
   init() async{
    Map<String, String>? proxy = await SystemProxy.getProxySettings();
    // 缺键时使用默认值，避免空断言异常
    String host = proxy?['host'] ?? '';
    String port = proxy?['port'] ?? '0';
    if (proxy != null && host.isNotEmpty) {
      HttpOverrides.global = ProxiedHttpOverrides(host, port);
    }
  }
}
class ProxiedHttpOverrides extends HttpOverrides {
  final String _port;
  final String _host;

  ProxiedHttpOverrides(this._host, this._port);

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
    // set proxy
      ..findProxy = (uri) {
        return "PROXY $_host:$_port;";
      };
  }
}