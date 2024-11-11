
enum ENV {
  alpha,
  staging,
  customer;

  String get toStringValue {
    switch (this) {
      case ENV.alpha:
        return 'alpha';
      case ENV.staging:
        return 'staging';
      case ENV.customer:
        return 'customer';
      default:
        return '';
    }
  }

  static ENV fromServer(String? value) {
    switch (value) {
      case 'alpha':
        return ENV.alpha;
      case 'staging':
        return ENV.staging;
      case 'customer':
        return ENV.customer;
      default:
        return EnvConfigApp.env;
    }
  }
}

enum BUILD { debug, release }

class EnvApp {
  final String endpoint;


  EnvApp({
    required this.endpoint,
  });
}


class EnvConfigApp {
  static var env = ENV.staging;
  static const build = BUILD.release;

  static EnvApp getEnv() {
    switch (env) {
      case ENV.alpha:
        const endpoint = '';

        return EnvApp(
          endpoint: endpoint,

        );
      case ENV.staging:
        const endpoint = '';


        return EnvApp(
          endpoint: endpoint,
        );
      case ENV.customer:
        const endpoint = '';

        return EnvApp(
          endpoint: endpoint,
        );
    }
  }

}
