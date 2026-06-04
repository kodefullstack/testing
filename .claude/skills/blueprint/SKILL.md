---
name: blueprint
description: Aktivasi skill ini ketika user ingin merancang blueprint teknis dari sebuah PRD. Gunakan ketika user menyebut "/blueprint", "rancang blueprint", "breakdown prd", atau memberikan input format {feature}.
---

# Skill: Blueprint

Skill ini **membaca** PRD di `docs/prd/{feature}.md` dan **menulis** blueprint teknis di `docs/blueprint/{feature}.md`.

Blueprint adalah jembatan antara PRD (kebutuhan produk) dan layer implementasi clean architecture. Outputnya dipakai langsung oleh Lead Architect untuk mendelegasikan ke agent implementasi.

## Validasi Input

Input wajib dalam format `{feature}` (satu kata feature, contoh: `auth`, `profile`, `theme`). Jika salah, tolak dan minta ulang.

## Langkah Eksekusi

1. **Cek PRD** — baca `docs/prd/{feature}.md`. Jika file **tidak ada**, hentikan dan minta user jalankan `/prd {feature}` dulu.
2. **Cek wireframe PRD** — pastikan bagian "Wireframe UI per Alur" ada di `docs/prd/{feature}.md`. Jika **tidak ada**, hentikan dan minta user lengkapi/approve PRD (`/prd {feature}`) dulu. Blueprint **mengasumsikan** wireframe PRD sudah disetujui user.
3. **Pastikan folder** — buat folder `docs/blueprint/` jika belum ada.
4. **Rancang blueprint** — terjemahkan PRD jadi spesifikasi teknis sesuai struktur wajib di bawah.
5. **Tulis** hasil ke `docs/blueprint/{feature}.md`.

## Aturan Penting

- **Hanya spesifikasi/kontrak**, JANGAN tulis kode implementasi Dart. Method signature & mapping cukup ditulis sebagai deskripsi/pseudo-signature.
- Selalu pecah feature ke `{feature}.{subfeature}` agar bisa langsung dipakai agent implementasi.
- Setiap subfeature harus konsisten lintas layer (domain → data → presentation).
- Endpoint HTTP wajib sebut method + path.
- Setiap subfeature wajib menyatakan Sumber Data (`HTTP_INTERNAL`/`HTTP_EXTERNAL`/`LOCAL_DB`/`FILE`/`HYBRID`). Endpoint hanya untuk sumber HTTP; `LOCAL_DB` pakai skema tabel, `FILE` pakai path+format.
- Wireframe UI didefinisikan di PRD (bukan di blueprint). Blueprint hanya memetakan halaman wireframe PRD ke subfeature/bloc/page. Pastikan wireframe PRD sudah disetujui user sebelum eksekusi agent implementasi.
- Jika feature butuh package eksternal (mis. `image_picker`, `pdf`, `printing`), cantumkan di bagian Dependency blueprint dan delegasikan ke agent `deps` SEBELUM scaffold/implementasi.

## Struktur Blueprint Wajib

File `docs/blueprint/{feature}.md` harus berisi bagian berikut, urut:

### 1. Ringkasan
Ringkasan singkat tujuan feature, diambil dari PRD.

### 2. Daftar Subfeature
Tabel pemecahan feature ke subfeature.

| Subfeature | Deskripsi |
|---|---|
| {feature}.{subfeature} | ... |

### 3. Domain
Per subfeature:
- **Entity** — nama entity + daftar field beserta tipe.
- **Repository abstract** — daftar method signature (nama method, parameter, return type).
- **Usecases** — daftar usecase (nama + input/output).

Format:
```
#### {feature}.{subfeature}
- Entity: {Subfeature}Entity { id: String, name: String, ... }
- Repository: {Subfeature}Repository
  - getX(params) -> Either<Failure, {Subfeature}Entity>
- Usecases:
  - {Subfeature}{Aksi}Usecase: input {...} -> output {...}
```

### 4. Data
Per subfeature:
- **Sumber Data** (WAJIB) — salah satu: `HTTP_INTERNAL`, `HTTP_EXTERNAL`, `LOCAL_DB`, `FILE`, atau `HYBRID`.
- **Model** — mapping data ↔ entity (field sumber ↔ field entity).
- **Datasource** — isi tergantung Sumber Data (lihat aturan turunan).
- **Repository impl** — ringkas: datasource apa yang dipanggil, error handling.

