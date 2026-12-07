import '../constants/api_constants.dart';

import 'dart:convert';

import 'package:http/http.dart' as http;
import '../core/api_exception.dart';


class ApiController {
  Uri buildUri(String endpoint) {
    // Yahan baseUrl aur endpoint combine karke Uri return hoga
    return Uri.parse('${ApiConstants.baseUrl}$endpoint');
  }

  Future<Map<String, dynamic>> post(
      String endpoint,
      Map<String, dynamic> body, {
        String? accessToken,
      }) async {
    final uri = buildUri(endpoint);

    Map<String, String> headers = {
      'Content-Type': 'application/json',
    };

    if (accessToken != null && accessToken.isNotEmpty) {
      headers['Authorization'] = 'Bearer $accessToken';
    }

    final response = await http
        .post(
          uri,
      headers: headers,
          body: jsonEncode(body),
        )
        .timeout(const Duration(seconds: 20));

    final decodedBody = jsonDecode(response.body) as Map<String, dynamic>;

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decodedBody;
    }

    String errorMessage = 'Request failed';
    String errorCode = 'UNKNOWN';

    if (decodedBody['error'] != null) {
      final errorData = decodedBody['error'];

      if (errorData['message'] != null) {
        errorMessage = errorData['message'].toString();
      }

      if (errorData['code'] != null) {
        errorCode = errorData['code'].toString();
      }
    }

    throw ApiException(
      response.statusCode,
      errorCode,
      errorMessage,
    );
  }

  Future<Map<String, dynamic>> get(
      String endpoint,
      String accessToken, {
        Map<String, String>? queryParameters,
      }) async {
    final uri = buildUri(endpoint).replace(
      queryParameters: queryParameters,
    );

    final response = await http.get(
      uri,
      headers: {
        'Authorization': 'Bearer $accessToken',
        'Accept': 'application/json',
      },
    ).timeout(const Duration(seconds: 20));

    final decodedBody =
    jsonDecode(response.body) as Map<String, dynamic>;

    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      return decodedBody;
    }

    String errorMessage = 'Request failed';
    String errorCode = 'UNKNOWN';

    if (decodedBody['error'] != null) {
      final errorData = decodedBody['error'];

      if (errorData['message'] != null) {
        errorMessage = errorData['message'].toString();
      }

      if (errorData['code'] != null) {
        errorCode = errorData['code'].toString();
      }
    }

    throw ApiException(
      response.statusCode,
      errorCode,
      errorMessage,
    );
  }


  Future<Map<String, dynamic>> delete(
      String endpoint,
      String accessToken,
      ) async {
    final uri = buildUri(endpoint);
    final response = await http.delete(
      uri,
      headers: {
        'Authorization': 'Bearer $accessToken',
        'Accept': 'application/json',
      },
    ).timeout(const Duration(seconds: 20));
    Map<String, dynamic> decodedBody = {};

    if (response.body.trim().isNotEmpty) {
      decodedBody =
      jsonDecode(response.body) as Map<String, dynamic>;
    }

    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      return decodedBody;
    }

    String errorMessage = 'Request failed';
    String errorCode = 'UNKNOWN';

    if (decodedBody['error'] is Map) {
      final errorData = decodedBody['error'];

      if (errorData['message'] != null) {
        errorMessage = errorData['message'].toString();
      }

      if (errorData['code'] != null) {
        errorCode = errorData['code'].toString();
      }
    }

    throw ApiException(
      response.statusCode,
      errorCode,
      errorMessage,
    );
  }

  Future<Map<String, dynamic>> patch(
      String endpoint,
      Map<String, dynamic> body,
      String accessToken,
      ) async {
    final uri = buildUri(endpoint);

    final response = await http.patch(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken',
      },
      body: jsonEncode(body),
    ).timeout(const Duration(seconds: 20));

    final decodedBody = jsonDecode(response.body) as Map<String, dynamic>;

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decodedBody;
    }

    String errorMessage = 'Request failed';
    String errorCode = 'UNKNOWN';

    if (decodedBody['error'] != null) {
      final errorData = decodedBody['error'];

      if (errorData['message'] != null) {
        errorMessage = errorData['message'].toString();
      }

      if (errorData['code'] != null) {
        errorCode = errorData['code'].toString();
      }
    }

    throw ApiException(
      response.statusCode,
      errorCode,
      errorMessage,
    );
  }





}
