# NexFaculty Web Authoring Workspace — Architecture & Data Service Analysis

This document provides a comprehensive architectural analysis of the NexFaculty project. It examines how data services, local JSON mock files, and persistence mechanisms are integrated. It details the strategy for migrating to a live backend API with zero modifications to the core UI/controller layers, audits the existing hardcoded components, and offers recommendations for production readiness.

---

## 1. Architectural Overview & Separation of Concerns

The NexFaculty application implements a **Layered Clean Architecture** that decouples UI views, state management controllers, repository layers, and remote/local data services. State management is driven by **Flutter Riverpod**, which acts as the reactive binder.

```mermaid
graph TD
    subgraph UI Layer [UI Layer (Widgets & Screens)]
        QLS[QuestionListScreen]
        QCS[QuestionCategoryScreen]
        FPS[FinalPreviewScreen]
        DS[DashboardScreen]
    end

    subgraph State Management Layer [State / Controller Layer]
        SDC[SubmissionDraftController]
        QWC[QuestionWorkflowController]
        QP[questionByIdProvider]
    end

    subgraph Repository Layer [Abstraction Layer]
        QR[QuestionRepository]
    end

    subgraph Data Service Layer [Service / Data Source Layer]
        QS[QuestionService]
        QWSS[QuestionWorkflowStorageService]
        SDSS[SubmissionDraftStorageService]
    end

    subgraph External / Local Resources
        QA[questions.json (Mock Asset)]
        SP[SharedPreferences (Local Cache)]
    end

    %% Data Flow Connections
    QLS -->|Reads/Watches| QWC
    DS -->|Reads/Watches| QWC
    QCS -->|Dispatches Events| SDC
    FPS -->|Reads| SDC
    
    SDC -->|Reads/Writes Draft State| SDSS
    QWC -->|Reads/Writes Question State| QWSS
    
    QWC -->|Requests initial data| QR
    QR -->|Fetches data| QS
    
    QS -->|Loads string| QA
    QWSS -->|Reads/Writes JSON string| SP
    SDSS -->|Reads/Writes JSON string| SP
```

### Core Architecture Components

| Layer | Component / File Path | Responsibility |
| :--- | :--- | :--- |
| **Model / Entity** | `lib/nexfaculty/models/question_summary.dart`<br>`lib/nexfaculty/models/submission_draft.dart` | Defines the pure data structures (entities) and provides JSON serialization logic (`fromJson`, `toJson`). |
| **Service (Mock & Cache)** | `lib/nexfaculty/services/question_service.dart` | Handles direct retrieval of raw mock data from `assets/data/NexFaculty/questions.json` via Flutter's asset bundle. |
| | `lib/nexfaculty/services/question_workflow_storage_service.dart`<br>`lib/nexfaculty/services/submission_draft_storage_service.dart` | Manages local persistence for updated workflow states and active question drafts using `SharedPreferences`. |
| **Repository** | `lib/nexfaculty/repositories/question_repository.dart` | Serves as the domain contract wrapper. Currently forwards calls directly to `QuestionService`. |
| **State / Controller** | `lib/nexfaculty/providers/question_provider.dart` | Exposes data reactively via `AsyncNotifierProvider` (`QuestionWorkflowController`). Implements in-memory state mutations (approval, rejection) and coordinates background caching. |
| | `lib/nexfaculty/controllers/submission_draft_controller.dart` | Orchestrates the multi-step authoring workflow (storing subjects, files, and tags) and flushes the draft to local storage. |
| **Presentation / UI** | `lib/nexfaculty/screens/...` | Renders visual layouts. Listens to Riverpod providers (`questionsProvider`, `submissionDraftProvider`) and displays state. |

---

## 2. In-Depth Data Passing Analysis

Currently, the application behaves as a **hybrid mock system**: initial data is populated from a static JSON file, but state changes (such as approving or rejecting questions) are written to `SharedPreferences` to simulate real-time persistence.

### 2.1 Reading Mock Question Data
1. When a user lands on the **Dashboard** or **Question List Screen**, the UI listens to `questionsProvider` in `lib/nexfaculty/providers/question_provider.dart`:
   ```dart
   final questionsProvider = AsyncNotifierProvider<QuestionWorkflowController, List<QuestionSummary>>(
     QuestionWorkflowController.new,
   );
   ```
2. In the controller's `build()` method, the app first checks if a mutated state exists in `SharedPreferences` via `QuestionWorkflowStorageService`:
   ```dart
   final List<QuestionSummary>? stored = await storage.loadQuestions();
   if (stored != null) {
     return stored;
   }
   ```
3. If no local state is cached (e.g., first app launch), it falls back to the repository:
   ```dart
   final List<QuestionSummary> fetched = await repository.fetchQuestions();
   await storage.saveQuestions(fetched);
   return fetched;
   ```
