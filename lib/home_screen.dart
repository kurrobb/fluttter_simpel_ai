import 'package:flutter/material.dart';
import 'package:ultralytics_yolo/ultralytics_yolo.dart';
import 'trash_mapper.dart'; 

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _fps = 0;

  // State: jumlah objek yang terdeteksi per kategori
  int _organikCount = 0;
  int _anorganikCount = 0;

  // State: daftar objek sampah yang sedang terdeteksi di frame saat ini
  List<_TrashItem> _trashItems = [];

  // Dipanggil setiap kali YOLO menyelesaikan 1 frame deteksi
  void _processResults(List<YOLOResult> results) {
    int organik = 0;
    int anorganik = 0;
    List<_TrashItem> items = [];

    // Loop tiap objek yang berhasil dideteksi di frame ini
    for (final r in results) {
      final className = r.className;  // nama kelas, misal: "banana", "bottle"
      final category = TrashMapper.getCategory(className); // cek di tabel mapping

      // Kalau category null → objek ini bukan sampah yang kita kenal (skip)
      if (category != null) {
        if (category == TrashMapper.organik) {
          organik++;
        } else {
          anorganik++;
        }
        items.add(_TrashItem(
          name: className,
          category: category,
          confidence: r.confidence, // seberapa yakin YOLO (0.0 - 1.0)
        ));
      }
    }

    // Update UI dengan data terbaru
    setState(() {
      _organikCount = organik;
      _anorganikCount = anorganik;
      _trashItems = items;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      // Stack: tumpuk beberapa layer di atas kamera
      body: Stack(
        children: [

          // ── LAYER 1: Kamera YOLO full screen (paling bawah) ──
          Positioned.fill(
            child: YOLOView(
              modelPath: 'assets/models/yolo11n_int8.tflite', // model TFLite
              task: YOLOTask.detect,           // mode: object detection
              confidenceThreshold: 0.5,        // hanya tampilkan jika keyakinan ≥ 50%
              iouThreshold: 0.45,              // threshold untuk menghilangkan kotak duplikat
              lensFacing: LensFacing.back,     // kamera belakang
              showOverlays: true,              // gambar bounding box otomatis
              onResult: (results) {
                // Dipanggil tiap frame dengan list objek yang terdeteksi
                _processResults(results);
              },
              onPerformanceMetrics: (metrics) {
                // Update FPS dari kamera
                setState(() => _fps = metrics.fps);
              },
            ),
          ),

          // ── LAYER 2: Top bar (logo + FPS) ──
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 8, // ikuti status bar HP
                left: 16,
                right: 16,
                bottom: 12,
              ),
              // Gradient gelap di atas kamera agar teks terbaca
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.7),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Row(
                children: [
                  // Chip logo "♻️ EcoScan"
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32).withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('♻️', style: TextStyle(fontSize: 16)),
                        SizedBox(width: 6),
                        Text(
                          'EcoScan',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  // Chip FPS (update tiap frame)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_fps.toStringAsFixed(1)} FPS',
                      style: const TextStyle(
                        color: Colors.greenAccent,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── LAYER 3: Bottom panel (counter + daftar objek) ──
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A2E).withValues(alpha: 0.92), // navy gelap transparan
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 16,
                bottom: MediaQuery.of(context).padding.bottom + 16, // ikuti navbar HP
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min, // tinggi sesuai konten
                children: [
                  // Garis kecil di atas panel (dekorasi)
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  // Dua kartu counter: Organik | Anorganik
                  Row(
                    children: [
                      Expanded(
                        child: _CounterCard(
                          label: 'Organik',
                          count: _organikCount,
                          color: const Color(0xFF4CAF50), // hijau
                          icon: '🍌',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _CounterCard(
                          label: 'Anorganik',
                          count: _anorganikCount,
                          color: const Color(0xFFE53935), // merah
                          icon: '🥤',
                        ),
                      ),
                    ],
                  ),

                  // Daftar chip objek yang terdeteksi (muncul jika ada)
                  if (_trashItems.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Terdeteksi:',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          // Wrap: chip bisa wrap ke baris baru kalau banyak
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: _trashItems.map((item) {
                              final isOrganik =
                                  item.category == TrashMapper.organik;
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  // Warna chip: hijau muda / merah muda
                                  color: isOrganik
                                      ? const Color(0xFF4CAF50)
                                          .withValues(alpha: 0.2)
                                      : const Color(0xFFE53935)
                                          .withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: isOrganik
                                        ? const Color(0xFF4CAF50)
                                            .withValues(alpha: 0.4)
                                        : const Color(0xFFE53935)
                                            .withValues(alpha: 0.4),
                                    width: 1,
                                  ),
                                ),
                                // Teks chip: "banana • Organik"
                                child: Text(
                                  '${item.name} • ${item.category}',
                                  style: TextStyle(
                                    color: isOrganik
                                        ? const Color(0xFF81C784)
                                        : const Color(0xFFEF9A9A),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ],

                  // Teks petunjuk saat belum ada yang terdeteksi
                  if (_trashItems.isEmpty) ...[
                    const SizedBox(height: 12),
                    const Text(
                      'Arahkan kamera ke sampah untuk memulai deteksi',
                      style: TextStyle(
                        color: Colors.white38,
                        fontSize: 12,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Widget kartu counter (reusable untuk Organik & Anorganik) ──
class _CounterCard extends StatelessWidget {
  final String label;  // "Organik" / "Anorganik"
  final int count;     // jumlah yang terdeteksi
  final Color color;   // warna tema kartu
  final String icon;   // emoji

  const _CounterCard({
    required this.label,
    required this.count,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),   // background transparan
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withValues(alpha: 0.3),  // border tipis
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '$count',  // angka besar
                  style: TextStyle(
                    color: color,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Model data untuk satu objek sampah yang terdeteksi ──
class _TrashItem {
  final String name;       // nama kelas COCO, misal: "banana"
  final String category;   // "Organik" atau "Anorganik"
  final double confidence; // keyakinan YOLO, misal: 0.87 = 87%

  _TrashItem({
    required this.name,
    required this.category,
    required this.confidence,
  });
}
