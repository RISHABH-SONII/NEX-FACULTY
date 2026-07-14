class DashboardStats {
  final String totalEarnings;
  final double earningsProgress;

  DashboardStats({
    required this.totalEarnings,
    required this.earningsProgress,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      totalEarnings: json['totalEarnings'] as String,
      earningsProgress: (json['earningsProgress'] as num).toDouble(),
    );
  }
}
