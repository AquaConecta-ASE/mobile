import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter/foundation.dart';

/// Service to handle Auth0 authentication using PKCE (Authorization Code Flow).
///
/// Requires configuration of the following values (replace with your Auth0 app):
/// - clientId
/// - domain
/// - redirectUri
/// - audience (optional, for API access)
class Auth0Service {
  final FlutterAppAuth _appAuth = const FlutterAppAuth();

  final String clientId;
  final String domain; // e.g. dev-xxxx.us.auth0.com
  final String redirectUri; // e.g. com.example.mobileiot://login-callback
  final String? audience;

  Auth0Service({
    required this.clientId,
    required this.domain,
    required this.redirectUri,
    this.audience,
  });

  String get _authorizeUrl => 'https://$domain/authorize';
  String get _tokenUrl => 'https://$domain/oauth/token';

  /// Performs interactive login and returns the access token (or null on failure).
  Future<String?> signIn() async {
    try {
      if (kDebugMode) {
        print('🔐 Auth0Service: Starting sign in...');
        print('   Client ID: $clientId');
        print('   Redirect URI: $redirectUri');
        print('   Domain: $domain');
        print('   Authorize URL: $_authorizeUrl');
        print('   Token URL: $_tokenUrl');
      }

      final result = await _appAuth.authorizeAndExchangeCode(
        AuthorizationTokenRequest(
          clientId,
          redirectUri,
          serviceConfiguration: AuthorizationServiceConfiguration(
            authorizationEndpoint: _authorizeUrl,
            tokenEndpoint: _tokenUrl,
          ),
          scopes: <String>['openid', 'profile', 'email', 'offline_access'],
          additionalParameters: audience != null ? <String, String>{'audience': audience!} : null,
        ),
      );

      if (result == null) {
        if (kDebugMode) {
          print('⚠️ Auth0Service: Result is null (user cancelled or error)');
        }
        return null;
      }

      if (kDebugMode) {
        print('✅ Auth0Service: Sign in successful!');
        if (result.accessToken != null) {
          print('   Access Token: ${result.accessToken!.substring(0, 20)}...');
        }
        if (result.idToken != null) {
          print('   ID Token received');
        }
        if (result.refreshToken != null) {
          print('   Refresh Token received');
        }
      }

      return result.accessToken;
    } on Exception catch (e) {
      if (kDebugMode) {
        print('❌ Auth0 signIn error: $e');
        print('   Error type: ${e.runtimeType}');

        // Try to extract more details if it's a PlatformException
        final errorString = e.toString();
        if (errorString.contains('PlatformException')) {
          print('   This is a PlatformException - check MainActivity and intent handling');
          if (errorString.contains('null_intent')) {
            print('   ⚠️ NULL INTENT ERROR: The redirect intent was not properly received');
            print('   Check that:');
            print('   1. launchMode is set correctly in AndroidManifest');
            print('   2. MainActivity handles onNewIntent()');
            print('   3. The redirect URI matches exactly in Auth0 Dashboard');
          }
        }
      }
      return null;
    }
  }

  /// Silent refresh using a refresh token (if available). Returns new access token.
  Future<String?> refresh(String refreshToken) async {
    try {
      final tokenResponse = await _appAuth.token(TokenRequest(
        clientId,
        redirectUri,
        refreshToken: refreshToken,
        serviceConfiguration: AuthorizationServiceConfiguration(
          authorizationEndpoint: _authorizeUrl,
          tokenEndpoint: _tokenUrl,
        ),
        scopes: <String>['openid', 'profile', 'email', 'offline_access'],
      ));

      return tokenResponse.accessToken;
    } catch (e) {
      if (kDebugMode) print('Auth0 refresh error: $e');
      return null;
    }
  }
}
