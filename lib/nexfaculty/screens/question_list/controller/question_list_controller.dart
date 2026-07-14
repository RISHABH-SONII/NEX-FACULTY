import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:nexfaculty_contract/enums.dart';
import '../model/question_list_state.dart';

part 'question_list_controller.g.dart';

@riverpod
class QuestionListController extends _$QuestionListController {
  @override
  QuestionListState build() {
    return const QuestionListState();
  }

  void updateSearch(String query) => state = state.copyWith(searchQuery: query);
  
  void updateFilters({
    String? subject,
    String? exam,
    QuestionType? type,
  }) {
    state = state.copyWith(
      filterSubject: subject,
      filterExam: exam,
      filterType: type,
    );
  }

  void clearFilters() {
    state = state.copyWith(
      searchQuery: '',
      filterSubject: null,
      filterExam: null,
      filterType: null,
    );
  }
}
