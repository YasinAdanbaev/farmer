enum Threat {
  root(Severity.minor, "rooted-device-message"),
  developerMode(Severity.low, "developer-mode-message"),
  jailbreak(Severity.critical, "jailbroken-device-message"),
  untrustedInstallation(Severity.critical, "invalid-store-message"),
  simulator(Severity.critical, "physical-device-messaage");

  const Threat(this.severity, this.message);

  final Severity severity;
  final String message;
}

enum Severity {
  low,
  minor,
  critical;

  bool get shouldBlockApp => index >= Severity.critical.index;
}