Aturan turunan per Sumber Data:
- `HTTP_INTERNAL` / `HTTP_EXTERNAL` → Datasource tulis endpoint (HTTP method + path). Impl pakai Dio.
- `LOCAL_DB` → JANGAN tulis endpoint. Sebagai gantinya tulis: nama tabel sqflite, skema kolom (`nama:tipe`), dan daftar operasi (query/insert/update/delete). Datasource impl pakai `callLocal()` + `Database` (bukan Dio).
- `FILE` → tulis: path/lokasi file, format (json/pdf/image), dan operasi (read/write). Datasource impl pakai `callFile()`.
- `HYBRID` → sebutkan kombinasinya (mis. ambil dari API lalu cache ke LOCAL_DB).

Format (varian HTTP):
```
#### {feature}.{subfeature}
- Sumber Data: HTTP_INTERNAL
- Model: {Subfeature}Model (extends {Subfeature}Entity)
  - JSON "user_id" <-> id
- Datasource: {Subfeature}Datasource
  - getX() -> GET /api/v1/{path}
  - postX(body) -> POST /api/v1/{path}
- Repository impl: panggil datasource, bungkus ke Either<Failure, _>
```

Format (varian LOCAL_DB):
```
#### {feature}.{subfeature}
- Sumber Data: LOCAL_DB
- Model: {Subfeature}Model (extends {Subfeature}Entity)
  - kolom "user_id" <-> id
- Datasource: {Subfeature}Datasource (pakai callLocal + Database)
  - Tabel: {table} (id INTEGER PK, name TEXT, created_at INTEGER)
  - getX() -> SELECT ... ; saveX(model) -> INSERT ...
- Repository impl: panggil datasource, bungkus ke Either<Failure, _>
```

### 5. Referensi Wireframe (dari PRD)

Wireframe UI per alur **sudah didefinisikan** di `docs/prd/{feature}.md` bagian "Wireframe UI per Alur" dan **harus sudah disetujui user** sebelum blueprint dipakai untuk implementasi. Blueprint **TIDAK** menggambar ulang wireframe ASCII.

Tugas di bagian ini **hanya**: buat tabel pemetaan halaman wireframe → subfeature → bloc/page.

```
| Halaman (wireframe PRD) | Subfeature | Bloc | Page/Widget |
|---|---|---|---|
| Home | expense.dashboard | DashboardBloc | DashboardPage |
| Tambah | expense.add | AddExpenseBloc | AddExpensePage |
```

Jika bagian "Wireframe UI per Alur" di PRD belum ada atau belum disetujui, ingatkan user untuk menjalankan/approve `/prd {feature}` dulu.

### 6. Presentation
Per subfeature:
- **Bloc** — daftar events + daftar states.
- **Pages/widget utama** — halaman & widget penting.

Format:
```
#### {feature}.{subfeature}
- Bloc: {Subfeature}Bloc
  - Events: {Subfeature}Requested, {Subfeature}Submitted
  - States: {Subfeature}Initial, {Subfeature}Loading, {Subfeature}Success, {Subfeature}Failure
- Pages: {Subfeature}Page (+ widget utama)
```

### 7. Wiring
Yang perlu didaftarkan:
- **Injector (GetIt)** — datasource, repository, usecase(s), bloc per subfeature.
  - Catatan Sumber Data: jika subfeature `LOCAL_DB`, injector daftarkan instance `Database` (sqflite) bukan Dio; jika `FILE`, datasource mungkin tak perlu Dio.
- **Route** — daftar route baru + path.

### 8. Urutan Eksekusi Agent
Daftar perintah Agent berurutan yang siap dieksekusi Lead Architect. Satu blok per subfeature, urut sesuai dependensi.

```
0. Agent({ subagent_type: "deps",         prompt: "{feature}" })  // hanya jika ada Dependency baru di blueprint; skip bila tidak ada
1. Agent({ subagent_type: "scaffold",     prompt: "{feature}.{subfeature}" })
2. Agent({ subagent_type: "domain",       prompt: "{feature}.{subfeature}" })
3. Agent({ subagent_type: "data",         prompt: "{feature}.{subfeature}" })
4. Agent({ subagent_type: "presentation", prompt: "{feature}.{subfeature}" })
5. Agent({ subagent_type: "injector",     prompt: "{feature}.{subfeature}" })
6. Agent({ subagent_type: "route",        prompt: "{feature}.{subfeature}" })
7. Agent({ subagent_type: "test",         prompt: "{feature}.{subfeature}" })
```

## Output

Setelah menulis `docs/blueprint/{feature}.md`, laporkan ringkas: path file + jumlah subfeature + jumlah halaman wireframe PRD yang dipetakan. Ingatkan user untuk **memastikan wireframe PRD sudah disetujui** sebelum lanjut implementasi.