# Master Plan - Waspro Mobile App Development

## Context

Dokumen ini adalah rencana pengembangan aplikasi mobile waspro dengan pendekatan **Offline-First Full**. Aplikasi harus dapat digunakan sepenuhnya tanpa koneksi internet, dengan mekanisme sync otomatis ketika koneksi tersedia kembali.

**Scope Awal (Release 1):**
- Authentication (login/logout/token management)
- Dashboard (summary stats, pending approvals)
- Waste Records (CRUD + workflow offline)
- Transportations (CRUD + workflow offline)
- Profile (view/edit/change password)

**Backend API:** Laravel REST API di `/api/v1` dengan bearer token authentication
**Database:** SQLite local untuk offline storage
**Sync Strategy:** Background sync dengan conflict resolution

---

## PHASE 1: Foundation & Project Setup ✅ COMPLETED

_**Status:** COMPLETED - See `PHASE1_COMPLETED.md` for details_

### 1.1 Dependencies Installation ✅
**File:** `pubspec.yaml`

Install packages untuk:
- **State Management:** `flutter_riverpod` (modern, type-safe, codegen support)
- **HTTP Client:** `dio` (interceptor support, retry logic)
- **Local Storage:** `drift` (SQLite, reactive queries, migration support)
- **Secure Storage:** `flutter_secure_storage` (token storage)
- **Connectivity:** `connectivity_plus` (network detection)
- **Background Sync:** `workmanager` (scheduled sync tasks)
- **JSON Serialization:** `freezed` + `json_serializable` (immutable models)
- **Navigation:** `go_router` (type-safe routing, deep linking)
- **UI Components:** `flutter_screenutil` (responsive sizing), `cached_network_image`
- **Utils:** `intl` (date formatting), `uuid` (UUID generation)

### 1.2 Project Structure Setup
**Files:** Directory structure di `lib/`

Buat struktur direktori:
```
lib/
├── main.dart
├── core/
│   ├── constants/
│   │   ├── api_constants.dart
│   │   ├── app_constants.dart
│   │   └── storage_constants.dart
│   ├── config/
│   │   ├── router_config.dart
│   │   └── theme_config.dart
│   ├── error/
│   │   ├── exceptions.dart
│   │   └── failures.dart
│   ├── network/
│   │   ├── api_client.dart
│   │   ├── interceptors/
│   │   │   ├── auth_interceptor.dart
│   │   │   ├── error_interceptor.dart
│   │   │   └── logging_interceptor.dart
│   │   └── network_info.dart
│   ├── storage/
│   │   ├── secure_storage_service.dart
│   │   ├── local_database.dart
│   │   └── dao/
│   ├── auth/
│   │   ├── domain/
│   │   ├── infrastructure/
│   │   └── presentation/
│   └── utils/
│       ├── date_utils.dart
│       └── validation_utils.dart
├── features/
│   ├── dashboard/
│   ├── waste_records/
│   ├── transportations/
│   ├── profile/
│   └── sync/
├── shared/
│   ├── widgets/
│   ├── models/
│   └── services/
└── l10n/
```

### 1.3 Core Configuration Files
**Files:** Multiple files in `lib/core/config/`

- Setup API constants (base URL, endpoints, timeouts)
- Setup app theme (colors, typography)
- Setup router configuration
- Setup environment configuration (dev/prod URLs)

---

## PHASE 2: Core Infrastructure ✅ 90% COMPLETE

_Status: Substantially complete with minor fixes pending. See PHASE2_COMPLETED.md for details._

### 2.1 Data Layer Setup ✅ COMPLETE
**Files:** `lib/core/storage/` and `lib/shared/models/`

**Sub-phase 2.1.1: Database Schema Design**
Buat Drift database schema:
```dart
// Tables:
- users (local user cache)
- organizations
- waste_records (local + synced)
- transportations (local + synced)
- waste_types
- vendors
- sync_queue (pending actions)
- sync_logs
```

**Sub-phase 2.1.2: DAO Implementation**
- Create DAOs for each table
- Implement CRUD queries
- Implement sync-specific queries (get pending items)

**Sub-phase 2.1.3: Model Classes**
- Create Freezed models for API responses
- Create Drift entities for local tables
- Create mappers between API models ↔ DB models

### 2.2 Network Layer Setup
**Files:** `lib/core/network/`

**Sub-phase 2.2.1: API Client**
- Configure Dio with base URL, timeouts
- Add auth interceptor (attach bearer token)
- Add error interceptor (handle 401, 403, 422, 404)
- Add logging interceptor (development only)
- Implement retry logic for failed requests

