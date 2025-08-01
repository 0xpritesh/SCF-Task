class LeaderboardEntry {
  final String name;
  final int score;
  final int rank;
  final String? avatarUrl;

  LeaderboardEntry({
    required this.name,
    required this.score,
    required this.rank,
    this.avatarUrl,
  });

  // Factory method to create from JSON (useful if loading from local or API)
  factory LeaderboardEntry.fromJson(Map<String, dynamic> json) {
    return LeaderboardEntry(
      name: json['name'],
      score: json['score'],
      rank: json['rank'],
      avatarUrl: json['avatarUrl'],
    );
  }

  // Convert to JSON (useful if saving locally or sending to server)
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'score': score,
      'rank': rank,
      'avatarUrl': avatarUrl,
    };
  }
}
