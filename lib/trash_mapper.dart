class TrashMapper {
  // Private constructor → class ini tidak bisa di-instantiate, hanya dipakai statically
  TrashMapper._();

  // Konstanta nama kategori
  static const String organik = 'Organik';
  static const String anorganik = 'Anorganik';

  // Tabel mapping: nama kelas COCO → kategori sampah
  static const Map<String, String> _cocoToTrashCategory = {
    // ── ORGANIK (bahan makanan yang bisa membusuk) ──
    'banana': organik,
    'apple': organik,
    'sandwich': organik,
    'orange': organik,
    'broccoli': organik,
    'carrot': organik,
    'hot dog': organik,
    'pizza': organik,
    'donut': organik,
    'cake': organik,

    // ── ANORGANIK (plastik, logam, elektronik, kain) ──
    'bottle': anorganik,
    'wine glass': anorganik,
    'cup': anorganik,
    'fork': anorganik,
    'knife': anorganik,
    'spoon': anorganik,
    'bowl': anorganik,
    'cell phone': anorganik,
    'laptop': anorganik,
    'keyboard': anorganik,
    'mouse': anorganik,
    'remote': anorganik,
    'scissors': anorganik,
    'book': anorganik,
    'vase': anorganik,
    'backpack': anorganik,
    'handbag': anorganik,
    'suitcase': anorganik,
    'umbrella': anorganik,
    'tie': anorganik,
    'toothbrush': anorganik,
    'clock': anorganik,
    'tv': anorganik,
    'microwave': anorganik,
    'oven': anorganik,
    'toaster': anorganik,
    'refrigerator': anorganik,
  };

  // Kembalikan kategori dari nama kelas. Null jika tidak ada di mapping.
  static String? getCategory(String className) {
    return _cocoToTrashCategory[className.toLowerCase()];
  }

  // Helper: cek apakah tergolong organik
  static bool isOrganik(String className) {
    return getCategory(className) == organik;
  }

  // Helper: cek apakah tergolong anorganik
  static bool isAnorganik(String className) {
    return getCategory(className) == anorganik;
  }
}