4. The repository pulls this data from `QuestionService.fetchQuestions()` which loads the JSON asset:
   ```dart
   final String raw = await rootBundle.loadString('assets/data/NexFaculty/questions.json');
   final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
   return decoded.map((item) => QuestionSummary.fromJson(item)).toList();
   ```

### 2.2 Writing / Mutating State
* When an editor approves or rejects a question, the UI triggers a method on the provider notifier (e.g. `ref.read(questionsProvider.notifier).approveQuestion(id)`).
* The controller modifies the local list copy in memory, assigns the new `QuestionStatus`, clears or sets the rejection reasons, and triggers `_persistCurrentState()`:
  ```dart
  void _persistCurrentState() {
    final List<QuestionSummary>? items = state.valueOrNull;
    if (items == null) return;
    ref.read(questionWorkflowStorageProvider).saveQuestions(items);
  }
  ```
* This ensures that state modifications persist across hot-reloads and browser refreshes, effectively simulating a full backend cycle for demo purposes.

---

## 3. Transitioning to a Live Backend API (Zero UI-Change Migration)

Because of the decoupling provided by the **Repository Pattern** and **Riverpod State Notifiers**, migrating the application from local assets and SharedPreferences to a live REST or GraphQL API is straightforward. 

**No modifications are required in any UI screen or controller file.** The migration is fully encapsulated in the service layer.

### 3.1 Migration Strategy

1. **Keep the Interface/Models Identical**: The `QuestionSummary` data model and its attributes will remain exactly the same.
2. **Update the Service Layer (`QuestionService`)**: Rewrite the network calls using HTTP clients like `http` or `dio`.
3. **Bypass or Sync the Cache**: Decide whether the local `SharedPreferences` storage should be removed or kept as an offline-first caching layer.

### 3.2 Code Reference: Migrating `QuestionService`

Below is a detailed guide on how `lib/nexfaculty/services/question_service.dart` will be modified when moving to a live REST API:

#### Current Implementation (Mocked via Assets):
```dart
class QuestionService {
  Future<List<QuestionSummary>> fetchQuestions() async {
    final String raw = await rootBundle.loadString(
      'assets/data/NexFaculty/questions.json',
    );
    final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => QuestionSummary.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<QuestionSummary?> fetchQuestionById(String id) async {
    final items = await fetchQuestions();
    for (final item in items) {
      if (item.id == id) return item;
    }
    return null;
  }
}
```

#### Production-Ready Implementation (Live HTTP Client):
```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/question_summary.dart';

class QuestionService {
  static const String baseUrl = 'https://api.nexscholars.com/v1';
  final http.Client _client;

  QuestionService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<QuestionSummary>> fetchQuestions() async {
    final response = await _client.get(
      Uri.parse('$baseUrl/questions'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        // Add authentication headers/tokens here when authentication is connected
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> decoded = jsonDecode(response.body) as List<dynamic>;
      return decoded
          .map((item) => QuestionSummary.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load questions from backend: ${response.statusCode}');
    }
  }

  Future<QuestionSummary?> fetchQuestionById(String id) async {
    final response = await _client.get(
      Uri.parse('$baseUrl/questions/$id'),
      headers: <String, String>{
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> decoded = jsonDecode(response.body) as Map<String, dynamic>;
      return QuestionSummary.fromJson(decoded);
    } else if (response.statusCode == 404) {
      return null;
    } else {
      throw Exception('Failed to load question details: ${response.statusCode}');
    }
  }
}
```

### 3.3 Adjusting `QuestionWorkflowController`
Once the live API is active, you can modify `QuestionWorkflowController.build()` (in `lib/nexfaculty/providers/question_provider.dart`) to fetch fresh data directly from the network rather than looking at SharedPreferences, or use SharedPreferences strictly for offline support:

```dart
// To fetch directly from API (without local storage caching)
@override
Future<List<QuestionSummary>> build() async {
  final QuestionRepository repository = ref.read(questionRepositoryProvider);
  return repository.fetchQuestions(); // Fetches live database records
}
```

If mutations (e.g. `approveQuestion`) must write back to the backend immediately, you would extend `QuestionRepository` and `QuestionService` with API methods like `approveQuestion(id)` which perform a `PATCH` request. The controller will call that method and refresh the provider:

```dart
Future<void> approveQuestion(String id) async {
  state = const AsyncValue.loading();
  state = await AsyncValue.guard(() async {
    await ref.read(questionRepositoryProvider).approveQuestion(id); // API PATCH
    return ref.read(questionRepositoryProvider).fetchQuestions();   // Reload fresh list
  });
}
```

---

## 4. Audit of Hardcoded Values and Mock Implementations

To ensure that the application is fully dynamic when going into production, the following hardcoded elements and mock actions must be addressed:

