import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

import '../models/user.dart';


class ApiException implements Exception {
  final String message;
  const ApiException(this.message);

  @override
  String toString() => message;
}


class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const String _usersEndpoint =
      'https://jsonplaceholder.typicode.com/users';

  Future<List<User>> fetchUsers() async {
    try {
      final response = await _client
          .get(Uri.parse(_usersEndpoint))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List<dynamic> body = jsonDecode(response.body) as List<dynamic>;
        return body
            .map((item) => User.fromJson(item as Map<String, dynamic>))
            .toList();
      }

      throw ApiException(
        'Server returned an error (status code ${response.statusCode}).',
      );
    } on SocketException {
      throw const ApiException(
        'No internet connection. Please check your network and try again.',
      );
    } on FormatException {
      throw const ApiException('Received an unexpected response from the server.');
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Something went wrong: $e');
    }
  }
}