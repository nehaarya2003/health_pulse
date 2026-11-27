import 'package:flutter/material.dart';
import '../../features/ai_coach/domain/entities/health_snapshot.dart';
import '../../features/ble/domain/entities/ble_device.dart';
import '../../features/ble/presentation/pages/ble_scanner_page.dart';
import '../../features/ble/presentation/pages/device_detail_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/history/presentation/pages/history_page.dart';

class AppRouter {
  static const String dashboard = '/';
  static const String bleScanner = '/ble-scanner';
  static const String deviceDetail = '/device-detail';
  static const String history = '/history';
  static const String aiCoach = '/ai-coach';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardPage());
      case bleScanner:
        return MaterialPageRoute(builder: (_) => const BleScannerPage());
      case deviceDetail:
        final device = settings.arguments as BleDevice;
        return MaterialPageRoute(
          builder: (_) => DeviceDetailPage(device: device),
        );
      case history:
        return MaterialPageRoute(builder: (_) => const HistoryPage());
      case aiCoach:
        final snapshot = settings.arguments as HealthSnapshot;
        return MaterialPageRoute(
          builder: (_) => AiCoachPage(snapshot: snapshot),
        );
      default:
        return MaterialPageRoute(builder: (_) => const DashboardPage());
    }
  }

  static void goToScanner(BuildContext context) {
    Navigator.pushNamed(context, bleScanner);
  }

  static void goToDeviceDetail(BuildContext context, BleDevice device) {
    Navigator.pushNamed(context, deviceDetail, arguments: device);
  }

  static void goToHistory(BuildContext context) {
    Navigator.pushNamed(context, history);
  }

  static void goToAiCoach(BuildContext context, HealthSnapshot snapshot) {
    Navigator.pushNamed(context, aiCoach, arguments: snapshot);
  }
}