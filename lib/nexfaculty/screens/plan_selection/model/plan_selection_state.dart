import 'package:freezed_annotation/freezed_annotation.dart';

part 'plan_selection_state.freezed.dart';

@freezed
class PlanSelectionState with _$PlanSelectionState {
  const factory PlanSelectionState({
    String? selectedSubject,
    String? selectedClass,
    @Default(1) int selectedPlanIndex,
    @Default([]) List<String> subjects,
    @Default([]) List<String> classes,
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _PlanSelectionState;
}
