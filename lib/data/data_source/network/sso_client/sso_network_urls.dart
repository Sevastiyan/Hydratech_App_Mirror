abstract class SSONetworkUrls {
  // ************* Authentications *************
  static const String auth = '/auth';
  static const String signUp = '$auth/register';
  static const String login = '$auth/login';
  static const String logout = '$auth/logout';

  static bool requireAuthentication(String url) {
    return ![
      signUp,
      login,
    ].contains(url);
  }
}
