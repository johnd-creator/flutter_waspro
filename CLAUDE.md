# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**waspro_m** is a Flutter mobile application for waste management and FABA (Fly Ash/Bottom Ash) operations. It serves field operators and supervisors who need to create, submit, and approve operational records on mobile devices instead of using the web-based Inertia admin panel.

- **Target Users**: Operators (field input) and Supervisors (approvers)
- **Target Platform**: Android (primary), iOS, web
- **Architecture**: Online-first, permission-driven UI, mobile-first UX
- **Backend**: Laravel REST API at `/api/v1` with bearer token auth
- **Multi-tenancy**: Tenant-aware via user context (not client-side)

## Development Commands

### Dependencies
```bash
flutter pub get              # Install dependencies after pubspec.yaml changes
flutter pub outdated         # Check for dependency updates
flutter pub upgrade --major-versions  # Upgrade dependencies
```

### Running & Building
```bash
flutter run                  # Run on connected device/emulator
flutter run -d chrome        # Run on web (Chrome)
flutter run -d macos         # Run on macOS
flutter build apk            # Build Android release APK
flutter build ios            # Build iOS release
flutter build web            # Build web release
```

### Code Quality
```bash
flutter analyze              # Run static analysis (uses analysis_options.yaml)
dart format .                # Format all Dart code
flutter test                 # Run all tests
```

## Backend API Contract

The app consumes a Laravel backend API at `/api/v1`. Full API documentation is in `flutter_api.md`.

### Authentication
- **Method**: Bearer token (not session-based like web)
- **Endpoints**: `POST /api/v1/auth/login`, `POST /api/v1/auth/logout`, `GET /api/v1/auth/me`
- **Token Storage**: Must use secure storage (e.g., `flutter_secure_storage`)
- **Headers**: `Authorization: Bearer {token}`, `Accept: application/json`

### Response Envelope
All API responses follow this envelope structure:
```json
{
  "success": true/false,
  "message": "Human-readable message",
  "data": {},      // Primary data payload
  "meta": {}       // Pagination, filters, server_time
}
```

Error responses include:
```json
{
  "success": false,
  "message": "Error description",
  "error_code": "VALIDATION_ERROR|FORBIDDEN|NOT_FOUND|UNAUTHENTICATED|CONFLICT",
  "errors": {}     // Field-level validation errors
}
```

### Key API Endpoints
- **Bootstrap**: `GET /api/v1/me`, `GET /api/v1/dashboard`, `GET /api/v1/lookups`
- **Waste Records**: `/api/v1/waste-records` (CRUD + submit/approve/reject)
- **Transportations**: `/api/v1/transportations` (CRUD + dispatch/deliver/cancel)
- **FABA**: `/api/v1/faba/production`, `/api/v1/faba/utilization`, `/api/v1/faba/adjustments`
- **FABA Recaps**: `/api/v1/faba/recaps/*`, `/api/v1/faba/approvals/*`
- **Profile**: `PATCH /api/v1/profile`, `PUT /api/v1/profile/password`

### Permission-Driven UI
- Backend sends `permissions[]` array (e.g., `waste_records.create`, `waste_records.approve`)
- Backend sends `allowed_actions[]` in resource responses
- UI must check permissions/allowed_actions before showing buttons/actions
- Do NOT hardcode role-based logic (operator vs supervisor)

### Tenant Resolution
- Client sends token → backend resolves user → resolves organization → sets schema
- Never send `schema_name` from client
- Cross-tenant resources return 404

## App Architecture

### Directory Structure (Planned)
```
lib/
├── main.dart                 # App entry point
├── core/                     # Core utilities
│   ├── api/                  # API client, interceptors, repositories
│   ├── auth/                 # Auth service, token storage
│   ├── permissions/          # Permission checker
│   └── models/               # Shared data models
├── features/                 # Feature modules
│   ├── auth/                 # Login, logout
│   ├── dashboard/            # Home dashboard
│   ├── waste_records/        # Waste record CRUD + workflow
│   ├── transportations/      # Transportation CRUD + workflow
│   ├── faba/                 # FABA modules
│   ├── approvals/            # Approval queue
│   └── profile/              # User profile
└── shared/                   # Shared widgets, themes, utils
```

### State Management
State management approach has not been decided yet. Options:
- Provider (simple, recommended for small-medium apps)
- Riverpod (modern, type-safe)
- Bloc (enterprise, more boilerplate)

### Navigation
Planned bottom navigation for main modules:
- Dashboard
- Waste Records
- FABA
- Approvals
- Profile

## Key Design Principles

### Online-First
- All primary actions require network connection
- Lightweight caching allowed: user profile, permissions, dashboard summary
- No offline write queue in Phase 1

### Mobile-First UX
- Minimize input fields and context switching
- Clear CTAs and status indicators
- Fast list views with pull-to-refresh
- Simple detail screens

### Error Handling
- 401 Unauthorized → Force logout and re-login
- 403 Forbidden → Show permission denied message
- 404 Not Found → Resource not available or tenant mismatch
- 422 Validation Error → Show field-level errors
- Handle network timeouts gracefully

## Phase 1 Scope

From `flutter_prd.md`, Phase 1 includes:
1. Authentication (login/logout/token management)
2. Bootstrap (load user/org/role/permissions)
3. Dashboard (summary stats, pending approvals)
4. Waste Records (list/detail/create/edit/submit/approve)
5. Transportations (list/detail/create/dispatch/deliver/cancel)
6. Profile (view/edit/change password)

Out of scope for Phase 1:
- Organizations/users/roles management
- Reporting/export
- Offline queue
- Full web admin parity

## Testing

- Place tests in `test/` with `_test.dart` suffix
- Use `flutter_test` for unit and widget tests
- Run `flutter test` before committing
- Focus on testing UI states, user flows, and edge cases

## Security Notes

- Use `flutter_secure_storage` for token storage (not shared_preferences)
- Never hardcode API credentials or tokens
- Keep secrets out of source code
- Validate all user input
- Handle token expiry gracefully

## References

- **Product Requirements**: `flutter_prd.md`
- **API Documentation**: `flutter_api.md`
- **Agent Guidelines**: `AGENTS.md`
