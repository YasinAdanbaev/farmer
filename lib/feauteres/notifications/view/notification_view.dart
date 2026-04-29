import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:farmer/core/app_assets/app_icons.dart';

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: SvgPicture.asset(AppIcons.backIcon),
          onPressed: () {
            context.router.maybePop();
          },
        ),
        title: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              const Text(
                'Уведомления',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Container(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 16.0, bottom: 8.0),
                child: Text(
                  'Сегодня',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
              NotificationItem(
                icon: Icons.percent,
                title: 'Акции',
                description:
                    'У нас новый партнер! Теперь вы можете получить скидку до 15% в [Название партнера]. Не упустите возможность сэкономить!',
              ),
              NotificationItem(
                icon: Icons.info_outline,
                title: 'Новости',
                description:
                    'Ваша клубная карта успешно активирована! Теперь вы можете пользоваться всеми преимуществами и получать скидки у наших партнеров.',
              ),
              NotificationItem(
                icon: Icons.settings,
                title: 'Техническая поддержка',
                description:
                    'Ваш пароль был успешно изменен. Если это сделали не вы, немедленно свяжитесь с поддержкой.',
              ),
              const Padding(
                padding: EdgeInsets.only(left: 16.0, top: 16.0, bottom: 8.0),
                child: Text(
                  '05.01.2024',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
              NotificationItem(
                icon: Icons.settings,
                title: 'Техническая поддержка',
                description:
                    'Ваш пароль был успешно изменен. Если это сделали не вы, немедленно свяжитесь с поддержкой.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NotificationItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const NotificationItem({
    Key? key,
    required this.icon,
    required this.title,
    required this.description,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey[200],
            child: Icon(icon, color: Colors.black87),
          ),
          const SizedBox(width: 16.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '• $title',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(description, style: const TextStyle(fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
