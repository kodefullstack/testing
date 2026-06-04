---
name: prd
description: Aktivasi skill ini ketika user ingin menulis dokumen PRD (Product Requirements Document) untuk feature baru. Gunakan ketika user menyebut "/prd", "buat prd", "product requirements", atau memberikan input format {feature}.
---

# Skill: PRD

Skill ini menulis dokumen PRD (Product Requirements Document) feature baru ke `docs/prd/{feature}.md`.

## Validasi Input

Input wajib dalam format `{feature}` (mis. `theme`). Boleh juga `{feature}.{subfeature}` — ambil bagian `{feature}` sebagai nama file. Jika kosong atau tidak valid, tolak dan minta ulang.

## Langkah Eksekusi

1. **Pastikan** folder `docs/prd/` ada; jika belum, buat dulu.
2. **Cek** apakah `docs/prd/{feature}.md` sudah ada. Jika ada, tanya user apakah ingin overwrite sebelum menulis.
3. **Tulis** dokumen PRD menggunakan struktur wajib di bawah.
4. **Tampilkan/sebut** wireframe alur (bagian #5) ke user dan **MINTA PERSETUJUAN UI** secara eksplisit.
5. **JANGAN** mulai tahap blueprint & implementasi sebelum user setuju wireframe.

## Struktur PRD (Wajib)

```markdown
# PRD: {Feature}

## 1. Metadata
- **Feature**: {feature}
- **Tanggal**: {YYYY-MM-DD}
- **Status**: Draft

## 2. Problem Statement
Jelaskan masalah yang dipecahkan feature ini.

## 3. Goals & Non-Goals
### Goals
- ...
### Non-Goals
- ...

## 4. User Stories
- Sebagai [peran], saya ingin [aksi], agar [manfaat]
- ...

## 5. Wireframe UI per Alur
Tujuan: beri gambaran visual app per ALUR NAVIGASI supaya user setujui UI SEBELUM lanjut ke blueprint/implementasi.

Aturan:
- Identifikasi alur utama dari User Stories.
- Per alur: judul `### Alur: {Nama}`, lalu rantai halaman digambar HORIZONTAL (kotak berjajar ke kanan).
- Panah `─────▶` di antara kotak; tulis trigger transisi (tombol pemicu) di atas/dekat panah.
- Beri label tiap halaman + kaitkan `{feature}.{subfeature}`.
- Halaman yang dipakai ulang di alur lain cukup direferensikan, tidak digambar ulang.

Template (contoh HORIZONTAL, jadikan referensi):

```
### Alur: Tambah Pengeluaran
HOME ─────▶ TAMBAH ─────▶ SELESAI

  HOME                      TAMBAH                    SELESAI
┌──────────────┐   tap    ┌──────────────┐  tap     ┌──────────────┐
│ Expense  [+] │  [+Add]  │ [←] Tambah   │ [Simpan] │ ✓ Tersimpan  │
│ Total: 2.4M  │ ───────▶ │ Nominal __   │ ───────▶ │ kembali ke   │
│ 🍔 Makanan   │          │ [Kategori ▾] │          │ Home         │
│ [Home][Riw.] │          │ [  Simpan  ] │          │              │
└──────────────┘          └──────────────┘          └──────────────┘
 (expense.dashboard)       (expense.add)

### Alur: Lihat Riwayat
HOME ─────▶ RIWAYAT ─────▶ DETAIL

  HOME                      RIWAYAT
┌──────────────┐  tap     ┌──────────────┐
│ ...          │ [Riwayat]│ [←] Riwayat  │
│ (lihat Alur  │ ───────▶ │ 01 Jun 80rb  │
│  Tambah)     │          │ 02 Jun 25rb  │
└──────────────┘          └──────────────┘
                           (expense.history)
```

## 6. Acceptance Criteria
- [ ] Given [kondisi], When [aksi], Then [hasil]
- ...

## 7. Daftar Subfeature
- `{feature}.{subfeature}`
- ...

## 8. Out of Scope
- ...

## 9. Catatan Teknis (Opsional)
- **Entity utama**: ...
- **Endpoint**: ...
- **Dependency (package pub.dev)**: daftar package eksternal yang dibutuhkan feature
```

## Aturan

- Hanya tulis **dokumen PRD**, jangan menulis kode implementasi.
- Validasi format input `{feature}` sebelum menulis.
- Jika file PRD sudah ada, **tanya overwrite** dulu — jangan timpa diam-diam.
- Buat folder `docs/prd/` jika belum ada.
- Isi tiap bagian dengan konten relevan, jangan biarkan placeholder kosong jika informasi tersedia.
- Wireframe UI wajib digambar per ALUR navigasi secara HORIZONTAL (kotak berjajar ke kanan + panah + trigger transisi), dan harus disetujui user sebelum lanjut ke /blueprint.