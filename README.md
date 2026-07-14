# NexFaculty Frontend

Production-ready Flutter Web frontend for the NexFaculty platform.

NexFaculty is an academic question submission, tagging, review, and validation platform where professors can upload academic questions using images or PDF files, tag structured regions, generate metadata, and submit them for review and approval workflows.

This project is built with a desktop-first architecture and follows strict modular design to support long-term maintainability, scalability, and future backend migration.

---

# Project Objective

The primary goal of this project is to deliver a stable, scalable, and production-ready frontend for:

- academic question submission workflows
- structured question tagging workflows
- metadata generation
- review and validation workflows
- approval and rejection workflows
- role-based access workflows
- final submission processing

This is not a prototype. This project must maintain enterprise-grade architecture and implementation quality.

---

# Tech Stack

## Required Platform

- Flutter Web

## Supported Browsers

- Google Chrome
- Microsoft Edge
- Mozilla Firefox
- Safari

## Supported Devices

- Desktop browsers
- Tablet browsers in desktop mode

## Restricted Devices

- Mobile devices are NOT supported for tagging workflow

Users accessing from mobile must be blocked from entering the tagging interface.

---

# Required Project Structure

```text
/contract/NexFaculty/

lib/
 └── NexFaculty/
      ├── screens/
      │    └── screen_name/
      │         ├── model/
      │         ├── view/
      │         ├── controller/
      │         └── services/
      │
      ├── widgets/
      │
      ├── services/
      │
      ├── routing/
      │
      ├── utils/
      │
      └── core/
```

---

# Architecture Rules

Strict separation must be maintained between:

- UI rendering
- State management
- Service access
- Shared contracts
- Navigation
- Validation logic

## Shared Contract Layer

Location:

```text
/contract/NexFaculty/
```

Contains only:

- enums n- constant strings
- shared identifiers
- status definitions
- shared DTO definitions

### Forbidden

- business logic
- UI logic
- screen logic

---

# Screen Modules

Every screen must follow:

```text
screen_name/
 ├── model/
 ├── view/
 ├── controller/
 └── services/
```

## model

Contains:

- request models
- response models
- screen-specific UI models
- mapping models

## view

Contains:

- UI rendering
- layouts
- screen widgets

## controller

Contains:

- screen state management
- event handling
- validation triggers
- interaction coordination

## services

Contains:

- async operations
- API/mock loading
- persistence handling
- processing operations

### Rule

All services must be asynchronous.

---

# Core Workflows

## 1. Authentication Workflow

```text
Login Screen
 ↓
Dashboard Screen

Signup Screen
 ↓
Dashboard Screen
```

---

## 2. Question Submission Workflow

```text
Dashboard
 ↓
Add New Question
 ↓
Question Category Selection
 ↓
Upload Question Source
 ↓
Uploaded Content Preview
 ↓
Question Tagging
 ↓
Final Tagged Preview
 ↓
Final Submission
```

---

## 3. Submitted Question Tracking Workflow

```text
Dashboard
 ↓
Question List
 ↓
Question Preview
```

---

## 4. Review & Validation Workflow

```text
Dashboard
 ↓
Review & Validation List
 ↓
Review Question
```

---

# Screens Included

## Authentication

- Login Screen
- Signup Screen

## Dashboard

- Professor Dashboard

## Submission Workflow

- Question Category Selection
- Upload Question Source
- Uploaded Content Preview
- Question Tagging (Most Complex)
- Final Tagged Preview

## Tracking Workflow

- Question List
- Question Preview

## Review Workflow

- Review & Validation List
- Review Question

Total: 12 Screens

---

# Most Critical Screen

# Question Tagging Screen

This is the most complex screen in the entire project.

### Critical Rules

- tagging must occur only at 100% image scale
- coordinates must be captured relative to original dimensions
- tagged regions must not overlap
- nested regions allowed only for Ignore Areas
- popup cancellation must rollback selection
- metadata must dynamically update
- option counts must be validated
- continue must remain blocked until tagging is complete

### Supported Metadata Types

- Question Area
- Option Areas
- Correct Answer Area
- Numerical Answer Area
- Solution Area
- Ignore Area

### Color Mapping

- Question → Transparent Red
- Option → Transparent Yellow
- Correct Answer → Transparent Green
- Solution → Transparent Purple
- Ignore → Separate transparent color

---

# Final Submission Processing

Triggered only after confirmation from Final Tagged Preview.

Generates:

