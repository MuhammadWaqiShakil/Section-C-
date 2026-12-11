import 'dart:async';
import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ApiException implements Exception {
  const ApiException(this.message, [this.statusCode]);

  final String message;

  final int? statusCode;

  @override
  String toString() => message;
}

class ApiService extends GetxService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  static const Duration _timeout = Duration(seconds: 20);

  String? token;

  void Function()? onUnauthorized;

  Future<Map<String, dynamic>> get(
    String url, {
    Map<String, String>? query,
    bool auth = true,
  }) => _send('GET', url, query: query, auth: auth);

  Future<Map<String, dynamic>> post(
    String url, {
    Map<String, dynamic>? body,
    bool auth = true,
  }) => _send('POST', url, body: body, auth: auth);

  Future<Map<String, dynamic>> delete(String url) => _send('DELETE', url);

  Future<Map<String, dynamic>> _send(
    String method,
    String url, {
    Map<String, String>? query,
    Map<String, dynamic>? body,
    bool auth = true,
  }) async {
    final uri = Uri.parse(url).replace(queryParameters: query);
    final sentToken = auth ? token : null;

    final request = http.Request(method, uri);
    request.headers['Content-Type'] = 'application/json';
    if (sentToken != null) {
      request.headers['Authorization'] = 'Bearer $sentToken';
    }
    if (body != null) request.body = jsonEncode(body);

    final http.Response response;
    try {
      response = await http.Response.fromStream(
        await _client.send(request).timeout(_timeout),
      ).timeout(_timeout);
    } on TimeoutException {
      throw const ApiException('The server took too long to respond.');
    } catch (_) {
      throw const ApiException('Cannot connect. Check your internet.');
    }

    Map<String, dynamic>? json;
    try {
      json =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    } catch (_) {
      json = null;
    }

    final ok = response.statusCode >= 200 && response.statusCode < 300;
    if (ok && json != null && json['success'] == true) {
      return json['data'] as Map<String, dynamic>? ?? <String, dynamic>{};
    }

    if (response.statusCode == 401 && sentToken != null && sentToken == token) {
      onUnauthorized?.call();
    }
    throw ApiException(
      json?['message'] as String? ?? 'Something went wrong. Please try again.',
      response.statusCode,
    );
  }
}
