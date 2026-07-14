import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nexfaculty_contract/enums.dart';

part 'question_list_state.freezed.dart';

@freezed
class QuestionListState with _$QuestionListState {
  const factory QuestionListState({
    @Default('') String searchQuery,
    String? filterSubject,
    String? filterExam,
    QuestionType? filterType,
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _QuestionListState;
}
