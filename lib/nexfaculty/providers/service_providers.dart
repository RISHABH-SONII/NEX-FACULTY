import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/question_service.dart';
import '../services/workflow_storage_service.dart';
import '../services/draft_storage_service.dart';
import '../services/metadata_service.dart';
import '../services/dashboard_service.dart';
import '../models/dashboard_stats.dart';
import '../repositories/question_repository.dart';

final questionServiceProvider = Provider((ref) => QuestionService());
final workflowStorageProvider = Provider((ref) => QuestionWorkflowStorageService());
final draftStorageProvider = Provider((ref) => SubmissionDraftStorageService());
final metadataServiceProvider = Provider((ref) => MetadataService());
final dashboardServiceProvider = Provider((ref) => DashboardService());

final metadataProvider = FutureProvider<Map<String, List<String>>>((ref) async {
  return ref.watch(metadataServiceProvider).fetchMetadata();
});

final dashboardStatsProvider = FutureProvider<DashboardStats>((ref) async {
  return ref.watch(dashboardServiceProvider).fetchDashboardStats();
});

final questionRepositoryProvider = Provider((ref) {
  final service = ref.watch(questionServiceProvider);
  final storage = ref.watch(workflowStorageProvider);
  return QuestionRepository(service, storage);
});

