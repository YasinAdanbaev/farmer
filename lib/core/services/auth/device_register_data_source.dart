import 'package:farmer/core/bases/network/data_sources/client_token_data_source.dart';
import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/core/mobile_info/mobile_info.dart';
import 'package:farmer/core/services/auth/model/device_info_model.dart';
import 'package:dio/dio.dart';

abstract class DeviceRegisterDataSource extends ClientTokenDataSource {
  factory DeviceRegisterDataSource() = _DeviceRegisterDataSource;

  Future<void> registerFCMToken(String token);
  Future<List<DeviceInfoModel>> check();
}

class _DeviceRegisterDataSource extends ClientTokenDataSource
    implements DeviceRegisterDataSource {
  _DeviceRegisterDataSource() : super(contentType: Headers.jsonContentType);

  @override
  Future<void> registerFCMToken(String token) async {
    final storage = Storage();
    final customerId = await storage.customerId;
    String url = '/api/ib/security/devices/$customerId';

    final resp = await dio.put(
      url,
      data: {"deviceId": deviceId, "deviceToken": token},
    );

    validateResponse(resp);
  }

  @override
  Future<List<DeviceInfoModel>> check() async {
    final storage = Storage();
    final customerId = await storage.customerId;
    String url = '/api/ib/security/devices/$customerId';
    final resp = await dio.get(url);

    validateResponse(resp);

    final List<DeviceInfoModel> deviceList = [];
    final list = resp.data as List;
    for (int i = 0; i < list.length; i++) {
      deviceList.add(DeviceInfoModel.fromJson(list[i]));
    }
    return deviceList;
  }
}
