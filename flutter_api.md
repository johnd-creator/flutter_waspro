# Flutter API Backend Guide

## Summary

Dokumen ini mencatat kontrak backend Flutter yang sudah benar-benar tersedia di Laravel app ini per 4 April 2026.

Status saat ini:

- API mobile sudah aktif di `/api/v1`.
- Auth mobile memakai bearer token, terpisah dari Fortify `web`.
- Route mobile sudah tenant-aware lewat middleware server-side.
- CRUD utama untuk `Waste Records`, `Transportations`, `FABA Movements`, `FABA Recaps`, dan `FABA Monthly Approvals` sudah tersedia.
- Error envelope untuk `UNAUTHENTICATED`, `VALIDATION_ERROR`, dan `NOT_FOUND` sudah distandardisasi untuk endpoint `/api/*`.

Dokumen ini bukan lagi rencana awal. Ini menjadi referensi kontrak yang bisa dipakai tim Flutter saat integrasi.

## Arsitektur API

### Versioning

Semua endpoint Flutter ada di bawah:

- `/api/v1`

Perubahan breaking berikutnya harus dibuat sebagai versi baru, bukan mengubah kontrak `v1`.

### Authentication

Mobile memakai bearer token.

Header yang dipakai Flutter:

```http
Authorization: Bearer {token}
Accept: application/json
```

Karakteristik:

- Web/Inertia tetap memakai Fortify session auth.
- Mobile memakai token yang disimpan di tabel `api_tokens`.
- `auth.api` memvalidasi token, memuat `user.organization` dan `user.role.permissions`, lalu set user aktif ke request.

### Tenant Resolution

Flutter tidak pernah mengirim `schema_name`.

Tenant ditentukan dari user terautentikasi:

- token -> user
- user -> organization
- organization -> `schema_name`
- middleware `tenant.schema` melakukan switch `search_path`

Implikasi untuk Flutter:

- client cukup login sebagai user tenant yang benar
- resource tenant lain akan terlihat sebagai `404`, bukan dibuka lintas tenant

### Authorization

Permission slug adalah kontrak resmi untuk UI Flutter.

Contoh slug yang dipakai:

- `waste_records.create`
- `waste_records.approve`
- `transportation.dispatch`
- `faba_production.view`
- `faba_recaps.view`
- `faba_approvals.approve`
- `faba_opening_balance.manage`

Backend juga mengirim `allowed_actions` di banyak resource agar Flutter tidak perlu menebak dari status saja.

## Envelope Response

### Success

```json
{
  "success": true,
  "message": "Waste record berhasil dibuat.",
  "data": {},
  "meta": {}
}
```

### Error

```json
{
  "success": false,
  "message": "Anda tidak memiliki izin untuk melakukan aksi ini.",
  "error_code": "FORBIDDEN",
  "errors": {}
}
```

### Validation Error

```json
{
  "success": false,
  "message": "Data yang diberikan tidak valid.",
  "error_code": "VALIDATION_ERROR",
  "errors": {
    "date": [
      "Tanggal pencatatan wajib diisi."
    ]
  }
}
```

### Not Found

```json
{
  "success": false,
  "message": "Resource tidak ditemukan.",
  "error_code": "NOT_FOUND",
  "errors": []
}
```

### List Meta

List endpoint yang sudah dihardening mengembalikan pola:

```json
{
  "success": true,
  "data": [],
  "meta": {
    "pagination": {
      "current_page": 1,
      "per_page": 15,
      "total": 120,
      "last_page": 8
    },
    "filters": {},
    "server_time": "2026-04-04T10:00:00+07:00"
  }
}
```

## Auth And Bootstrap

### Auth Endpoints

- `POST /api/v1/auth/login`
- `POST /api/v1/auth/logout`
- `GET /api/v1/auth/me`

Contoh request login:

```json
{
  "email": "operator@example.com",
  "password": "secret",
  "device_name": "pixel-android"
}
```

Contoh respons login ringkas:

```json
{
  "success": true,
  "data": {
    "token_type": "Bearer",
    "access_token": "plain-text-token",
    "context": {
      "user": {
        "id": "uuid",
        "name": "Operator Demo",
        "email": "operator@example.com"
      },
      "organization": {
        "id": "uuid",
        "name": "TWMS Demo",
        "code": "TWMSDEMO"
      },
      "role": {
        "id": "uuid",
        "name": "Operator",
        "slug": "operator"
      },
      "permissions": [
        "waste_records.view_own",
        "waste_records.create"
      ]
    }
  }
}
```

