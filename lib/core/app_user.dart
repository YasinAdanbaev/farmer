class AppUser {
  static String iban = '';

  static String otpPhoneNumber = '';

  static bool get fromDE {
    return AppUser.iban.toLowerCase().startsWith("de");
  }

  static bool get fromNL {
    return AppUser.iban.toLowerCase().startsWith("nl");
  }
}
