import 'package:flex_sense/data/service/oauth_token_manager/oauth_token_manager.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class DefaultOauthTokenManager extends OauthTokenManager {
  static const String _prefix = '@@oauth-token';

  final String key;
  final FlutterSecureStorage _storage;

  const DefaultOauthTokenManager._(this.key, this._storage);

  const DefaultOauthTokenManager(FlutterSecureStorage storage, [String key = 'default'])
      : this._(key, storage);

  String get _accessTokenKey => '$_prefix/$key/accessToken';
  String get _refreshTokenKey => '$_prefix/$key/refreshToken';

  @override
  Future<Map<String, dynamic>?> getAuthenticatedHeaders(Map<String, dynamic> headers) async {
    final accessToken = await getAccessToken();
    var attempts = 3;

    if (accessToken == null) {
      return headers;
    }

    // final tokenExpiredTime = JwtDecoder.getExpirationDate(accessToken);
    // if (kDebugMode) {
    //   print('tokenExpiredTime: $tokenExpiredTime');
    // }

    // if (tokenExpiredTime.isExpiredToken()) {
    //   while (attempts > 0) {
    //     try {
    //       final newAccessToken = await _refreshNewToken();
    //       return {
    //         ...headers,
    //         'Authorization': 'Bearer $newAccessToken',
    //       };
    //     } catch (e) {
    //       attempts--;
    //     }
    //   }

    //   throw UnauthorizedException();
    // }

    return {
      ...headers,
      'Authorization': 'Bearer $accessToken',
    };
  }

  // Future<String> _refreshNewToken() async {
  //   final refreshToken = await getRefreshToken();
  //   final tokenExpiredTime = JwtDecoder.getExpirationDate(refreshToken ?? '');
  //   if (kDebugMode) {
  //     print('refreshToken tokenExpiredTime: $tokenExpiredTime');
  //   }
  //   final refreshTokenFunc = serviceLocator.get<RefreshToken>();
  //   final TokenResponse(
  //     accessToken: newAccessToken,
  //     refreshToken: newRefreshToken,
  //   ) = await refreshTokenFunc(
  //     RefreshTokenParams(refreshToken: refreshToken ?? ''),
  //   );

  //   await saveAccessToken(newAccessToken);
  //   await saveRefreshToken(newRefreshToken);

  //   return newAccessToken;
  // }

  @override
  Future<String?> getAccessToken() async {
    return 'eyJraWQiOiJ3cDMwZGF0aXF1aXdTWWZTTmluZVJkcXp4b0R6YTVrRjFRNThwWEJGdmxBPSIsImFsZyI6IlJTMjU2In0.eyJzdWIiOiI5OTM5MmU0Ny00YWE4LTRlOWEtODEyYy1iN2I2YjU2M2E4Y2IiLCJpc3MiOiJodHRwczpcL1wvY29nbml0by1pZHAuYXAtc291dGhlYXN0LTEuYW1hem9uYXdzLmNvbVwvYXAtc291dGhlYXN0LTFfMENCVUltUjRsIiwidmVyc2lvbiI6MiwiY2xpZW50X2lkIjoiM2Q3ZTg2b25kbW1wcG9xZG44ZmEzNmI5aGkiLCJldmVudF9pZCI6IjM0MGE1MjczLTY1ZmYtNDJjZC1hMmRkLTVmOTQ3ZjVkZDMzZCIsInRva2VuX3VzZSI6ImFjY2VzcyIsInNjb3BlIjoiYXdzLmNvZ25pdG8uc2lnbmluLnVzZXIuYWRtaW4gb3BlbmlkIGVtYWlsIiwiYXV0aF90aW1lIjoxNzM1NzQ4NjI1LCJleHAiOjE3MzU3NTIyMjUsImlhdCI6MTczNTc0ODYyNSwianRpIjoiNDQ4MTVhZWItNGNhNi00MmE4LTg0NjgtN2NiYzFjNGZjNTBkIiwidXNlcm5hbWUiOiI5OTM5MmU0Ny00YWE4LTRlOWEtODEyYy1iN2I2YjU2M2E4Y2IifQ.xIqipAo4PYBNEJixTbGkdOZyGCWRpONRJQYGQMClZKUhK3F8PR9JKyTBuXS0o2jOlYMI6REAJutVtkngc3xNQWcMqRDY7zHD1P9NEVru0E8geuM_9l4xZT9yRvAa2nHXBui2v3hA4Nu0P5Wp-sd0Q88ojPp-jjZIBzmbjUKMkVHZnqMlUyCQk-xa0LgnzeJz2pLl-1e16Mfh8dP-6tBy_bk8gGoPLP0Jbl0eJGSJqhKwi9FnDtjIoYK4lBDh9cmU1Kcr0fY1XtXWaSOFz3LAhJkIJaxXmMvaW-eK7vDYNttTDv4jJb3qMLGKXrv_BaZmC0TdiQ7fWb37PsQdM8Gp7Q';
    // return _storage.read(key: _accessTokenKey).onError((_, __) => null);
  }

  @override
  Future<String?> getRefreshToken() async {
    return _storage.read(key: _refreshTokenKey).onError((_, __) => null);
  }

  @override
  Future<void> saveAccessToken(String? token) {
    return _storage.write(key: _accessTokenKey, value: token);
  }

  @override
  Future<void> saveRefreshToken(String? token) {
    return _storage.write(key: _refreshTokenKey, value: token);
  }

  @override
  Future<void> removeAllTokens() async {
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _refreshTokenKey);
  }
}
