import 'dart:async';

import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/feauteres/notifications/data/models/notification_model.dart';
import 'package:farmer/feauteres/notifications/data/repositories/notification_repository.dart';
import 'notification_bloc.dart';

part 'single_notification_event.dart';
part 'single_notification_state.dart';
part 'single_notification_bloc.freezed.dart';

class SingleNotificationBloc
    extends AutoBloc<SingleNotificationEvent, SingleNotificationState> {
  SingleNotificationBloc({
    required this.notificationModel,
    required this.notificationRepository,
    required this.notificationBloc,
  }) : super(
         SingleNotificationState.initial(notificationModel: notificationModel),
       ) {
    subscription = notificationBloc.stream.listen((notificationState) {
      if (notificationState is NotificationSelected) {
        if (notificationState.id == notificationModel.id) {
          if (state is SingleNotificationInitial) {
            add(const _SingleNotificationSelect());
          }
        } else {
          if (state is SingleNotificationSelected) {
            add(const _SingleNotificationUnselect());
          }
        }
      } else if (notificationState is NotificationUnSelected) {
        if (notificationState.id == notificationModel.id) {
          add(const _SingleNotificationUnselect());
        }
      } else if (notificationState is NotificationDeleted) {
        if (notificationState.id == notificationModel.id) {
          add(
            _SingleNotificationDelete(
              notificationId: notificationState.id.toString(),
            ),
          );
        }
      }
    });
    on<_SingleNotificationSelect>((event, emit) {
      emit(
        SingleNotificationState.selected(notificationModel: notificationModel),
      );
    });
    on<_SingleNotificationUnselect>((event, emit) {
      emit(
        SingleNotificationState.initial(notificationModel: notificationModel),
      );
    });
    on<_SingleNotificationDelete>((event, emit) async {
      if (state is SingleNotificationLoading) return;

      emit(
        SingleNotificationState.loading(notificationModel: notificationModel),
      );
      await notificationRepository.delete(
        notificationId: notificationModel.id.toString(),
      );
      emit(const SingleNotificationState.deleted());
    });
  }

  final NotificationModel notificationModel;
  final INotificationRepository notificationRepository;
  final NotificationBloc notificationBloc;
  late StreamSubscription subscription;

  @override
  Future<void> close() async {
    super.close();
    subscription.cancel();
  }

  @override
  SingleNotificationState errorFactory(String message) {
    return SingleNotificationState.initial(
      notificationModel: notificationModel,
    );
  }
}