### Bootstrap Endpoints

- `GET /api/v1/me`
- `GET /api/v1/dashboard`
- `GET /api/v1/lookups`

Tujuan:

- `me`: context user aktif untuk app shell
- `dashboard`: summary umum mobile
- `lookups`: lookup gabungan awal untuk form mobile

## Profile

- `GET /api/v1/profile`
- `PATCH /api/v1/profile`
- `PUT /api/v1/profile/password`

Sudah tersedia untuk profile update dasar dan change password. Flow reset password mobile dan 2FA belum ditambahkan.

## Waste Records API

Endpoint:

- `GET /api/v1/waste-records`
- `POST /api/v1/waste-records`
- `GET /api/v1/waste-records/{id}`
- `PUT /api/v1/waste-records/{id}`
- `DELETE /api/v1/waste-records/{id}`
- `GET /api/v1/waste-records/pending-approval`
- `POST /api/v1/waste-records/{id}/submit`
- `POST /api/v1/waste-records/{id}/approve`
- `POST /api/v1/waste-records/{id}/reject`
- `POST /api/v1/waste-records/{id}/return-to-draft`

Query params list:

- `status`
- `search`
- `per_page`

Resource utama yang dikirim:

- `id`
- `record_number`
- `date`
- `status`
- `quantity`
- `unit`
- `source`
- `description`
- `notes`
- `waste_type`
- `created_by`
- `submitted_by`
- `approved_by`
- `allowed_actions`

Aturan mobile yang sudah dijaga:

- operator hanya bisa lihat record miliknya bila hanya punya `view_own`
- submit hanya untuk creator
- approve dan reject butuh permission approval
- edit dan delete dibatasi status editable

## Transportations API

Endpoint:

- `GET /api/v1/transportations`
- `GET /api/v1/transportations/options`
- `POST /api/v1/transportations`
- `GET /api/v1/transportations/{id}`
- `PUT /api/v1/transportations/{id}`
- `DELETE /api/v1/transportations/{id}`
- `POST /api/v1/transportations/{id}/dispatch`
- `POST /api/v1/transportations/{id}/deliver`
- `POST /api/v1/transportations/{id}/cancel`

Query params list:

- `status`
- `search`
- `per_page`

Catatan kontrak:

- `options` dipakai Flutter untuk form create
- `options.waste_records` hanya berisi approved waste record yang masih punya sisa quantity
- payload transportation mengandung `waste_record`, `vendor`, dan `allowed_actions`

Aturan server:

- quantity tidak boleh melebihi sisa quantity waste record
- state transition dijaga server-side
- operator vs supervisor tetap permission-aware

## FABA Options And Movements API

Lookup:

- `GET /api/v1/faba/options`

### Production

- `GET /api/v1/faba/production`
- `POST /api/v1/faba/production`
- `GET /api/v1/faba/production/{id}`
- `PUT /api/v1/faba/production/{id}`
- `DELETE /api/v1/faba/production/{id}`

Query params:

- `material_type`
- `movement_type`
- `year`
- `month`
- `per_page`

### Utilization

- `GET /api/v1/faba/utilization`
- `POST /api/v1/faba/utilization`
- `GET /api/v1/faba/utilization/{id}`
- `PUT /api/v1/faba/utilization/{id}`
- `DELETE /api/v1/faba/utilization/{id}`

Query params:

- `material_type`
- `movement_type`
- `year`
- `month`
- `per_page`

### Adjustments

- `GET /api/v1/faba/adjustments`
- `POST /api/v1/faba/adjustments`
- `GET /api/v1/faba/adjustments/{id}`
- `PUT /api/v1/faba/adjustments/{id}`
- `DELETE /api/v1/faba/adjustments/{id}`

Query params:

- `material_type`
- `movement_type`
- `year`
- `month`
- `per_page`

Kontrak umum resource movement:

- `id`
- `display_number`
- `transaction_date`
- `material_type`
- `movement_type`
- `quantity`
- `unit`
- `period_year`
- `period_month`
- `period_label`
- `approval_status`
- `allowed_actions`

Aturan server yang sudah aktif:

- period lock via monthly approval
- adjustment out menolak stok tidak cukup
- audit log tetap ditulis
- payload sudah cukup untuk operator mobile tanpa harus baca halaman web

