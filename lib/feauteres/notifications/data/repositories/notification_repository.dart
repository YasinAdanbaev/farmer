import 'package:farmer/feauteres/notifications/data/datasources/notification_data_source.dart';

import '../models/notification_list_model.dart';
import '../models/notification_model.dart';
import '../models/notification_statistics_model.dart';

abstract class INotificationRepository {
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

class NotificationRepository extends INotificationRepository {
  NotificationRepository({required this.notificationRemoteDataSource});

  final NotificationDataSource notificationRemoteDataSource;

  @override
  Future<NotificationListModel> getNotificationList({
    required int pageIndex,
    required int pageSize,
  }) async {
    return await notificationRemoteDataSource.getNotificationList(
      pageIndex: pageIndex,
      pageSize: pageSize,
    );
  }

  @override
  Future<NotificationStatisticsModel> getStatistics() async {
    return await notificationRemoteDataSource.getStatistics();
  }

  @override
  Future<NotificationModel> getNotificationById({
    required String notificationId,
  }) async {
    return await notificationRemoteDataSource.getNotificationById(
      notificationId: notificationId,
    );
  }

  @override
  Future<void> read({required String notificationId}) async {
    return await notificationRemoteDataSource.read(
      notificationId: notificationId,
    );
  }

  @override
  Future<void> readPage({required int pageIndex, required int pageSize}) async {
    return await notificationRemoteDataSource.readPage(
      pageIndex: pageIndex,
      pageSize: pageSize,
    );
  }

  @override
  Future<void> delete({required String notificationId}) async {
    return await notificationRemoteDataSource.delete(
      notificationId: notificationId,
    );
  }

  @override
  Future<void> clear() async {
    return await notificationRemoteDataSource.clear();
  }

  @override
  Future<void> readAll() async {
    return await notificationRemoteDataSource.readAll();
  }
}
