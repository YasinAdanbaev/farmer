import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/feauteres/notifications/data/models/notification_model.dart';
import 'package:farmer/feauteres/notifications/data/repositories/notification_repository.dart';

part 'notification_event.dart';
part 'notification_state.dart';
part 'notification_bloc.freezed.dart';

class NotificationBloc extends AutoBloc<NotificationEvent, NotificationState> {
  NotificationBloc({required this.notificationRepository})
    : super(const NotificationState.initial()) {
    on<_NotificationGet>((event, emit) async {
      if (state is NotificationLoading) return;

      emit(const NotificationState.loading());

      final resp = await notificationRepository.getNotificationList(
        pageIndex: event.pageKey,
        pageSize: event.pageSize,
      );
      notificationRepository.readPage(
        pageIndex: event.pageKey,
        pageSize: event.pageSize,
      );
      emit(
        NotificationState.loaded(
          totalCount: resp.totalCount,
          unreadCount: resp.unreadCount,
          pageKey: event.pageKey,
          notificationList: resp.items,
        ),
      );
    });
    on<_NotificationReadAll>((event, emit) async {
      if (state is NotificationLoading) return;

      emit(const NotificationState.loading());
      await notificationRepository.readAll();
      emit(const NotificationState.readAll());
    });
    on<_NotificationClear>((event, emit) async {
      if (state is NotificationLoading) return;

      emit(const NotificationState.loading());
      await notificationRepository.clear();
      emit(const NotificationState.cleared());
    });
    on<_NotificationSelect>((event, emit) async {
      _selected = event.id;
      emit(NotificationState.selected(id: event.id));
    });
    on<_NotificationUnselect>((event, emit) async {
      _selected = -1;
      emit(NotificationState.unselect(id: event.id));
    });
  }

  final INotificationRepository notificationRepository;
  int _selected = -1;

  int get selected => _selected;

  @override
  NotificationState errorFactory(String message) {
    return NotificationState.error(errorMessage: message);
  }
}
