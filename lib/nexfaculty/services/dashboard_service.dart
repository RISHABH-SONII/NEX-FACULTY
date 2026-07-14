import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/dashboard_stats.dart';

class DashboardService {
  Future<DashboardStats> fetchDashboardStats() async {
    final String raw = await rootBundle.loadString('assets/data/NexFaculty/dashboard_stats.json');
    final Map<String, dynamic> decoded = json.decode(raw);
    return DashboardStats.fromJson(decoded);
  }
}
