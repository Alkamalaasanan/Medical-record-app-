enum Flavor { dev, prod }

extension FlavorExt on Flavor {
  String get name => toString().split('.').last;

  bool get isDev => this == Flavor.dev;
  bool get isProd => this == Flavor.prod;

  String get apiBaseUrl {
    switch (this) {
      case Flavor.dev:
        return 'https://dev-api.medrec.app';
      case Flavor.prod:
        return 'https://api.medrec.app';
    }
  }
}