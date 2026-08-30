import 'package:flutter/material.dart';

class PelangganPage extends StatefulWidget {
  const PelangganPage({super.key});

  @override
  State<PelangganPage> createState() => _PelangganPageState();
}

class _PelangganPageState extends State<PelangganPage> {
  final List<Map<String, String>> daftarPelanggan = [
    {
      'nama': 'Ahmad Fauzan',
      'telepon': '081234567890',
      'alamat': 'Sidoarjo',
    },
    {
      'nama': 'Budi Santoso',
      'telepon': '082345678901',
      'alamat': 'Surabaya',
    },
    {
      'nama': 'Citra Amelia',
      'telepon': '083456789012',
      'alamat': 'Waru',
    },
  ];

  String kataKunci = '';

  @override
  Widget build(BuildContext context) {
    final pelangganTampil = daftarPelanggan.where((pelanggan) {
      final nama = pelanggan['nama']!.toLowerCase();
      final telepon = pelanggan['telepon']!.toLowerCase();

      return nama.contains(kataKunci.toLowerCase()) ||
          telepon.contains(kataKunci.toLowerCase());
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
              'Pelanggan',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w800,
                color: Color(0xFF171A2B),
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Kelola data pelanggan laundry',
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
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 15),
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
                  hintText: 'Cari nama atau nomor telepon...',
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
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 17,
                    horizontal: 10,
                  ),
                ),
              ),
            ),
          ),

          // ====================================================
          // HEADER JUMLAH PELANGGAN
          // ====================================================

          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF2FF),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.people_alt_rounded,
                    color: Color(0xFF4F46E5),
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
                        'Daftar Pelanggan',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF171A2B),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${pelangganTampil.length} pelanggan terdaftar',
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
                    color: const Color(0xFFEEF2FF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${pelangganTampil.length}',
                    style: const TextStyle(
                      color: Color(0xFF4F46E5),
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ====================================================
          // LIST PELANGGAN
          // ====================================================

          Expanded(
            child: pelangganTampil.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.person_search_rounded,
                          size: 65,
                          color: Color(0xFFB5B9C7),
                        ),
                        SizedBox(height: 14),
                        Text(
                          'Pelanggan tidak ditemukan',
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
                    itemCount: pelangganTampil.length,
                    itemBuilder: (context, index) {
                      final pelanggan =
                          pelangganTampil[index];

                      return _pelangganCard(
                        pelanggan,
                      );
                    },
                  ),
          ),
        ],
      ),

      // ======================================================
      // FLOATING BUTTON
      // ======================================================

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambahPelanggan,
        backgroundColor: const Color(0xFF4F46E5),
        foregroundColor: Colors.white,
        elevation: 5,
        icon: const Icon(
          Icons.person_add_alt_1_rounded,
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
  // CARD PELANGGAN
  // ==========================================================

  Widget _pelangganCard(
    Map<String, String> pelanggan,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(15),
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
          // AVATAR
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF6366F1),
                  Color(0xFF4F46E5),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.person_rounded,
              color: Colors.white,
              size: 27,
            ),
          ),

          const SizedBox(width: 13),

          // INFORMASI
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  pelanggan['nama']!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF171A2B),
                  ),
                ),

                const SizedBox(height: 7),

                Row(
                  children: [
                    const Icon(
                      Icons.phone_rounded,
                      size: 13,
                      color: Color(0xFF7B8195),
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        pelanggan['telepon']!,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF7B8195),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                Row(
                  children: [
                    const Icon(
                      Icons.location_on_rounded,
                      size: 13,
                      color: Color(0xFF7B8195),
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        pelanggan['alamat']!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF7B8195),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // MENU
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
                _editPelanggan(pelanggan);
              }

              if (value == 'hapus') {
                _hapusPelanggan(pelanggan);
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
  // TAMBAH PELANGGAN
  // ==========================================================

  void _tambahPelanggan() {
    final namaController = TextEditingController();
    final teleponController = TextEditingController();
    final alamatController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          title: const Text(
            'Tambah Pelanggan',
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
                  label: 'Nama Pelanggan',
                  icon: Icons.person_outline_rounded,
                ),

                const SizedBox(height: 13),

                _inputField(
                  controller: teleponController,
                  label: 'Nomor Telepon',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                ),

                const SizedBox(height: 13),

                _inputField(
                  controller: alamatController,
                  label: 'Alamat',
                  icon: Icons.location_on_outlined,
                  maxLines: 2,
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
                backgroundColor: const Color(0xFF4F46E5),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                if (namaController.text.trim().isEmpty ||
                    teleponController.text.trim().isEmpty ||
                    alamatController.text.trim().isEmpty) {
                  return;
                }

                setState(() {
                  daftarPelanggan.add({
                    'nama': namaController.text.trim(),
                    'telepon':
                        teleponController.text.trim(),
                    'alamat': alamatController.text.trim(),
                  });
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Pelanggan berhasil ditambahkan',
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
  // EDIT PELANGGAN
  // ==========================================================

  void _editPelanggan(
    Map<String, String> pelanggan,
  ) {
    final namaController = TextEditingController(
      text: pelanggan['nama'],
    );

    final teleponController = TextEditingController(
      text: pelanggan['telepon'],
    );

    final alamatController = TextEditingController(
      text: pelanggan['alamat'],
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),

          title: const Text(
            'Edit Pelanggan',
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
                  label: 'Nama Pelanggan',
                  icon: Icons.person_outline_rounded,
                ),

                const SizedBox(height: 13),

                _inputField(
                  controller: teleponController,
                  label: 'Nomor Telepon',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                ),

                const SizedBox(height: 13),

                _inputField(
                  controller: alamatController,
                  label: 'Alamat',
                  icon: Icons.location_on_outlined,
                  maxLines: 2,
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
                backgroundColor: const Color(0xFF4F46E5),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                if (namaController.text.trim().isEmpty ||
                    teleponController.text.trim().isEmpty ||
                    alamatController.text.trim().isEmpty) {
                  return;
                }

                setState(() {
                  pelanggan['nama'] =
                      namaController.text.trim();

                  pelanggan['telepon'] =
                      teleponController.text.trim();

                  pelanggan['alamat'] =
                      alamatController.text.trim();
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Data pelanggan berhasil diperbarui',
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
  // HAPUS PELANGGAN
  // ==========================================================

  void _hapusPelanggan(
    Map<String, String> pelanggan,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),

          title: const Text(
            'Hapus Pelanggan?',
            style: TextStyle(
              fontWeight: FontWeight.w800,
            ),
          ),

          content: Text(
            'Apakah kamu yakin ingin menghapus '
            '${pelanggan['nama']}?',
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
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                setState(() {
                  daftarPelanggan.remove(pelanggan);
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Pelanggan berhasil dihapus',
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
          borderRadius: BorderRadius.circular(14),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFFE1E4EC),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFF4F46E5),
            width: 2,
          ),
        ),
      ),
    );
  }
}