### 4.1 UI Metadata Collections
* **File Location**: `lib/nexfaculty/screens/question_category/view/question_category_screen.dart`
* **Current State**: Dropdown arrays are defined as inline constants:
  ```dart
  values: const <String>['Mathematics', 'Physics', 'Chemistry', 'Biology'] // Subjects
  values: const <String>['9th Std', '10th Std', '11th Std', '12th Std']    // Classes
  values: const <String>['JEE Mains', 'NEET', 'State Board', 'Olympiad']   // Exams
  ```
* **Remediation**: These should be fetched dynamically from a configuration API endpoint (e.g. `/api/v1/metadata`) during app startup or through a dedicated configuration provider. This allows administrators to add subjects or exams on the server-side without releasing a new client-side application bundle.

### 4.2 Dashboard Statistics
* **File Location**: `lib/nexfaculty/screens/dashboard/view/dashboard_screen.dart`
* **Current State**: Total Earnings is completely hardcoded:
  ```dart
  Text(
    '₹ 12,500',
    style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
  )
  ```
* **Remediation**: An endpoint like `/api/v1/faculty/stats` should be introduced. A new Riverpod provider (e.g., `dashboardStatsProvider`) should fetch this data dynamically from the database.

### 4.3 Authentication Stub
* **File Location**: `lib/nexfaculty/screens/login/view/login_screen.dart` & `lib/nexfaculty/screens/signup/view/signup_screen.dart`
* **Current State**: Authentication forms do not execute validations or calls. Tapping "Login" or "Create Account" performs a direct GoRouter navigation step to the dashboard:
  ```dart
  onPressed: () => context.go(AppRoutePaths.dashboard) // Login Screen
  void _submit() {
    if (_formKey.currentState!.validate() && otpVerified) {
      context.go(AppRoutePaths.dashboard); // Signup Screen
    }
  }
  ```
  Additionally, OTP verification is fully simulated in the client:
  ```dart
  void _simulateOtp() {
    if (_mobileController.text.length >= 10) {
      setState(() { otpVerified = true; });
    }
  }
  ```
* **Remediation**: Define an `AuthService` class that executes HTTP POST requests (e.g. `/api/v1/auth/login` and `/api/v1/auth/otp/verify`). A JWT-based state controller must capture the returned session token and persist it in secure storage (e.g., using `flutter_secure_storage`).

### 4.4 Finalizing Submissions
* **File Location**: `lib/nexfaculty/screens/final_preview/view/final_preview_screen.dart`
* **Current State**: Tapping "Final Submit" resets the draft and returns to the dashboard without sending the processed payload anywhere:
  ```dart
  onPressed: () {
    ref.read(submissionDraftProvider.notifier).reset();
    context.go(AppRoutePaths.dashboard);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Submission payload generated.')),
    );
  }
  ```
* **Remediation**: The generated JSON payload (which wraps original file IDs, cropped images, page configurations, and LaTeX preview markup) should be submitted via a `multipart` request or a JSON endpoint (e.g. `POST /api/v1/questions/submit`) before redirecting.

---

## 5. Architectural Recommendations for Production

To make this template architecture robust, clean, and ready for enterprise-level scaling, we suggest implementing the following patterns:

### 1. Introduce Abstract Services (Interfaces)
Introduce contract classes (abstract classes) to guarantee the separation of mock and production environments. This allows switching service implementations via compile-time configurations or service registries.
```dart
abstract class IQuestionService {
  Future<List<QuestionSummary>> fetchQuestions();
  Future<QuestionSummary?> fetchQuestionById(String id);
}

// In providers:
final questionServiceProvider = Provider<IQuestionService>((ref) {
  const bool useMock = bool.fromEnvironment('USE_MOCKS', defaultValue: false);
  return useMock ? MockQuestionService() : HttpQuestionService();
});
```

### 2. Implement Network Error and State Handling
Enhance UI layouts to gracefully handle API connectivity failures, timeouts, and loading placeholders. Riverpod’s `AsyncValue` contains built-in handlers (`.when()`) that should be paired with refresh indicator triggers:
```dart
ref.watch(questionsProvider).when(
  data: (items) => RefreshIndicator(
    onRefresh: () => ref.refresh(questionsProvider.future),
    child: ListView(...),
  ),
  error: (error, stack) => ErrorPlaceholderWidget(error: error),
  loading: () => const LoadingSkeletonWidget(),
);
```

### 3. Handle File Uploads via Cloud Storage
Currently, files are loaded locally as bytes (`Uint8List`). In a production scenario:
1. Picked files should be uploaded directly to cloud storage (e.g. AWS S3, Google Cloud Storage) using pre-signed upload URLs.
2. The returned remote file URLs should then be passed to the backend API payload, rather than embedding raw file buffers.