- processed tagged images
- merged multi-page regions
- ignore-area cleaned outputs
- metadata JSON
- final payload structure

## Submission Payload Includes

- processed tagged images
- merged images
- metadata JSON
- original uploaded files
- subject
- class
- exam
- question type

## File Saver & Download System

When final submission is triggered, the frontend automatically gathers all metadata, crops, and page graphics, packages them into a ZIP archive, and downloads it to the user's system:

- **Naming Convention:** `NexFacultyDocs_[TIMESTAMP].zip` (e.g. `NexFacultyDocs_20260714_131455.zip`).
- **Web Download:** Dynamically creates a Blob link and initiates a client-side anchor element click to trigger a single ZIP download.
- **Desktop Download:** Identifies the system's `Downloads` folder and saves the compiled structure to `Downloads/NexFacultyDocs/[TIMESTAMP]/`.
- **Zip Contents:**
  - `artifacts.json`: Complete structural metadata containing normalized coordinates (`x_normalized`, `y_normalized`, `width_normalized`, `height_normalized`) and pixel-level crop coordinates.
  - `processed/page_[NUMBER].png`: Complete pages containing single-page tagged regions (converted to PNG).
  - `processed/page_[NUMBER].txt`: Complete page PNG file converted to a Base64 string.
  - `processed/[STABLE_UUID].png`: Merged multi-page crops. Segmented regions spread across multiple pages (e.g. multi-page questions) are cropped, normalized to a matching width, vertically composited/merged, and saved as a single unified PNG.
  - `processed/[STABLE_UUID].txt`: Merged PNG file converted to a Base64 string.

## Client-Side PDF Rasterization

To enable visual coordinate-based tagging of PDF documents on the web platform:

- **Web Rasterizer (`pdf_rasterizer_web.dart`):** Communicates with custom Javascript code in the browser context via `dart:js` interop (`renderPdfPageToDataUrl`).
- **Rendering Flow:** Converts PDF page buffers to high-resolution PNG data URLs at 2.0x scale, which are then decoded and rendered on the interactive tagging canvas.

## Draft & State Persistence

To prevent data loss during browser reloads or route switches:

- **Submission Draft Storage (`draft_storage_service.dart`):** Automatically persists active categories, upload files, correct answer arrays, option counts, and tagging regions to `SharedPreferences` in JSON format.
- **State Recovery:** Automatically restores the active session and draft progress during initialization.

---

# Mathematical Rendering

The project must support stable LaTeX rendering for:

- equations
- fractions
- matrices
- integrals
- superscripts
- subscripts
- symbols

This applies to:

- Question List
- Question Preview
- Review List
- Review Question

Performance must remain stable for large datasets.

---

# Role-Based Visibility

The platform supports role-based workflows.

Users may have:

- submission-only access
- review-only access
- validation-only access
- combined access

Dashboard sections and screen visibility must adapt based on permissions.

Unauthorized access must be blocked.

---

# Phase 1 Implementation Notes

Currently simulated only:

- OTP verification
- Email verification
- Third-party authentication

Real integrations are NOT required in Phase 1.

However:

UI and architecture must support future replacement with real integrations using minimal refactoring.

---

# Production Standards

Mandatory:

- production-ready code only
- scalable architecture only
- no shortcuts
- no temporary hacks
- no duplicate logic
- no unstable widget coupling
- strong validation handling
- async safety
- error handling everywhere
- refresh-safe state handling
- browser stability

Forbidden:

- fragile implementation
- tightly coupled UI logic
- business logic inside views
- business logic inside contracts
- hardcoded shortcuts

---

# Development Rules

Before implementing anything:

## Always Perform

1. codebase audit
2. architecture validation
3. requirement mapping
4. edge case analysis
5. production readiness check

Do not blindly continue previous work.

Always re-evaluate.

---

# Required Validation Areas

Must handle:

- invalid uploads
- mixed PDF + image restriction
- duplicate submission prevention
- role access leaks
- tagging overlap prevention
- popup rollback
- zoom coordinate mismatch
- stale state recovery
- refresh persistence
- async race conditions
- rejection reason enforcement
- incomplete tagging prevention
- large file stability
- browser compatibility

---

# Final Goal

The goal is NOT simply working code.

The goal is:

## Fully production-ready

## Scalable

## Stable

## Future-proof

## Enterprise-grade implementation

Every module must be reviewed with this standard.

---

# Internal Development Principle

Think like:

## Senior Production Architect

not:

## Feature Developer

Always challenge implementation quality before accepting completion.

