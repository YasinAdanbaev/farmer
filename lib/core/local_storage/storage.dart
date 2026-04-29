import 'package:farmer/core/local_storage/shared_storage.dart';
import 'package:farmer/core/theme/app_theme.dart';
import 'package:uuid/uuid.dart';

class BusinessTypeCategory {
  const BusinessTypeCategory({
    required this.id,
    required this.name,
  });
  final int id;
  final String name;
}

List<BusinessTypeCategory> businessTypeList = [
  BusinessTypeCategory(
    id: 1,
    name: 'Мал чарбасы',
  ),
  BusinessTypeCategory(
    id: 2,
    name: 'Өсүмдүк өстүрүү',
  ),
];

class Storage {
  factory Storage() => _instance;
  Storage._internal();

  static final _instance = Storage._internal();
  final _sharedStorage = SharedStorage();

  Future<void> initialize() async {
    await _sharedStorage.initialize();
  }

  Future<void> writeToSharedStorage(String key, dynamic value) async {
    if (value is bool) {
      await _sharedStorage.setBool(key, value);
    } else if (value is String) {
      await _sharedStorage.setString(key, value);
    } else if (value is List<String>) {
      await _sharedStorage.setStringList(key, value);
    }
  }

  Future<void> clear() async {
    await _sharedStorage.clear();
  }

  T get<T>(String key, T defVal) => _sharedStorage.get<T>(key) ?? defVal;

  String get fullName {
    final String givenName = _sharedStorage.get('givenName') ?? '';

    return givenName;
  }

  String get username => _sharedStorage.get('userName') ?? '';

  bool get isNotificationEnabledOnLogin {
    return _sharedStorage.get<bool>('isNotificationEnabledOnLogin') ?? false;
  }

  void saveNotificationEnabledOnLogin(bool val) {
    _sharedStorage.setBool('isNotificationEnabledOnLogin', val);
  }

  Future<int?> get customerId async {
    final customerId = _sharedStorage.get<int>('customerId');

    return customerId;
  }

  Future<void> saveCustomerId(int value) async {
    await _sharedStorage.setInt('customerId', value);
  }

  String? get fcmToken {
    return _sharedStorage.get<String?>('fcmToken');
  }

  Future<void> saveFcmToken(String val) async {
    await _sharedStorage.setString('fcmToken', val);
  }

  String? get accessToken {
    return _sharedStorage.get<String?>('accessToken');
  }

  Future<void> saveAccessToken(String val) async {
    await _sharedStorage.setString('accessToken', val);
  }

  bool get isDeviceRegistered {
    return _sharedStorage.get<bool>('isDeviceRegistered') ?? false;
  }

  void saveDeviceRegistered(bool val) {
    _sharedStorage.setBool('isDeviceRegistered', val);
  }

  Future<void> saveUserName(String val) =>
      writeToSharedStorage('userName', val);

  void saveSessionId(String val) => writeToSharedStorage('sessionId', val);

  String get sessionId => _sharedStorage.get<String>('sessionId') ?? "";

  Future<String> generateInstallId() async {
    final uuid = const Uuid().v4();
    await _sharedStorage.setString('installId', uuid);

    return uuid;
  }

  String? get installId => _sharedStorage.get<String?>('installId');

  void saveSelectedLocale(String locale) {
    _sharedStorage.setString('locale', locale);
  }

  String? get selectedLocale => _sharedStorage.get<String?>('locale');

  void saveLanguageList(List<String> languages) {
    _sharedStorage.setStringList('languages', languages);
  }

  List<String> get languageList =>
      _sharedStorage.get<List<String>>('languages') ?? [];

  bool get isFirstRun => _sharedStorage.get<bool>('manasFirstRun') ?? true;

  void setRunned() => _sharedStorage.setBool('manasFirstRun', false);

  AppThemeMode getAppTheme() {
    final resp = _sharedStorage.get<String>('appTheme');
    return AppThemeMode.values.firstWhere(
      (e) => e.name == resp,
      orElse: () => AppThemeMode.system,
    );
  }

  setAppTheme(AppThemeMode mode) {
    _sharedStorage.setString('appTheme', mode.name);
  }

  bool? get isLiveStock => _sharedStorage.get<bool>('isLiveStock');

  Future<void> setIsLiveStock(bool val) async {
    await _sharedStorage.setBool('isLiveStock', val);
  }

  String? get userRole => _sharedStorage.get<String?>('userRole');

  Future<void> saveUserRole(String val) async {
    await _sharedStorage.setString('userRole', val);
  }

  int get businessTypeId {
    bool isLiveStockId = isLiveStock ?? true;
    if (isLiveStockId) {
      return businessTypeList[0].id;
    } else {
      return businessTypeList[1].id;
    }
  }
}
