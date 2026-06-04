---
name: deps
description: Aktivasi skill ini ketika user ingin mengelola dependency pubspec.yaml. Gunakan ketika user menyebut "/deps", "tambah package", "tambah dependency", "pubspec", atau memberikan daftar nama package / input format {feature}.
---

# Skill: Deps

Skill ini mengelola dependency di `pubspec.yaml`: menambah package pub.dev yang dibutuhkan feature lalu menjalankan `flutter pub get`.

## Validasi Input

Input boleh salah satu:

- **Daftar nama package** — mis. `image_picker, pdf, printing`.
- **`{feature}`** — ambil daftar dependency dari `docs/blueprint/{feature}.md` bagian **Dependency** / **Catatan Teknis**. Jika file blueprint atau bagian Dependency tidak ada, hentikan dan minta user lengkapi blueprint dulu.

Jika input kosong atau tidak valid, tolak dan minta ulang.

## Langkah Eksekusi

1. **Baca** `pubspec.yaml`. Cek package yang diminta — **SKIP** package yang sudah ada (jangan duplikat).
2. Untuk tiap package baru, gunakan **Context7** atau **pub.dev** untuk konfirmasi nama & versi stabil terbaru (cek versi terbaru sebelum menulis). Tambahkan di bawah `dependencies:` dengan caret version `^x.y.z`, jaga indentasi 2 spasi konsisten dengan entri lain.
3. Jika package adalah **dev tool** (mis. `build_runner`, `mocktail`), taruh di `dev_dependencies:`.
4. Jalankan `flutter pub get` dan laporkan hasil (sukses/error).

## Aturan

- Jangan hapus dependency existing.
- Jangan ubah versi package yang sudah ada kecuali diminta.
- Jangan timpa seluruh file — edit baris saja.
- Pertahankan komentar & urutan yang ada.

## Catatan Boilerplate

Dependency inti (`dio`, `get_it`, `flutter_bloc`, `freezed_annotation`, `sqflite`, `shared_preferences`, `dartz`, `intl`, `equatable`, `firebase_*`) **SUDAH** ada. Biasanya yang ditambah hanya package spesifik feature.