**Sub-phase 2.2.2: Repository Pattern**
- Create base repository class
- Implement offline-first logic:
  - Check network connectivity
  - If online: fetch from API → update local DB
  - If offline: fetch from local DB only
  - Queue write operations for sync

**Sub-phase 2.2.3: Network Info Service**
- Implement connectivity check
- Stream network status changes
- Notify subscribers when online/offline

### 2.3 Authentication Service
**Files:** `lib/core/auth/`

**Sub-phase 2.3.1: Secure Token Storage**
- Store access token securely
- Store refresh token (if available)
- Implement token retrieval/clearing

**Sub-phase 2.3.2: Auth Repository**
- Login API call
- Logout API call
- Get current user
- Token refresh logic
- Handle 401 unauthorized

**Sub-phase 2.3.3: Auth State Manager**
- Riverpod provider for auth state
- Manage logged in/out state
- Auto-restore session from stored token
- Handle token expiry

---

## PHASE 3: Sync Engine ✅ COMPLETE

_Status: 100% complete. See PHASE3_COMPLETED.md for details._

### 3.1 Sync Queue System ✅
**File:** `lib/features/sync/`

**Sub-phase 3.1.1: Sync Queue Table**
- Create sync_queue table structure:
  - id, entity_type, entity_id, action, payload, created_at, sync_attempts, last_error

**Sub-phase 3.1.2: Sync Service**
- Enqueue operations (create, update, delete)
- Process queue when online
- Mark items as synced
- Handle failed sync attempts
- Retry logic with exponential backoff

### 3.2 Conflict Resolution ✅
**File:** `lib/features/sync/conflict_resolution.dart`

- Implement strategies:
  - Server-wins for approval actions
  - Client-wins for draft updates
  - Timestamp-based for others
- Create conflict UI for user resolution (if needed)

### 3.3 Background Sync Manager ✅
**File:** `lib/features/sync/background_sync.dart`

**Sub-phase 3.3.1: Workmanager Integration**
- Setup periodic sync tasks
- Trigger sync on network change
- Handle foreground vs background sync

**Sub-phase 3.3.2: Sync Orchestrator**
- Prioritize sync queue (approvals first)
- Batch API requests when possible
- Handle partial failures
- Update UI after successful sync

---

## PHASE 4: Authentication UI ✅ COMPLETE

_Status: 100% complete. See `PHASE4_COMPLETED.md` for details._

### 4.1 Login Screen ✅
**Files:** `lib/core/auth/presentation/`

**Sub-phase 4.1.1: Login Form**
- Email input with validation
- Password input with show/hide
- Remember me option
- Login button with loading state
- Error message display

**Sub-phase 4.1.2: Login Logic**
- Call login API
- Store token securely
- Fetch user profile and permissions
- Navigate to dashboard

**Sub-phase 4.1.3: Splash Screen**
- Show app logo
- Check for existing token
- Auto-login if valid token
- Navigate to login or dashboard

### 4.2 Logout Flow
**Files:** `lib/core/auth/presentation/logout_handler.dart`

- Clear token from secure storage
- Clear local database (optional)
- Navigate to login screen
- Handle API call for logout (if online)

---

## PHASE 5: Dashboard Module ✅ COMPLETED

_Status: 100% complete. See PHASE5_COMPLETED.md for details._

### 5.1 Dashboard Data Layer
**Files:** `lib/features/dashboard/`

**Sub-phase 5.1.1: Dashboard Repository**
- Fetch dashboard stats from API
- Cache stats locally
- Calculate local-only stats (pending syncs)

**Sub-phase 5.1.2: Dashboard State**
- Riverpod state notifier
- Manage loading, loaded, error states
- Handle offline/online data display

### 5.2 Dashboard UI
**Files:** `lib/features/dashboard/presentation/`

**Sub-phase 5.2.1: Dashboard Screen**
- App bar with organization name
- Summary cards (waste records, transportations, pending approvals)
- Quick action buttons
- Sync status indicator
- Offline mode indicator

**Sub-phase 5.2.2: Refresh Logic**
- Pull-to-refresh
- Auto-refresh on resume
- Show last sync time

---

## PHASE 6: Waste Records Module ✅ COMPLETED

_Status: 100% complete. See PHASE6_COMPLETED.md for details._

### 6.1 Waste Records Data Layer
**Files:** `lib/features/waste_records/`

**Sub-phase 6.1.1: Waste Records Repository**
- Fetch from API/DB based on connectivity
- Create record (API + enqueue for sync if offline)
- Update record
- Delete record
- Submit for approval
- Approve/reject actions