## FABA Recaps API

Endpoint:

- `GET /api/v1/faba/dashboard`
- `GET /api/v1/faba/recaps/monthly`
- `GET /api/v1/faba/recaps/yearly`
- `GET /api/v1/faba/recaps/vendors`
- `GET /api/v1/faba/recaps/balance`
- `GET /api/v1/faba/recaps/stock-card`
- `POST /api/v1/faba/recaps/opening-balance`

Query params yang relevan:

- `year`
- `month`
- `vendor_id`
- `material_type`

Payload penting:

- monthly detail recap
- `available_periods`
- `approval`
- `resolved_from_latest_period`
- `filters`
- current balance
- yearly recap
- stock card rows + summary

Opening balance:

- endpoint `POST /recaps/opening-balance` butuh permission `faba_opening_balance.manage`
- dipakai untuk set saldo awal per material per periode

## FABA Monthly Approvals API

Endpoint:

- `GET /api/v1/faba/approvals`
- `GET /api/v1/faba/approvals/history`
- `GET /api/v1/faba/approvals/{year}/{month}`
- `POST /api/v1/faba/approvals/submit`
- `POST /api/v1/faba/approvals/{year}/{month}/approve`
- `POST /api/v1/faba/approvals/{year}/{month}/reject`
- `POST /api/v1/faba/approvals/{year}/{month}/reopen`

Payload review period:

- `approval`
- `recap`
- `snapshot`
- `vendor_breakdown`
- `internal_destination_breakdown`
- `purpose_breakdown`
- `movements`
- `audit_logs`

Kontrak `approval` memuat:

- `status`
- `operational_status`
- `rejection_note`
- `submitted_at`
- `approved_at`
- `rejected_at`
- `can_submit`
- `can_approve`
- `can_reject`
- `can_reopen`
- `allowed_actions`

Catatan penting:

- saat tenant berbeda, review resource akan jatuh ke `404`
- `allowed_actions` harus dipakai Flutter untuk tombol submit, approve, reject, reopen

## Error Codes Yang Sudah Dipakai

- `UNAUTHENTICATED`
- `FORBIDDEN`
- `VALIDATION_ERROR`
- `NOT_FOUND`
- `CONFLICT`

`TENANT_NOT_FOUND` dan `TENANT_SCHEMA_NOT_READY` belum distandardisasi sebagai kode terpisah di layer API mobile saat ini.

## Test Coverage Yang Sudah Ada

Feature tests yang sudah membuktikan kontrak mobile:

- [`tests/Feature/Api/MobileAuthTest.php`](/home/john-d/Videos/was-pro/tests/Feature/Api/MobileAuthTest.php)
- [`tests/Feature/Api/WasteRecordsApiTest.php`](/home/john-d/Videos/was-pro/tests/Feature/Api/WasteRecordsApiTest.php)
- [`tests/Feature/Api/WasteTransportationsApiTest.php`](/home/john-d/Videos/was-pro/tests/Feature/Api/WasteTransportationsApiTest.php)
- [`tests/Feature/Api/FabaMovementsApiTest.php`](/home/john-d/Videos/was-pro/tests/Feature/Api/FabaMovementsApiTest.php)
- [`tests/Feature/Api/FabaRecapsAndApprovalsApiTest.php`](/home/john-d/Videos/was-pro/tests/Feature/Api/FabaRecapsAndApprovalsApiTest.php)
- [`tests/Feature/Api/MobileApiContractTest.php`](/home/john-d/Videos/was-pro/tests/Feature/Api/MobileApiContractTest.php)

## Deferred / Belum Ada

Belum tersedia saat ini:

- password reset mobile flow
- 2FA mobile API
- device/session management
- push notification API
- report export mobile API
- offline sync API

## Integration Notes For Flutter

Saran konsumsi di Flutter:

- buat satu `ApiClient` dengan bearer token interceptor
- treat `401` sebagai session-expired dan force relogin
- treat `403` sebagai permission denial
- treat `404` sebagai resource tidak tersedia atau tenant mismatch
- gunakan `allowed_actions` untuk visibility tombol
- gunakan `permissions` dari auth/bootstrap untuk menu gating

Urutan bootstrap yang disarankan:

1. `POST /api/v1/auth/login`
2. simpan bearer token
3. `GET /api/v1/auth/me`
4. `GET /api/v1/me`
5. `GET /api/v1/lookups`
6. load modul sesuai permission user
