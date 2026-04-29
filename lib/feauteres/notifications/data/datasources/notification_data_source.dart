import 'package:farmer/core/bases/network/data_sources/client_token_data_source.dart';
import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/feauteres/notifications/data/models/notification_list_model.dart';
import 'package:farmer/feauteres/notifications/data/models/notification_model.dart';
import 'package:farmer/feauteres/notifications/data/models/notification_statistics_model.dart';

abstract class NotificationDataSource {
  factory NotificationDataSource() => _NotificationDataSourceImpl();

  Future<NotificationListModel> getNotificationList({
    required int pageIndex,
    required int pageSize,
  });

  Future<NotificationStatisticsModel> getStatistics();

  Future<NotificationModel> getNotificationById({
    required String notificationId,
  });

  Future<void> read({required String notificationId});

  Future<void> readPage({required int pageIndex, required int pageSize});

  Future<void> delete({required String notificationId});

  Future<void> clear();

  Future<void> readAll();
}

class _NotificationDataSourceImpl extends ClientTokenDataSource
    implements NotificationDataSource {
  _NotificationDataSourceImpl() : _baseUrl = '/notifservice/new/notifications';

  late final String _baseUrl;

  @override
  Future<NotificationListModel> getNotificationList({
    required int pageIndex,
    required int pageSize,
  }) async {
    final int customerId = (await Storage().customerId)!;
    String url = '$_baseUrl/list/$customerId/$pageIndex/$pageSize';
    final resp = await dio.get(url);

    validateResponse(resp);

    return NotificationListModel.fromJson(resp.data);
  }

  @override
  Future<NotificationStatisticsModel> getStatistics() async {
    final int customerId = (await Storage().customerId)!;
    String url = '$_baseUrl/statistics/$customerId';
    final resp = await dio.get(url);

    validateResponse(resp);

    return NotificationStatisticsModel.fromJson(resp.data);
  }

  @override
  Future<NotificationModel> getNotificationById({
    required String notificationId,
  }) async {
    final int customerId = (await Storage().customerId)!;
    String url = '$_baseUrl/get/$customerId/$notificationId';
    final resp = await dio.get(url);

    validateResponse(resp);

    return NotificationModel.fromJson(resp.data);
  }

  @override
  Future<void> read({required String notificationId}) async {
    final int customerId = (await Storage().customerId)!;
    String url = '$_baseUrl/read/$customerId/$notificationId';
    final resp = await dio.post(url);
    validateResponse(resp, successCodes: [200, 201]);
  }

  @override
  Future<void> readPage({required int pageIndex, required int pageSize}) async {
    final int customerId = (await Storage().customerId)!;
    String url = '$_baseUrl/readpage/$customerId/$pageIndex/$pageSize';
    final resp = await dio.post(url);

    validateResponse(resp, successCodes: [200, 201]);
  }

  @override
  Future<void> delete({required String notificationId}) async {
    final int customerId = (await Storage().customerId)!;
    String url = '$_baseUrl/delete/$customerId/$notificationId';
    final resp = await dio.post(url);

    validateResponse(resp, successCodes: [200, 201]);
  }

  @override
  Future<void> clear() async {
    final int customerId = (await Storage().customerId)!;
    String url = '$_baseUrl/clear/$customerId';
    final resp = await dio.post(url);

    validateResponse(resp, successCodes: [200, 201]);
  }

  @override
  Future<void> readAll() async {
    final int customerId = (await Storage().customerId)!;
    String url = '$_baseUrl/readall/$customerId';
    final resp = await dio.post(url);

    validateResponse(resp, successCodes: [200, 201]);
  }
}
