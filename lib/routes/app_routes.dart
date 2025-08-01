import 'package:get/get.dart';
import 'package:scf/screens/announcements_screen.dart';
import 'package:scf/screens/dashboard_screen.dart';
import 'package:scf/screens/leaderboard_screen.dart';
import 'package:scf/screens/login_screen.dart';
import 'package:scf/screens/signup.dart';

class AppRoutes {
  static const String login = '/login';
  static const signup = '/signup';
  static const String dashboard = '/dashboard';
  static const String leaderboard = '/leaderboard';
  static const String announcements = '/announcements';

  static List<GetPage> routes = [
    GetPage(name: login, page: () => LoginScreen()),
    GetPage(name: signup, page: () => SignupScreen()),
    GetPage(name: dashboard, page: () => const DashboardScreen()),
    GetPage(name: leaderboard, page: () => const LeaderboardScreen()),
    GetPage(name: announcements, page: () => const AnnouncementsScreen()),
  ];
}
