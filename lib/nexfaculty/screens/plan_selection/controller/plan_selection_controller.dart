import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../model/plan_selection_state.dart';

part 'plan_selection_controller.g.dart';

@riverpod
class PlanSelectionController extends _$PlanSelectionController {
  @override
  PlanSelectionState build() {
    return const PlanSelectionState(
      subjects: ["Mathematics", "Science", "English", "Physics"],
      classes: ["Class 8", "Class 9", "Class 10", "Class 11"],
    );
  }

  void updateSubject(String? val) => state = state.copyWith(selectedSubject: val);
  void updateClass(String? val) => state = state.copyWith(selectedClass: val);
  void selectPlan(int index) => state = state.copyWith(selectedPlanIndex: index);

  Future<void> submit() async {
    if (state.selectedSubject == null || state.selectedClass == null) {
      state = state.copyWith(errorMessage: 'Please select subject and class');
      return;
    }
    // Handle submission logic
  }
}
