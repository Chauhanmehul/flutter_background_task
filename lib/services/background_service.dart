import 'dart:async';
import 'dart:ui';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'notification_service.dart';

class BackgroundService {
  static const int notificationId = 888;

  static Future<void> init() async {
    await NotificationService.init();

    await FlutterBackgroundService().configure(
      androidConfiguration: AndroidConfiguration(
        onStart: backgroundOnStart, // 👈 TOP-LEVEL FUNCTION
        isForegroundMode: true,
        autoStart: false,
        notificationChannelId: NotificationService.channelId,
        initialNotificationTitle: 'Counter Service',
        initialNotificationContent: 'Starting...',
        foregroundServiceNotificationId: notificationId,
      ),
      iosConfiguration: IosConfiguration(),
    );
  }

  static void start() {
    FlutterBackgroundService().startService();
  }
}

/// ================= BACKGROUND ENTRY POINT =================

@pragma('vm:entry-point')
void backgroundOnStart(ServiceInstance service) async {
  // REQUIRED for Flutter 3+
  DartPluginRegistrant.ensureInitialized();

  // 🔔 Re-init notifications in background isolate
  await NotificationService.init();

  int count = 0;

  Timer.periodic(const Duration(seconds: 1), (timer) async {
    if (count >= 100) {
      timer.cancel();
      service.stopSelf();
      return;
    }

    count++;

    if (service is AndroidServiceInstance) {
      if (await service.isForegroundService()) {
        await NotificationService.showNotification(
          id: BackgroundService.notificationId,
          title: 'Background Counter',
          body: 'Count: $count',
        );
      }
    }

    print('🔁 Background count: $count');
  });
}
