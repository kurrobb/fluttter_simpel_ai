# ♻️ EcoScan - Smart Trash Classifier

Aplikasi Flutter yang menggunakan **YOLO real-time object detection** untuk mengklasifikasikan sampah menjadi **Organik** dan **Anorganik** langsung dari kamera HP.

## Fitur

- 🎥 Deteksi objek real-time via kamera belakang
- 🟢 Label **Organik** (hijau) — makanan seperti buah, sayur, pizza, dll
- 🔴 Label **Anorganik** (merah) — plastik, elektronik, logam, dll
- 📊 Counter jumlah sampah yang terdeteksi
- ⚡ Tampilan FPS live

## Teknologi

| Komponen | Detail |
|---|---|
| Framework | Flutter |
| Model AI | YOLO11n (TFLite, int8) |
| Dataset | COCO 80 kelas |
| Package | `ultralytics_yolo: ^0.3.4` |
| Min Android SDK | 24 (Android 7.0) |

## Struktur File

```
lib/
  main.dart          → Entry point & tema aplikasi
  home_screen.dart   → UI kamera + logika deteksi
  trash_mapper.dart  → Mapping kelas COCO ke kategori sampah

assets/
  models/
    yolo11n_int8.tflite  → Model YOLO pre-trained
```

## Cara Jalankan

```bash
flutter pub get

flutter run

flutter build apk --release
```

## Cara Kerja

1. Kamera menangkap frame secara real-time
2. Model YOLO mengidentifikasi objek dari 80 kelas COCO
3. `TrashMapper` memetakan nama kelas ke kategori sampah
4. UI menampilkan bounding box + counter hasil deteksi

## Referensi

- [YOLO in Flutter - ITS Mobile Programming](https://github.com/Algoritma-dan-Pemrograman-ITS/mobile-programming/tree/main/13.%20YOLO%20in%20Flutter)
- [ultralytics_yolo pub.dev](https://pub.dev/packages/ultralytics_yolo)
