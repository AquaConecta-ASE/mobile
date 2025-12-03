import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:mobile_iot/core/config/env.dart';
import 'package:mobile_iot/analytics/domain/entities/report.dart';
import 'package:mobile_iot/shared/exceptions/session_expired_exception.dart';

/// Service for handling resident-related API requests.
class ResidentApiService {
  static final String _baseUrl = '${Env.apiUrl}${Env.residentsEndpoint}';

  /// Retrieves the resident profile information for the authenticated user via a GET request.
  /// Uses the /me/profile endpoint to get the profile of the currently authenticated user.
  ///
  /// Parameters:
  /// - [token]: The authentication token for the user (Auth0 access token)
  ///
  /// Returns a [Future] that completes with a [Map<String, dynamic>] containing the resident data if successful, or throws an exception on error.
  Future<Map<String, dynamic>?> getResident(String token) async {
    final url = '$_baseUrl/me/profile';

    try {
      print('🔍 ResidentApiService.getResident()');
      print('   URL: $url');
      print('   Token length: ${token.length}');
      print('   Token (first 50 chars): ${token.substring(0, token.length > 50 ? 50 : token.length)}...');

      // Decode JWT to see its contents
      try {
        final parts = token.split('.');
        if (parts.length == 3) {
          // Decode the payload (second part)
          var payload = parts[1];
          // Add padding if needed
          while (payload.length % 4 != 0) {
            payload += '=';
          }
          final decoded = utf8.decode(base64Url.decode(payload));
          print('   📋 Token payload: $decoded');
        }
      } catch (e) {
        print('   ⚠️ Could not decode token: $e');
      }

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      print('   Response status: ${response.statusCode}');
      print('   Response body: ${response.body}');

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        print('   ✅ Resident profile loaded successfully');
        return json;
      } else if (response.statusCode == 401) {
        print('   ❌ 401 Unauthorized - Token might be invalid or expired');
        throw Exception('Sesión expirada. Por favor, inicie sesión nuevamente.');
      } else if (response.statusCode == 403) {
        print('   ❌ 403 Forbidden - Token not accepted by backend');
        print('   This usually means the backend doesn\'t recognize the Auth0 token');
        print('   Backend might need to validate the JWT or you need to configure Auth0 audience');
        throw Exception('Acceso denegado. Token no válido para este backend.');
      } else if (response.statusCode == 404) {
        print('   ❌ 404 Not Found - Resident profile not found');
        throw Exception('Resident no encontrado');
      } else {
        print('   ❌ Error ${response.statusCode}: ${response.reasonPhrase}');
        throw Exception('Error al cargar el resident: ${response.statusCode}');
      }
    } catch (e) {
      print('   ❌ Exception in getResident: $e');
      if (e is Exception) {
        rethrow;
      }
      throw Exception('Error de conexión: $e');
    }
  }

  /// Retrieves all reports associated with a specific resident from the API.
  /// 
  /// This method makes an HTTP GET request to the backend API to fetch
  /// all reports that were created by the specified resident using the new
  /// endpoint structure: /api/mobile/residents/{residentId}/issue-reports
  ///
  /// Parameters:
  /// - [token]: The authentication token for API access
  /// - [residentId]: The unique identifier of the resident
  /// 
  /// Returns a Future that completes with a list of Report entities.
  ///
  /// Throws:
  /// - [SessionExpiredException] when the authentication token is invalid (401/403)
  /// - [Exception] for other network or data access errors
  Future<List<Report>> getReportByResidentId(String token, int residentId) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/$residentId/issue-reports'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );
    
    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => Report.fromJson(json)).toList();
    } else {
      if (response.statusCode == 401 || response.statusCode == 403) {
        throw SessionExpiredException();
      }
      throw Exception('Failed to load reports: ${response.statusCode} - ${response.reasonPhrase}');
    }
  }

  /// Retrieves all subscriptions associated with a specific resident from the API.
  /// 
  /// This method makes an HTTP GET request to the backend API to fetch
  /// all subscriptions that belong to the specified resident using the
  /// endpoint structure: /api/mobile/residents/{residentId}/subscriptions
  ///
  /// Parameters:
  /// - [token]: The authentication token for API access
  /// - [residentId]: The unique identifier of the resident
  /// 
  /// Returns a Future that completes with a list of subscription data containing waterTankSize.
  ///
  /// Throws:
  /// - [SessionExpiredException] when the authentication token is invalid (401/403)
  /// - [Exception] for other network or data access errors
  Future<List<Map<String, dynamic>>> getSubscriptionsByResidentId(String token, int residentId) async {
    final url = '$_baseUrl/$residentId/subscriptions';

    print('🔍 ResidentApiService.getSubscriptionsByResidentId()');
    print('   URL: $url');
    print('   Resident ID: $residentId');

    final response = await http.get(
      Uri.parse(url),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );
    
    print('   Response status: ${response.statusCode}');

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      print('   ✅ Subscriptions loaded: ${jsonList.length}');

      // Log the structure of each subscription
      for (var i = 0; i < jsonList.length && i < 3; i++) {
        print('   Subscription $i keys: ${(jsonList[i] as Map<String, dynamic>).keys.toList()}');
        print('   Subscription $i data: ${jsonList[i]}');
      }

      return jsonList.map((json) => json as Map<String, dynamic>).toList();
    } else {
      print('   ❌ Error ${response.statusCode}: ${response.reasonPhrase}');
      if (response.statusCode == 401 || response.statusCode == 403) {
        throw SessionExpiredException();
      }
      throw Exception('Failed to load subscriptions: ${response.statusCode} - ${response.reasonPhrase}');
    }
  }


}