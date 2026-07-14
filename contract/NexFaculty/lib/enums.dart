enum QuestionStatus {
  pending,
  approved,
  rejected,
  reviewPending;

  String get displayName {
    switch (this) {
      case QuestionStatus.pending:
        return 'Pending';
      case QuestionStatus.approved:
        return 'Approved';
      case QuestionStatus.rejected:
        return 'Rejected';
      case QuestionStatus.reviewPending:
        return 'Review Pending';
    }
  }
}

enum QuestionType {
  singleOption,
  multipleOption,
  numerical;

  String get displayName {
    switch (this) {
      case QuestionType.singleOption:
        return 'Single Option';
      case QuestionType.multipleOption:
        return 'Multiple Option';
      case QuestionType.numerical:
        return 'Numerical';
    }
  }
}

enum MetadataType {
  questionArea,
  optionArea,
  solutionArea,
  correctAnswerArea,
  numericalAnswerArea,
  ignoreArea; // Added ignoreArea as per requirements

  String get displayName {
    switch (this) {
      case MetadataType.questionArea:
        return 'Question Area';
      case MetadataType.optionArea:
        return 'Option Area';
      case MetadataType.solutionArea:
        return 'Solution Area';
      case MetadataType.correctAnswerArea:
        return 'Correct Answer Area';
      case MetadataType.numericalAnswerArea:
        return 'Numerical Answer Area';
      case MetadataType.ignoreArea:
        return 'Ignore Area';
    }
  }
}

enum UserRole {
  professor,
  reviewer,
  validator,
  admin;

  String get displayName {
    switch (this) {
      case UserRole.professor:
        return 'Professor';
      case UserRole.reviewer:
        return 'Reviewer';
      case UserRole.validator:
        return 'Validator';
      case UserRole.admin:
        return 'Administrator';
    }
  }
}
