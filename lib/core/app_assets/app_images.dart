class AppImages {
  static String loginImage = 'login_image'.svg;
  static String group = 'group'.svg;
  static String welcomeImage = 'welcome_image'.svg;
  static String splashImage = 'splash_image'.png;
}

extension PathProvider on String {
  String get svg => 'assets/images/$this.svg';
  String get png => 'assets/images/$this.png';
}
