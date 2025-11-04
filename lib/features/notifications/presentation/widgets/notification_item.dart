import 'package:flutter/material.dart';
import 'package:leda_app/features/notifications/presentation/pages/notification_page.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';

class NotificationItem extends StatelessWidget {
  const NotificationItem({
    super.key,
    required this.personName,
    required this.time,
    required this.imageUrl,
    required this.notificationType,
  });

  final String personName;
  final String time;
  final String imageUrl;
  final NotificationType notificationType;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Row(
            children: <Widget>[
              SizedBox(
                width: 60,
                height: 60,
                child: Stack(
                  children: <Widget>[
                    Positioned(
                      top: 0,
                      left: 0,
                      child: SizedBox(
                        width: 50,
                        height: 50,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            image: DecorationImage(
                              image: NetworkImage(imageUrl),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        radius: 15,
                        backgroundColor: AppColors.blackGray,
                        child: CircleAvatar(
                          radius: 11,
                          backgroundColor: AppColors.pink,
                          child: Center(
                            child: notificationType.icon.image(height: 8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notificationType.title(personName),
                      style: TextStyle(
                        color: AppColors.white,
                        fontFamily: AppFonts.raleway,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      time,
                      style: TextStyle(
                        color: AppColors.white.withValues(alpha: 0.5),
                        fontFamily: AppFonts.raleway,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Icon(
                Icons.arrow_forward_ios,
                color: AppColors.white.withValues(alpha: 0.5),
                size: 14,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
