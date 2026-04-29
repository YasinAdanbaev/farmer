class MobileInfoModel {
  const MobileInfoModel({
    String? platform,
    String? id,
    String? manifacturer,
    String? model,
    String? deviceVersion,
    String? systemVersion,
    String? appVersion,
    String? packageName,
    String? installId,
    int? sdkInt,
    required this.userAgent,
  })  : platform = platform ?? "",
        id = id ?? "",
        manifacturer = manifacturer ?? "",
        model = model ?? "",
        deviceVersion = deviceVersion ?? "",
        systemVersion = systemVersion ?? "",
        appVersion = appVersion ?? "",
        packageName = packageName ?? "",
        installId = installId ?? "",
        sdkInt = sdkInt ?? 0;

  final String id;
  final String model;
  final String platform;
  final String deviceVersion;
  final String manifacturer;
  final String systemVersion;
  final String userAgent;
  final String appVersion;
  final String packageName;
  final String installId;
  final int sdkInt;
}
