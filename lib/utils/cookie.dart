import 'dart:io';
import 'package:flutter_v2ex/http/init.dart';

class SetCookie {
  static onSet(List cookiesList, String url) async {
    // 接收 flutter_inappwebview Cookie List
    // domain url
    List<Cookie> jarCookies = [];
    for (var i in cookiesList) {
      jarCookies.add(Cookie(i.name, i.value));
    }
    if (jarCookies.isEmpty) return true;
    final uri = Uri.tryParse(url) ?? Uri.parse('https://www.v2ex.com/');
    await Request.cookieManager.cookieJar.saveFromResponse(uri, jarCookies);

    final Map<String, String> merged = {};
    final existing = Request.dio.options.headers['cookie'];
    if (existing is String && existing.isNotEmpty) {
      for (final part in existing.split(';')) {
        final idx = part.indexOf('=');
        if (idx <= 0) continue;
        merged[part.substring(0, idx).trim()] = part.substring(idx + 1).trim();
      }
    }
    for (final cookie in jarCookies) {
      merged[cookie.name] = cookie.value;
    }
    Request.dio.options.headers['cookie'] =
        merged.entries.map((e) => '${e.key}=${e.value}').join('; ');

    return true;
  }
}
