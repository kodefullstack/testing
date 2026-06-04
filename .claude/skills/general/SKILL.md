---
name: general
description: Aktivasi skill ini untuk tugas lintas layer, bug fix yang belum jelas sumbernya, refactor, atau tugas yang tidak cocok dengan skill spesifik lainnya. Gunakan ketika user menyebut "/general", atau ketika tugas melibatkan lebih dari satu layer sekaligus.
---

# Skill: General (Fallback)

Skill cadangan untuk tugas yang tidak cocok dengan skill spesifik manapun.

## Cek Dulu — Mungkin Ada Skill yang Lebih Tepat

| Tugas | Skill yang Tepat |
|---|---|
| Buat struktur folder baru | `/scaffold` |
| Isi entity | `/domain_entities` |
| Isi repository abstract | `/domain_repositories` |
| Isi usecase | `/domain_usecases` |
| Isi datasource (abstract + impl) | `/data_datasources` |
| Isi model | `/data_models` |
| Isi repository impl | `/data_repositories` |
| Isi event, state, bloc | `/presentation_blocs` |
| Isi page/widget | `/presentation_pages` |
| Daftarkan dependency ke GetIt | `/injector` |
| Tambah route baru | `/route` |
| Buat unit test repository | `/test_repositories` |
| Buat unit test bloc | `/test_blocs` |
| Tambah exception/failure/constants | `/core` |

Jika tugas jelas cocok dengan salah satu di atas, arahkan ke skill yang tepat daripada menggunakan `/general`.

## Tugas Valid untuk Skill Ini

- Refactor lintas layer (rename entity yang berdampak ke model, repository, bloc sekaligus)
- Bug fix yang melibatkan lebih dari satu layer
- Update `pubspec.yaml`, `analysis_options.yaml`, `build.yaml`
- Perubahan di `lib/main.dart` (selain registrasi ThemeData)
- Perubahan di `lib/core/app_providers.dart`
- Investigasi error yang sumbernya belum jelas
- Cleanup: hapus file/folder yang tidak terpakai
- Analisis arsitektur tanpa perubahan kode

## Aturan Dependency Antar Layer

Sebelum ubah apapun, verifikasi tidak melanggar aturan ini:

```
presentation  → boleh import domain, TIDAK boleh import data
domain        → TIDAK boleh import data maupun presentation
data          → boleh import domain (entity, repository abstract)
semua layer   → boleh import core
```

## Aturan Exception & Failure

```
datasource  → lempar exception (HTTPException, DataException, DatabaseException, FileException)
repository  → tangkap via handler mixin (callSource, callDatabase, callFile)
usecase     → TIDAK tangkap exception, hanya handle Either<Failure, T>
bloc        → TIDAK tangkap exception, hanya handle Either<Failure, T>
```

## Langkah Investigasi Bug

1. Identifikasi layer yang terdampak
2. Baca file dari datasource → repository → usecase → bloc → page
3. Cek exception/failure mapping di handler mixin
4. Cek state handling di page (pastikan semua state ter-handle)
5. Fix di layer yang tepat

## Checklist Sebelum Selesai

- [ ] Tidak melanggar dependency antar layer
- [ ] Jika refactor menyebabkan perubahan nama/path, semua referensi sudah diupdate
- [ ] Jika ada file freezed yang berubah, jalankan build_runner
- [ ] Jalankan `dart analyze` dan pastikan tidak ada error baru

## Referensi

Lihat `.agents/agent_general.md` untuk aturan arsitektur lengkap.
