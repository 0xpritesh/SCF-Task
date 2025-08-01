

import 'package:scf/core/models/announcement_model.dart';
import 'package:scf/core/models/leaderboard_model.dart';

final List<LeaderboardEntry> mockLeaderboard = [
  LeaderboardEntry(name: 'Pritesh', score: 10000, rank: 1),
  LeaderboardEntry(name: 'Aisha', score: 7500, rank: 2),
  LeaderboardEntry(name: 'Ravi', score: 5000, rank: 3),
  LeaderboardEntry(name: 'Sneha', score: 4000, rank: 4),
  LeaderboardEntry(name: 'John', score: 3000, rank: 5),
];

final List<Announcement> mockAnnouncements = [
  Announcement(
    title: "🎉 Welcome Interns!",
    message: "Kickstart your journey with the orientation session tomorrow at 10 AM.",
    date: DateTime(2025, 8, 1),
  ),
  Announcement(
    title: "🚀 Project Submission",
    message: "Submit your Flutter project by 10th August to be eligible for rewards.",
    date: DateTime(2025, 7, 30),
  ),
  Announcement(
    title: "📊 Leaderboard Updated",
    message: "Check out who’s leading the donations this week!",
    date: DateTime(2025, 7, 29),
  ),
];

final Map<String, dynamic> dashboardData = {
  'internName': 'Pritesh Machhi',
  'referralCode': 'pritesh2025',
  'totalDonations': 10000,
  'rewards': [
    'Early Bird Badge',
    'Top Donor Medal',
    'Gold Contributor Trophy',
  ],
};
