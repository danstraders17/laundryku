import 'package:flutter/material.dart';

class LayananPage extends StatefulWidget {
  const LayananPage({super.key});

  @override
  State<LayananPage> createState() => _LayananPageState();
}

class _LayananPageState extends State<LayananPage> {
  final List<Map<String, dynamic>> daftarLayanan = [
    {
      'nama': 'Cuci Kering',
      'deskripsi': 'Cuci pakaian tanpa proses setrika',
      'harga': 5000,
      'icon': Icons.local_laundry_service_rounded,
    },
    {
      'nama': 'Cuci + Setrika',
      'deskripsi': 'Cuci, keringkan, dan setrika pakaian',
      'harga': 7000,
      'icon': Icons.iron_rounded,
    },
    {
      'nama': 'Setrika',
      'deskripsi': 'Layanan khusus untuk menyetrika pakaian',
      'harga': 4000,
      'icon': Icons.iron_outlined,
    },
    {
      'nama': 'Express',
      'deskripsi': 'Laundry selesai dalam waktu lebih cepat',
      'harga': 10000,
      'icon': Icons.bolt_rounded,
    },
  ];

  String kataKunci = '';

  @override
  Widget build(BuildContext context) {
    final layananTampil = daftarLayanan.where((layanan) {
      final nama = layanan['nama'].toString().toLowerCase();
      final deskripsi =
          layanan['deskripsi'].toString().toLowerCase();
      final keyword = kataKunci.toLowerCase();

      return nama.contains(keyword) ||
          deskripsi.contains(keyword);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),

      // ======================================================
      // APP BAR
      // ======================================================

      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F8FC),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Layanan Laundry',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w800,
                color: Color(0xFF171A2B),
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Kelola layanan dan harga laundry',
              style: TextStyle(
                fontSize: 11,
                color: Color(0xFF7B8195),
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
      ),

      // ======================================================
      // BODY
      // ======================================================

      body: Column(
        children: [
          // ====================================================
          // SEARCH
          // ====================================================

          Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              8,
              20,
              15,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(
                  color: const Color(0xFFE8EAF1),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.035),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    kataKunci = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Cari layanan...',
                  hintStyle: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF9CA1B1),
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: Color(0xFF6366F1),
                  ),
                  suffixIcon: kataKunci.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            setState(() {
                              kataKunci = '';
                            });
                          },
                          icon: const Icon(
                            Icons.close_rounded,
                            size: 20,
                            color: Color(0xFF7B8195),
                          ),
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding:
                      const EdgeInsets.symmetric(
                    vertical: 17,
                    horizontal: 10,
                  ),
                ),
              ),
            ),
          ),

          // ====================================================
          // HEADER
          // ====================================================

          Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              0,
              20,
              14,
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF7E6),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.local_laundry_service_rounded,
                    color: Color(0xFFF59E0B),
                    size: 21,
                  ),
                ),

                const SizedBox(width: 11),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Daftar Layanan',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF171A2B),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${layananTampil.length} layanan tersedia',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF8A8FA3),
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF7E6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${layananTampil.length}',
                    style: const TextStyle(
                      color: Color(0xFFF59E0B),
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ====================================================
          // LIST LAYANAN
          // ====================================================

          Expanded(
            child: layananTampil.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 65,
                          color: Color(0xFFB5B9C7),
                        ),
                        SizedBox(height: 14),
                        Text(
                          'Layanan tidak ditemukan',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF6B7082),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Coba gunakan kata kunci lain',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF9CA1B1),
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(
                      20,
                      0,
                      20,
                      100,
                    ),
                    itemCount: layananTampil.length,
                    itemBuilder: (context, index) {
                      final layanan =
                          layananTampil[index];

                      return _layananCard(layanan);
                    },
                  ),
          ),
        ],
      ),

      // ======================================================
      // FLOATING BUTTON
      // ======================================================

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambahLayanan,
        backgroundColor: const Color(0xFF4F46E5),
        foregroundColor: Colors.white,
        elevation: 5,
        icon: const Icon(
          Icons.add_rounded,
        ),
        label: const Text(
          'Tambah',
          style: TextStyle(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // CARD LAYANAN
  // ==========================================================

  Widget _layananCard(
    Map<String, dynamic> layanan,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFE9EBF2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          // ==================================================
          // ICON
          // ==================================================

          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFFFC107),
                  Color(0xFFF59E0B),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(17),
            ),
            child: Icon(
              layanan['icon'],
              color: Colors.white,
              size: 27,
            ),
          ),

          const SizedBox(width: 14),

          // ==================================================
          // INFORMASI
          // ==================================================

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  layanan['nama'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF171A2B),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  layanan['deskripsi'],
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF7B8195),
                  ),
                ),

                const SizedBox(height: 8),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF2FF),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(
                    '${_formatRupiah(layanan['harga'])} / kg',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF4F46E5),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ==================================================
          // MENU
          // ==================================================

          PopupMenuButton<String>(
            icon: const Icon(
              Icons.more_vert_rounded,
              color: Color(0xFF7B8195),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            onSelected: (value) {
              if (value == 'edit') {
                _editLayanan(layanan);
              }

              if (value == 'hapus') {
                _hapusLayanan(layanan);
              }
            },
            itemBuilder: (context) {
              return [
                const PopupMenuItem(
                  value: 'edit',
                  child: Row(
                    children: [
                      Icon(
                        Icons.edit_rounded,
                        size: 20,
                        color: Color(0xFF4F46E5),
                      ),
                      SizedBox(width: 10),
                      Text('Edit'),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: 'hapus',
                  child: Row(
                    children: [
                      Icon(
                        Icons.delete_outline_rounded,
                        size: 20,
                        color: Colors.red,
                      ),
                      SizedBox(width: 10),
                      Text('Hapus'),
                    ],
                  ),
                ),
              ];
            },
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // TAMBAH LAYANAN
  // ==========================================================

  void _tambahLayanan() {
    final namaController = TextEditingController();
    final deskripsiController = TextEditingController();
    final hargaController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          title: const Text(
            'Tambah Layanan',
            style: TextStyle(
              fontWeight: FontWeight.w800,
            ),
          ),

          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _inputField(
                  controller: namaController,
                  label: 'Nama Layanan',
                  icon: Icons.local_laundry_service_outlined,
                ),

                const SizedBox(height: 13),

                _inputField(
                  controller: deskripsiController,
                  label: 'Deskripsi',
                  icon: Icons.description_outlined,
                  maxLines: 2,
                ),

                const SizedBox(height: 13),

                _inputField(
                  controller: hargaController,
                  label: 'Harga per kg',
                  icon: Icons.payments_outlined,
                  keyboardType:
                      TextInputType.number,
                ),
              ],
            ),
          ),

          actionsPadding: const EdgeInsets.fromLTRB(
            20,
            0,
            20,
            20,
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Batal'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    const Color(0xFF4F46E5),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                final nama =
                    namaController.text.trim();

                final deskripsi =
                    deskripsiController.text.trim();

                final harga =
                    int.tryParse(
                      hargaController.text.trim(),
                    );

                if (nama.isEmpty ||
                    deskripsi.isEmpty ||
                    harga == null ||
                    harga <= 0) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Data layanan belum lengkap',
                      ),
                    ),
                  );

                  return;
                }

                setState(() {
                  daftarLayanan.add({
                    'nama': nama,
                    'deskripsi': deskripsi,
                    'harga': harga,
                    'icon':
                        Icons.local_laundry_service_rounded,
                  });
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Layanan berhasil ditambahkan',
                    ),
                  ),
                );
              },
              child: const Text(
                'Simpan',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==========================================================
  // EDIT LAYANAN
  // ==========================================================

  void _editLayanan(
    Map<String, dynamic> layanan,
  ) {
    final namaController = TextEditingController(
      text: layanan['nama'],
    );

    final deskripsiController = TextEditingController(
      text: layanan['deskripsi'],
    );

    final hargaController = TextEditingController(
      text: layanan['harga'].toString(),
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),

          title: const Text(
            'Edit Layanan',
            style: TextStyle(
              fontWeight: FontWeight.w800,
            ),
          ),

          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _inputField(
                  controller: namaController,
                  label: 'Nama Layanan',
                  icon: Icons.local_laundry_service_outlined,
                ),

                const SizedBox(height: 13),

                _inputField(
                  controller: deskripsiController,
                  label: 'Deskripsi',
                  icon: Icons.description_outlined,
                  maxLines: 2,
                ),

                const SizedBox(height: 13),

                _inputField(
                  controller: hargaController,
                  label: 'Harga per kg',
                  icon: Icons.payments_outlined,
                  keyboardType:
                      TextInputType.number,
                ),
              ],
            ),
          ),

          actionsPadding: const EdgeInsets.fromLTRB(
            20,
            0,
            20,
            20,
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Batal'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    const Color(0xFF4F46E5),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                final nama =
                    namaController.text.trim();

                final deskripsi =
                    deskripsiController.text.trim();

                final harga =
                    int.tryParse(
                      hargaController.text.trim(),
                    );

                if (nama.isEmpty ||
                    deskripsi.isEmpty ||
                    harga == null ||
                    harga <= 0) {
                  return;
                }

                setState(() {
                  layanan['nama'] = nama;
                  layanan['deskripsi'] = deskripsi;
                  layanan['harga'] = harga;
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Layanan berhasil diperbarui',
                    ),
                  ),
                );
              },
              child: const Text(
                'Simpan',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==========================================================
  // HAPUS LAYANAN
  // ==========================================================

  void _hapusLayanan(
    Map<String, dynamic> layanan,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),

          title: const Text(
            'Hapus Layanan?',
            style: TextStyle(
              fontWeight: FontWeight.w800,
            ),
          ),

          content: Text(
            'Apakah kamu yakin ingin menghapus '
            '${layanan['nama']}?',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Batal'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                setState(() {
                  daftarLayanan.remove(layanan);
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Layanan berhasil dihapus',
                    ),
                  ),
                );
              },
              child: const Text(
                'Hapus',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==========================================================
  // INPUT FIELD
  // ==========================================================

  Widget _inputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(14),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFFE1E4EC),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFF4F46E5),
            width: 2,
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // FORMAT RUPIAH
  // ==========================================================

  String _formatRupiah(int angka) {
    final angkaString = angka.toString();
    final buffer = StringBuffer();

    for (int i = 0; i < angkaString.length; i++) {
      if (i > 0 &&
          (angkaString.length - i) % 3 == 0) {
        buffer.write('.');
      }

      buffer.write(angkaString[i]);
    }

    return 'Rp${buffer.toString()}';
  }
}