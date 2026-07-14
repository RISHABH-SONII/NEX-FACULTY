class AppStrings {
  // Routes
  static const String routeRoot = '/';
  static const String routeHome = '/home';
  static const String routeDashboard = '/dashboard';
  static const String routeLogin = '/login';
  static const String routeSignup = '/signup';
  static const String routeAuthCallback = '/auth/callback';
  static const String routeSubmitCategory = '/submit/category';
  static const String routeSubmitPlan = '/submit/plan';
  static const String routeSubmitUpload = '/submit/upload';
  static const String routeSubmitPreview = '/submit/preview';
  static const String routeSubmitTagging = '/submit/tagging';
  static const String routeSubmitFinalPreview = '/submit/final-preview';
  static const String routeReview = '/review';
  static const String routeReviewDetail = '/review/detail';
  static const String routeQuestions = '/questions';
  static const String routeQuestionsPreview = '/questions/preview';

  // Screen Titles & Headings
  static const String appTitle = 'NexFaculty';
  static const String dashboard = 'Dashboard';
  static const String newSubmission = 'New Submission';
  static const String reviewWorkflow = 'Review Workflow';
  static const String stepCategory = 'Define Category';
  static const String stepUpload = 'Upload Source';
  static const String stepTagging = 'Tagging Workflow';
  static const String stepFinalPreview = 'Final Preview';

  // Form Fields & Hints
  static const String labelSubject = 'Subject';
  static const String labelStandard = 'Standard';
  static const String labelExam = 'Exam';
  static const String labelQuestionType = 'Question Type';
  static const String labelType = 'Type';
  static const String hintSubject = 'Select a subject';
  static const String hintStandard = 'Select a standard';
  static const String hintExam = 'Select an exam';
  static const String hintQuestionType = 'Select question type';

  // Subjects
  static const String subjectMath = 'Mathematics';
  static const String subjectPhysics = 'Physics';
  static const String subjectChemistry = 'Chemistry';
  static const String subjectBiology = 'Biology';

  // Standards
  static const String std11 = '11th Std';
  static const String std12 = '12th Std';

  // Exams
  static const String examJeeMains = 'JEE Mains';
  static const String examJeeAdvanced = 'JEE Advanced';
  static const String examNeet = 'NEET';

  // Buttons & Navigation
  static const String btnBack = 'Back';
  static const String btnContinue = 'Continue';
  static const String btnCancel = 'Cancel';
  static const String btnNext = 'Next';
  static const String btnSubmit = 'Submit';

  // category_selection_view
  static const String categorySelectionSubtitle =
      'Select the appropriate classification for your question.';
  static const String continueToUpload = 'Continue to Upload';
  static const String labelOptionsCount = 'Options Count';

  // upload_source_view
  static const String uploadQuestionSource = 'Upload Question Source';
  static const String uploadStepIndicator = 'STEP 2 OF 4';
  static const String uploadTitlePrefix = 'Upload ';
  static const String uploadTitleSuffix = 'Files';
  static const String uploadSubtitle =
      'Upload PDFs or images containing the question and solution. We will keep them in sequential order for tagging and preview.';
  static const String uploadGuidelines = 'Upload guidelines';
  static const String uploadGuidelinesDesc =
      'Do not mix PDF and images in the same submission. Keep the source pages in the correct order before continuing.';
  static const String uploadingFiles = 'Uploading files...';
  static const String tapToUpload = 'Tap to upload files';
  static const String uploadFormatHint = 'PDF, PNG, JPG (Max 10MB)';
  static const String noFilesUploadedYet = 'No files uploaded yet';
  static const String addFilesToStart =
      'Add PDFs or images to start the tagging workflow.';
  static const String uploadedFilesTitle = 'Uploaded files';

  // uploaded_preview_view
  static const String documentPreviewTitle = 'Document Preview';
  static const String previewStepIndicator = 'STEP 2.5 OF 4';
  static const String previewTitlePrefix = 'Document ';
  static const String previewTitleSuffix = 'Preview';
  static const String previewSubtitle =
      'Verify the layout and page structure before entering tagging workflow.';
  static const String btnContinueToTagging = 'Continue to Tagging';
  static const String totalPagesLabel = 'Total Pages';
  static const String previewTitle = 'Preview';
  static const String btnProceedToTagging = 'Proceed to Tagging';
  static const String btnTagging = 'Tagging';
  static const String previewUploadedContent = 'Preview uploaded content';
  static const String previewUploadedContentDesc =
      'Review the uploaded files before moving to tagging. PDFs and images are rendered in the exact order they were added.';
  static const String pinchToZoom = 'Pinch to zoom';
  static const String orderedPreview = 'Ordered preview';
  static const String goBackToAddFiles =
      'Go back and add PDFs or images to see them here.';

  // tagging_view
  static const String taggingStepIndicator = 'STEP 3 OF 4';
  static const String taggingTitle = 'Tagging Canvas';
  static const String taggingSubtitle =
      'Click and drag on the canvas to define regions. Assign corresponding metadata attributes.';
  static const String btnProceedToFinal = 'Proceed to Final Preview';
  static const String desktopAccessRequired = 'Desktop Access Required';
  static const String desktopAccessRequiredDesc =
      'The Question Tagging workspace requires a larger screen for precise coordinate capture. Please switch to a desktop or tablet device.';
  static const String btnReturnToDashboard = 'Return to Dashboard';
  static const String taggingWorkspaceTitle = 'Question Tagging';
  static const String btnReviewAndSubmit = 'Review & Submit';
  static const String statusReadyToSubmit = 'Ready to Submit';
  static const String statusTaggingIncomplete = 'Tagging Incomplete';

  // final_preview_view
  static const String finalTaggedPreview = 'Final Tagged Preview';
  static const String processedOutputTitle = 'Processed output preview';
  static const String processedOutputSubtitle =
      'This represents the final submission payload after metadata mapping and preprocessing.';
  static const String finalSubmit = 'Final Submit';
  static const String btnBackToTagging = 'Back';
  static const String processingTaggedAreas = 'Processing Tagged Areas...';
  static const String processingDesc =
      'Generating merged output and metadata JSON';
  static const String successProcessed =
      'Submission Successfully Processed! Payload generated.';
  static const String payloadCopied = 'JSON Payload copied to clipboard!';
  static const String copyPayloadTooltip = 'Copy Payload';
  static const String processedImageCropPrefix =
      'Processed image crop from source page ';

  // review_list_view
  static const String loadingReviewQuestionsError =
      'Error loading review questions: ';
  static const String emptyReviewTitle = 'All Caught Up!';
  static const String emptyReviewSubtitle =
      'No pending questions require your validation review at this moment.';
  static const String statusReview = 'Review';

  // review_question_view
  static const String reviewWorkspaceTitle = 'Review Workspace';
  static const String btnReject = 'Reject';
  static const String btnApprove = 'Approve';
  static const String rejectSubmissionTitle = 'Reject Submission';
  static const String rejectReasonInstruction =
      'Please provide a specific reason for rejection.';
  static const String rejectReasonHint =
      'e.g. Question area tagging is incomplete...';
  static const String btnConfirmRejection = 'Confirm Rejection';

  // question_list_view
  static const String myQuestionsTitle = 'My Questions';
  static const String searchPlaceholder = 'Search by subject or keywords...';
  static const String adjustFiltersHint =
      'Try adjusting your search query or clear the filters.';
  static const String btnClear = 'Clear';
  static const String loadingQuestionsError = 'Error: ';
  static const String noQuestionsFoundPrefix = 'No ';
  static const String noQuestionsFoundSuffix = ' questions found';

  // home_view / dashboard
  static const String overview = 'Overview';
  static const String recentActivities = 'Recent Activities';
  static const String errorDashboard = 'Error loading dashboard: ';
  static const String portalSuffix = ' Portal';
  static const String switchRoleTooltip = 'Switch Role (Simulation)';
  static const String resetWorkflowTooltip = 'Reset Workflow Data';
  static const String workflowResetSuccess = 'Workflow data reset to defaults.';
  static const String logout = 'Logout';
  static const String switchRole = 'Switch role';
  static const String resetWorkflowData = 'Reset workflow data';
  static const String btnAdd = 'Add';
  static const String roleCreator = 'Creator';
  static const String roleReviewer = 'Reviewer';
  static const String welcomeBack = 'Welcome back,';
  static const String welcomeBackGreeting = 'Welcome back! 👋';
  static const String welcomeMessage =
      'Manage your academic content and workflows here.';
  static const String welcomeMessageSubtitle =
      'Here is what is happening with your questions today.';
  static const String questionsCountSuffix = ' Questions';
  static const String totalSubmissions = 'Total Submissions';
  static const String assignedForReview = 'Assigned for Review';
  static const String addNewQuestion = 'Add New Question';
  static const String hintText =
      'Create new questions, organize them into sets, and enhance your question bank.';
  static const String menu = 'Menu';
  static const String totalEarnings = 'Total Earnings';
  static const String statusPending = 'Pending';
  static const String statusAccepted = 'Accepted';
  static const String statusRejected = 'Rejected';
  static const String statusPendingReview = 'Pending Review';
  static const String myApprovals = 'My Approvals';
  static const String myRejections = 'My Rejections';
  static const String emptyActivitiesTitle = 'No recent activities to show.';
  static const String emptyActivitiesSubtitle =
      'Add your first academic question to begin tracking its validation progress, review status, and potential payouts.';
  static const String btnAddQuestion = 'Add Question';

  // auth_view / signup_form
  static const String completeRegistration = 'Complete Registration';
  static const String authBarrierLabel = 'Auth';
  static const String empoweringTheNext = 'Empowering\nthe Next\n';
  static const String generation = 'Generation';
  static const String loginHeroSubtitle =
      'NexScholars connects learners with knowledge and opportunities to build a brighter future.';
  static const String joinThe = 'Join the\n';
  static const String nexScholars = 'NexScholars\n';
  static const String faculty = 'Faculty';
  static const String signupHeroSubtitle =
      'Become a part of an elite team of educators shaping the future. NexScholars connects learners with knowledge and opportunities.';
  static const String featureQualityEducation = 'Quality\nEducation';
  static const String featureQualityEducationDesc =
      'Access high-quality resources and structured learning paths.';
  static const String featureExpertMentors = 'Expert\nMentors';
  static const String featureExpertMentorsDesc =
      'Learn from experienced educators and industry professionals.';
  static const String featureTrustedPlatform = 'Trusted\nPlatform';
  static const String featureTrustedPlatformDesc =
      'A secure and reliable platform trusted by thousands of learners.';
  static const String featureGlobalReach = 'Global\nReach';
  static const String featureGlobalReachDesc =
      'Connect with students worldwide and expand your impact.';
  static const String featureFlexibleEarnings = 'Flexible\nEarnings';
  static const String featureFlexibleEarningsDesc =
      'Set your own schedule and earn competitive compensation.';
  static const String featurePremiumPlatform = 'Premium\nPlatform';
  static const String featurePremiumPlatformDesc =
      'Access state-of-the-art tools and pedagogical resources.';
  static const String statsLearnersCount = '50K+';
  static const String statsActiveLearners = 'Active Learners';
  static const String statsLearners = 'Learners';
  static const String statsMentorsCount = '500+';
  static const String statsExpertMentors = 'Expert Mentors';
  static const String statsMentors = 'Mentors';
  static const String statsSatisfactionRate = '98%';
  static const String statsSatisfactionLabel = 'Satisfaction Rate';
  static const String statsRateLabel = 'Rate';

  // login_form
  static const String welcomeLoggedInPrefix = 'Welcome! Logged in as ';
  static const String invalidEmailOrPassword = 'Invalid email or password';
  static const String welcomeGoogleLoginPrefix =
      'Welcome! Successfully logged in with Google as ';
  static const String welcomeMicrosoftLoginPrefix =
      'Welcome! Successfully logged in with Microsoft as ';
  static const String welcomeAppleLoginPrefix =
      'Welcome! Successfully logged in with Apple as ';
  static const String emailUsernameLabel = 'Email / Username';
  static const String emailPlaceholder = 'john@gmail.com';
  static const String passwordLabel = 'Password';
  static const String passwordPlaceholder = '••••••••';
  static const String signInSubtitle = 'Sign in to continue to NexScholars';
  static const String orLoginWithCredentials = 'or login with credentials';
  static const String isRequiredSuffix = ' is required';
  static const String enterValidEmail = 'Enter valid email';
  static const String forgotPassword = 'Forgot Password?';
  static const String keepMeLoggedIn = 'Keep me logged in';
  static const String btnLogin = 'LOGIN';
  static const String dontHaveAccountPrefix = "Don't have an account? ";
  static const String register = 'Register';
  static const String continueWithGoogle = 'Continue with Google';
  static const String continueWithMicrosoft = 'Continue with Microsoft';
  static const String continueWithApple = 'Continue with Apple';
  static const String signInWithPrefix = 'Sign in with ';
  static const String toContinueToNexScholars = 'to continue to NexScholars';
  static const String useAnotherAccount = 'Use another account';
  static const String socialDisclaimerPrefix = 'To continue, ';
  static const String socialDisclaimerSuffix =
      ' will share your name, email address, language preference, and profile picture with NexScholars. Before using this app, you can review our Privacy Policy and Terms of Service.';
  static const String questionsTitle = 'Questions';
  static const String questionDetailTitle = 'Question Detail';
  static const String metadataTab = 'METADATA';
  static const String previewTab = 'PREVIEW';
  static const String submissionInfo = 'SUBMISSION INFO';
  static const String taggedRegions = 'TAGGED REGIONS';
  static const String renderedOutput = 'RENDERED OUTPUT';
  static const String options = 'OPTIONS';
  static const String submissionId = 'Submission ID';
  static const String noTaggingDataAvailable =
      'No tagging data available for review.';
}
