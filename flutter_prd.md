# Flutter Mobile PRD

## Summary

Dokumen ini menjadi arahan produk untuk pengembangan Flutter app yang memakai backend Laravel ini.

Fokus fase pertama:

- pengguna `operator` dan `supervisor`
- domain `Waste Management` + `FABA`
- online-first
- admin/backoffice tetap di web

## Product Goal

Menyediakan aplikasi mobile untuk operasional harian agar user lapangan dan approver tidak perlu memakai UI web Inertia untuk pekerjaan inti.

Masalah yang diselesaikan:

- input operasional masih browser-centric
- approval dan monitoring operasional belum mobile-first
- pengalaman penggunaan di lapangan kurang efisien pada perangkat mobile

## Target Users

### Operator

Kebutuhan utama:

- login cepat
- melihat dashboard ringkas
- membuat dan mengedit draft
- submit waste record dan transportation
- membuat transaksi FABA
- melihat status item yang pernah dibuat

### Supervisor

Kebutuhan utama:

- memantau pending items
- review detail record
- approve/reject/reopen flow sesuai permission
- melihat ringkasan dashboard dan recap

### Out of Scope Users

- super admin untuk operasional admin panel penuh
- admin organisasi untuk users/roles/organizations management

## Phase 1 Scope

### 1. Authentication

Must-have:

- login
- logout
- restore session/token
- handle expired token

Phase 1 belum wajib:

- forgot password native flow lengkap
- 2FA mobile management penuh

### 2. App Bootstrap

Setelah login, app harus memuat:

- profil user
- organisasi aktif
- role
- permission list
- shortcut module yang diizinkan

### 3. Dashboard

Dashboard mobile menampilkan:

- nama organisasi
- role user
- pending approvals
- jumlah draft / submitted / approved item penting
- ringkasan waste operations
- ringkasan FABA operations

Dashboard harus ringan dan cepat dibuka.

### 4. Waste Records

Fitur:

- list records
- filter dasar
- detail record
- create record
- edit draft atau rejected sesuai permission
- submit
- approve
- reject

Acceptance:

- operator hanya melihat action yang diizinkan
- supervisor dapat review cepat dari mobile

### 5. Transportations

Fitur:

- list transportation
- detail
- create
- edit
- delete sesuai status/permission
- dispatch
- deliver
- cancel

### 6. FABA

Fitur:

- production list/detail/create/edit/delete
- utilization list/detail/create/edit/delete
- adjustment list/detail/create/edit/delete
- recap summary yang dibutuhkan untuk operasional
- monthly approval workflow

### 7. Approvals

Supervisor harus bisa:

- melihat antrean approval
- membuka detail konteks
- approve
- reject dengan alasan bila backend mewajibkan
- reopen bila permission tersedia

### 8. Profile

Fitur minimum:

- lihat profil
- ubah profil dasar
- ubah password
- logout

## Explicitly Out of Scope

- organizations management
- users management
- roles and permissions management
- seluruh reporting export phase-one
- offline write queue
- full parity dengan web admin panel

## UX Principles

### Online-first

Semua aksi utama diasumsikan memerlukan koneksi.

Yang boleh di-cache ringan:

- current user
- organization summary
- permissions
- dashboard terakhir
- list terakhir yang baru dibuka

### Permission-driven UI

Flutter tidak boleh hardcode role logic.

UI harus membaca:

- permission slugs
- allowed actions per resource

### Mobile-first Flow

Setiap layar harus meminimalkan input dan context switching.

Prinsip desain:

- list cepat
- detail ringkas
- CTA utama jelas
- status dan next action mudah dipahami

## Information Architecture

Navigasi fase pertama:

1. Login
2. Dashboard
3. Waste Records
4. Transportations
5. FABA
6. Approvals
7. Profile

Saran bottom navigation:

- Dashboard
- Waste
- FABA
- Approvals
- Profile

## Functional Requirements

### Authentication

- User dapat login dengan email dan password.
- App menyimpan token secara aman.
- App otomatis logout bila token invalid dan tidak bisa diperbarui.

### Lists

- Setiap modul punya list screen dengan loading, empty state, error state.
- List mendukung refresh.
- Pagination/infinite scroll boleh diterapkan setelah API stabil.

### Detail and Actions

- Setiap entity operasional punya detail screen.
- Tombol aksi hanya tampil jika diizinkan backend.
- Setelah aksi berhasil, UI harus sinkron dengan state terbaru dari server.

### Validation

- Error validasi backend tampil per field.
- Error umum tampil jelas tanpa membocorkan detail teknis.

## Non-Functional Requirements

- Android menjadi target utama phase-one.
- Secure storage wajib untuk token.
- App harus tetap usable di koneksi tidak stabil.
- Semua approval dan status final tetap server-authoritative.
- Logging error client perlu disiapkan minimal untuk debugging release.

## Success Metrics

Indikator awal keberhasilan:

- operator dapat membuat dan submit record dari mobile tanpa fallback ke web
- supervisor dapat menyelesaikan approval utama dari mobile
- waktu akses dashboard dan list operasional cukup cepat di koneksi normal
- permission mismatch antara web dan mobile tidak terjadi

## Delivery Recommendation

### Release 1

- auth
- bootstrap
- dashboard
- waste records
- transportations
- profile

### Release 2

- FABA production/utilization/adjustments
- FABA approvals
- recap summary yang lebih lengkap

### Release 3

- notification support
- caching yang lebih matang
- export/report interaction bila benar-benar diperlukan di mobile

## Backend Dependencies

Flutter phase-one bergantung pada backend menyediakan:

- `/api/v1`
- token auth
- tenant-aware API middleware
- permission payload
- standardized validation and error responses
- resource payload yang stabil

## Open Product Assumptions

- Satu user hanya bekerja pada satu organisasi aktif per session mobile.
- Pengguna phase-one tidak membutuhkan pengelolaan admin/backoffice dari mobile.
- Online-first cukup untuk kebutuhan awal dan belum perlu offline queue.
- Waste Management dan FABA adalah prioritas lebih tinggi daripada modul admin.
