enum Flavor {
  staging,
  production,
}

class F {
  static late final Flavor appFlavor;

  static String get name => appFlavor.name;

  static String get title {
    switch (appFlavor) {
      case Flavor.staging:
        return 'UniConfess Staging';
      case Flavor.production:
        return 'UniConfess';
    }
  }

}