**Sub-phase 6.1.2: Local Database**
- Create waste_records table
- Create indexes for queries
- Implement sync status tracking

### 6.2 Waste Records UI
**Files:** `lib/features/waste_records/presentation/`

**Sub-phase 6.2.1: Waste Records List Screen**
- List view with pagination
- Filter by status
- Search functionality
- Pull-to-refresh
- Show sync status indicator (pending/synced)
- Empty state
- Loading state
- Error state

**Sub-phase 6.2.2: Waste Record Detail Screen**
- Display all record fields
- Show approval status
- Show sync status
- Action buttons based on permissions
- Offline indicator

**Sub-phase 6.2.3: Create/Edit Waste Record Form**
- Form fields with validation
- Date picker
- Dropdowns for waste types, sources
- Quantity input
- Notes field
- Save as draft or submit
- Offline warning
- Local save confirmation

### 6.3 Waste Records Actions
**Files:** `lib/features/waste_records/presentation/actions/`

**Sub-phase 6.3.1: Submit Action**
- Validate record
- Call submit API or enqueue
- Update status locally
- Show success/error message

**Sub-phase 6.3.2: Approve/Reject Actions**
- Display confirmation dialog
- Call API or enqueue
- Update status locally
- Refresh list

---

## PHASE 7: Transportations Module ✅ COMPLETED

_Status: 100% complete. See PHASE7_COMPLETED.md for details._

### 7.1 Transportations Data Layer
**Files:** `lib/features/transportations/`

**Sub-phase 7.1.1: Transportations Repository**
- Fetch from API/DB
- Fetch options (waste records, vendors)
- Create transportation
- Update transportation
- Delete transportation
- Dispatch/deliver/cancel actions

**Sub-phase 7.1.2: Local Database**
- Create transportations table
- Create relations to waste_records
- Implement validation logic (quantity check)

### 7.2 Transportations UI
**Files:** `lib/features/transportations/presentation/`

**Sub-phase 7.2.1: Transportations List Screen**
- Similar structure to waste records list
- Show transportation status
- Show sync status

**Sub-phase 7.2.2: Transportation Detail Screen**
- Display transportation details
- Show linked waste record
- Show vendor info
- Action buttons (dispatch, deliver, cancel)

**Sub-phase 7.2.3: Create/Edit Transportation Form**
- Select waste record (from approved records)
- Select vendor
- Enter quantity (validate against available)
- Save or dispatch immediately

### 7.3 Transportation Actions
**Files:** `lib/features/transportations/presentation/actions/`

**Sub-phase 7.3.1: Dispatch Action**
- Validate data
- Call API or enqueue
- Update status locally

**Sub-phase 7.3.2: Deliver Action**
- Confirm delivery
- Call API or enqueue
- Update status locally

**Sub-phase 7.3.3: Cancel Action**
- Show confirmation
- Call API or enqueue
- Update status locally

---

## PHASE 8: Profile Module

### 8.1 Profile Data Layer
**Files:** `lib/features/profile/`

**Sub-phase 8.1.1: Profile Repository**
- Fetch user profile
- Update profile
- Change password

### 8.2 Profile UI
**Files:** `lib/features/profile/presentation/`

**Sub-phase 8.2.1: Profile Screen**
- Display user info
- Display organization info
- Display role/permissions
- Logout button

**Sub-phase 8.2.2: Edit Profile Screen**
- Edit name, email
- Save changes

**Sub-phase 8.2.3: Change Password Screen**
- Current password
- New password
- Confirm password
- Validation and save

---

## PHASE 9: Navigation & App Shell

### 9.1 Main Navigation
**Files:** `lib/core/config/router_config.dart`, `lib/shared/widgets/app_shell.dart`

**Sub-phase 9.1.1: Bottom Navigation**
- 5 tabs: Dashboard, Waste, Transportations, Approvals, Profile
- Show/hide tabs based on permissions
- Active state indicator

**Sub-phase 9.1.2: App Shell**
- Scaffold with bottom nav
- Connection status banner (offline indicator)
- Sync status indicator
- Global error snackbar handler

### 9.2 Route Configuration
**Files:** `lib/core/config/router_config.dart`

**Sub-phase 9.2.1: Go Router Setup**
- Define all routes
- Implement guards (auth required)
- Implement deep linking
- Handle redirect (unauthenticated → login)

---

## PHASE 10: Testing & Polish

### 10.1 Unit Tests
**Files:** `test/` directory

**Sub-phase 10.1.1: Repository Tests**
- Test repository methods
- Mock API responses
- Test offline behavior
- Test sync queue operations

