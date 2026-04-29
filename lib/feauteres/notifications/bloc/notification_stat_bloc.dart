import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/feauteres/notifications/data/models/notification_statistics_model.dart';
import 'package:farmer/feauteres/notifications/data/repositories/notification_repository.dart';

part 'notification_stat_event.dart';
part 'notification_stat_state.dart';
part 'notification_stat_bloc.freezed.dart';

class NotificationStatBloc
    extends AutoBloc<NotificationStatEvent, NotificationStatState> {
  NotificationStatBloc({required this.notificationRepository})
    : super(const NotificationStatState.initial()) {
    on<_NotificationStatGet>((event, emit) async {
      if (state is NotificationStatLoading) return;

      emit(const NotificationStatState.loading());
      final resp = await notificationRepository.getStatistics();
      final bool isEnabled = Storage().isNotificationEnabledOnLogin;
      emit(
        NotificationStatState.loaded(
          notificationStatisticsModel: resp,
          isNotificationEnabledOnLogin: isEnabled,
        ),
      );
    });
  }

  final INotificationRepository notificationRepository;

  @override
  NotificationStatState errorFactory(String message) {
    return NotificationStatState.error(errorMessage: message);
  }
}
