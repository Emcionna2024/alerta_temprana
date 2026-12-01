import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

class PasswordRecoveryService {
  final String baseUrl;
  final http.Client _client;
  final bool _ownsClient;
  final Duration timeout;

  PasswordRecoveryService({
    required String baseUrl,
    http.Client? client,
    this.timeout = const Duration(seconds: 15),
  })  : baseUrl = baseUrl.trim().replaceAll(RegExp(r'/+$'), ''),
        _client = client ?? http.Client(),
        _ownsClient = client == null;

  void dispose() {
    if (_ownsClient) {
      _client.close();
    }
  }

  Map<String, dynamic>? _tryDecodeMap(String body) {
    try {
      final decoded = jsonDecode(body);
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  Future<dynamic> _postJson(
    String path,
    Map<String, dynamic> payload,
  ) async {
    final uri = Uri.parse('$baseUrl$path');

    try {
      final response = await _client
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(payload),
          )
          .timeout(timeout);

      final data = _tryDecodeMap(response.body);
      final message = data?['message'] as String?;

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return {
          'ok': true,
          'message': message,
          'data': data,
        };
      }

      throw Exception(
        message ?? 'Ocurrió un error (${response.statusCode}) al procesar la solicitud.',
      );
    } on TimeoutException {
      throw Exception('La conexión tardó demasiado. Intentá nuevamente.');
    } on http.ClientException {
      throw Exception('No se pudo conectar con el servidor. Verificá tu conexión.');
    }
  }

  Future<String> requestPasswordReset(String email) async {
    final normalizedEmail = email.trim().toLowerCase();
    final result = await _postJson('/auth/forgot-password', {
      'email': normalizedEmail,
    });

    return (result['message'] as String?) ??
        'Si el correo pertenece a una cuenta de EduQuest, recibirás instrucciones para recuperar tu contraseña.';
  }

  Future<String> resetPassword({
    required String token,
    required String password,
  }) async {
    final result = await _postJson('/auth/reset-password', {
      'token': token.trim(),
      'password': password,
    });

    return (result['message'] as String?) ??
        'Contraseña actualizada. Ya podés iniciar sesión.';
  }
}