**Sub-phase 10.1.2: State Management Tests**
- Test Riverpod providers
- Test state transitions
- Test error handling

### 10.2 Widget Tests
**Files:** `test/` directory

**Sub-phase 10.2.1: Screen Tests**
- Test login flow
- Test list screens
- Test form validations
- Test action buttons

**Sub-phase 10.2.2: Widget Tests**
- Test custom widgets
- Test loading states
- Test error states

### 10.3 Integration Tests
**Files:** `integration_test/` directory

**Sub-phase 10.3.1: End-to-End Flows**
- Complete login → dashboard → create record → sync flow
- Offline → create records → online → sync flow
- Approve/reject workflows

**Sub-phase 10.3.2: Sync Tests**
- Test sync queue processing
- Test conflict resolution
- Test background sync

### 10.4 Polish & Optimization
**Files:** Multiple

**Sub-phase 10.4.1: Performance**
- Optimize database queries
- Implement pagination
- Lazy loading for lists
- Image caching

**Sub-phase 10.4.2: UI/UX**
- Consistent styling
- Loading skeletons
- Better error messages
- Empty states
- Success animations

**Sub-phase 10.4.3: Error Handling**
- Global error handler
- User-friendly error messages
- Recovery options
- Error reporting (logging)

---

## PHASE 11: Deployment & Documentation

### 11.1 Build Configuration
**Files:** Build configuration files

**Sub-phase 11.1.1: Android Setup**
- Configure app signing
- Set up ProGuard
- Configure permissions (internet, network state)
- Set app icons and splash screens

**Sub-phase 11.1.2: iOS Setup** (if needed)
- Configure signing
- Set up Info.plist
- Configure app icons

### 11.2 Documentation
**Files:** Documentation files

**Sub-phase 11.2.1: Technical Docs**
- API integration guide
- Database schema documentation
- Sync flow documentation
- Deployment guide

**Sub-phase 11.2.2: User Docs**
- User manual
- Screenshots
- FAQ

---

## Verification & Testing Plan

### Manual Testing Checklist
- [ ] Login with valid credentials
- [ ] Login with invalid credentials
- [ ] Offline login (cached session)
- [ ] Create waste record offline
- [ ] Create waste record online
- [ ] Sync queued records when online
- [ ] Submit waste record for approval
- [ ] Approve waste record (supervisor)
- [ ] Reject waste record (supervisor)
- [ ] Create transportation offline
- [ ] Dispatch transportation offline
- [ ] Sync transportation when online
- [ ] View dashboard with offline data
- [ ] Update profile
- [ ] Change password
- [ ] Logout
- [ ] Background sync with WorkManager
- [ ] Conflict resolution
- [ ] Network state changes
- [ ] Pull-to-refresh on all lists
- [ ] Permission-based UI hiding
- [ ] Token expiry handling
- [ ] 401 error handling
- [ ] 422 validation errors

### Automated Testing
```bash
# Run unit tests
flutter test

# Run widget tests
flutter test

# Run integration tests
flutter test integration_test

# Run with coverage
flutter test --coverage
```

### Build Commands
```bash
# Development
flutter run

# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# Run tests before build
flutter test
flutter analyze
dart format .
```

---

## Notes

### Priority Order
1. **Foundation (Phase 1-2):** Must be completed first
2. **Sync Engine (Phase 3):** Critical for offline-first
3. **Auth UI (Phase 4):** Required for all other features
4. **Core Features (Phase 5-7):** Can be developed in parallel
5. **Navigation (Phase 9):** Should be done after first feature
6. **Testing (Phase 10):** Continuous throughout development

### Key Decisions
- **Riverpod** for state management (modern, testable)
- **Drift** for local database (powerful, type-safe)
- **Dio** for HTTP (interceptor support)
- **GoRouter** for navigation (type-safe, deep linking)
- **Freezed** for models (immutable, codegen)

### Risk Areas
- Sync conflict resolution (may need user input)
- Background sync reliability (platform limitations)
- Database migrations (testing required)
- Token expiry during offline operations
- Large data sync performance

### Dependencies Checklist
- [ ] Backend API is accessible and stable
- [ ] API documentation is final
- [ ] Test environment is available
- [ ] Test user accounts with different roles
- [ ] Android device/emulator for testing
- [ ] iOS device (if deploying to iOS)

---

## Next Steps

Setelah plan ini disetujui, eksekusi dimulai dari **Phase 1: Foundation & Project Setup**.

Setiap phase akan dieksekusi satu per satu, dan akan ditandai sebagai completed sebelum melanjutkan ke phase berikutnya.
