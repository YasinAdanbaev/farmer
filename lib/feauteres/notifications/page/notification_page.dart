import 'package:auto_route/annotations.dart';
import 'package:flutter/widgets.dart';

import '../view/notification_view.dart';

@RoutePage(name: "CustomNotification")
class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const NotificationView();
  }
}
