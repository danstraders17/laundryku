import 'package:flutter/material.dart';

class RiwayatPage extends StatefulWidget {
  const RiwayatPage({super.key});

  @override
  State<RiwayatPage> createState() => _RiwayatPageState();
}

class _RiwayatPageState extends State<RiwayatPage> {
  final List<Map<String, dynamic>> riwayatTransaksi = [
    {
      'kode': 'TRX-001',
      'pelanggan': 'Ahmad Fauzan',
      'layanan': 'Cuci + Setrika',
      'berat': 4.0,
      'harga': 7000,
      'total': 28000,
      'bayar': 30000,
      'kembalian': 2000,
      'status': 'Selesai',
      'tanggal': '28 Agustus 2026',
      'waktu': '09:15',
    },
    {
      'kode': 'TRX-002',
      'pelanggan': 'Budi Santoso',
      'layanan': 'Cuci Kering',
      'berat': 3.0,
      'harga': 5000,
      'total': 15000,
      'bayar': 20000,
      'kembalian': 5000,
      'status': 'Selesai',
      'tanggal': '27 Agustus 2026',
      'waktu': '13:20',
    },
    {
      'kode': 'TRX-003',
      'pelanggan': 'Citra Amelia',
      'layanan': 'Express',
      'berat': 2.0,
      'harga': 10000,
      'total': 20000,
      'bayar': 20000,
      'kembalian': 0,
      'status': 'Selesai',
      'tanggal': '26 Agustus 2026',
      'waktu': '16:45',
    },
    {
      'kode': 'TRX-004',
      'pelanggan': 'Dewi Lestari',
      'layanan': 'Setrika',
      'berat': 5.0,
      'harga': 4000,
      'total': 20000,
      'bayar': 25000,
      'kembalian': 5000,
      'status': 'Selesai',
      'tanggal': '25 Agustus 2026',
      'waktu': '10:30',
    },
  ];

  String kataKunci = '';

  @override
  Widget build(BuildContext context) {
    final dataTampil = riwayatTransaksi.where((transaksi) {
      final keyword = kataKunci.toLowerCase();

      return transaksi['kode']
              .toString()
              .toLowerCase()
              .contains(keyword) ||
          transaksi['pelanggan']
              .toString()
              .toLowerCase()
              .contains(keyword) ||
          transaksi['layanan']
              .toString()
              .toLowerCase()
              .contains(keyword);
    }).toList();

    final totalPendapatan = riwayatTransaksi.fold<int>(
      0,
      (jumlah, transaksi) =>
          jumlah + (transaksi['total'] as int),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F8FC),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Riwayat Transaksi',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w800,
                color: Color(0xFF171A2B),
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Lihat transaksi yang telah selesai',
              style: TextStyle(
                fontSize: 11,
                color: Color(0xFF7B8195),
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // ====================================================
          // RINGKASAN
          // ====================================================

          Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              8,
              20,
              16,
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF10B981),
                    Color(0xFF059669),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF10B981)
                        .withValues(alpha: 0.20),
                    blurRadius: 18,
                    offset: const Offset(0, 7),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(
                        alpha: 0.15,
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(
                      Icons.check_circle_rounded,
                      color: Colors.white,
                      size: 27,
                    ),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Total Pendapatan',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatRupiah(totalPendapatan),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'Transaksi',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${riwayatTransaksi.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // ====================================================
          // SEARCH
          // ====================================================

          Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              0,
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
                    color: Colors.black.withValues(
                      alpha: 0.035,
                    ),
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
                  hintText:
                      'Cari kode atau nama pelanggan...',
                  hintStyle: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF9CA1B1),
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: Color(0xFF10B981),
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
          // JUDUL
          // ====================================================

          Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              0,
              20,
              13,
            ),
            child: Row(
              children: [
                const Text(
                  'Transaksi Selesai',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF171A2B),
                  ),
                ),
                const Spacer(),
                Text(
                  '${dataTampil.length} data',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF8A8FA3),
                  ),
                ),
              ],
            ),
          ),

          // ====================================================
          // LIST
          // ====================================================

          Expanded(
            child: dataTampil.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.history_rounded,
                          size: 65,
                          color: Color(0xFFB5B9C7),
                        ),
                        SizedBox(height: 14),
                        Text(
                          'Riwayat tidak ditemukan',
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
                      30,
                    ),
                    itemCount: dataTampil.length,
                    itemBuilder: (context, index) {
                      return _riwayatCard(
                        dataTampil[index],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // CARD RIWAYAT
  // ==========================================================

  Widget _riwayatCard(
    Map<String, dynamic> transaksi,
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
            color: Colors.black.withValues(
              alpha: 0.035,
            ),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // ==================================================
          // BAGIAN ATAS
          // ==================================================

          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFECFDF5),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  transaksi['kode'],
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF059669),
                  ),
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.check_circle_rounded,
                color: Color(0xFF10B981),
                size: 19,
              ),
              const SizedBox(width: 5),
              const Text(
                'Selesai',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF10B981),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // ==================================================
          // PELANGGAN
          // ==================================================

          Row(
            children: [
              Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  color: const Color(0xFFEEF2FF),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.person_rounded,
                  color: Color(0xFF4F46E5),
                  size: 22,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      transaksi['pelanggan'],
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF171A2B),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      transaksi['layanan'],
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF7B8195),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                _formatRupiah(
                  transaksi['total'],
                ),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF10B981),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // ==================================================
          // DETAIL
          // ==================================================

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 11,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FC),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _detail(
                    Icons.calendar_today_rounded,
                    transaksi['tanggal'],
                  ),
                ),
                Expanded(
                  child: _detail(
                    Icons.access_time_rounded,
                    transaksi['waktu'],
                  ),
                ),
                Expanded(
                  child: _detail(
                    Icons.scale_rounded,
                    '${transaksi['berat']} kg',
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ==================================================
          // DETAIL BUTTON
          // ==================================================

          SizedBox(
            width: double.infinity,
            height: 40,
            child: OutlinedButton.icon(
              onPressed: () {
                _lihatDetail(transaksi);
              },
              icon: const Icon(
                Icons.visibility_outlined,
                size: 17,
              ),
              label: const Text(
                'Lihat Detail',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor:
                    const Color(0xFF10B981),
                side: const BorderSide(
                  color: Color(0xFFB7EAD7),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // DETAIL ITEM
  // ==========================================================

  Widget _detail(
    IconData icon,
    String value,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: 14,
          color: const Color(0xFF8A8FA3),
        ),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            value,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF7B8195),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  // ==========================================================
  // DETAIL TRANSAKSI
  // ==========================================================

  void _lihatDetail(
    Map<String, dynamic> transaksi,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          title: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFECFDF5),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.receipt_long_rounded,
                  color: Color(0xFF10B981),
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Detail Transaksi',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              children: [
                _detailRow(
                  'Kode Transaksi',
                  transaksi['kode'],
                ),
                _detailRow(
                  'Pelanggan',
                  transaksi['pelanggan'],
                ),
                _detailRow(
                  'Layanan',
                  transaksi['layanan'],
                ),
                _detailRow(
                  'Berat',
                  '${transaksi['berat']} kg',
                ),
                _detailRow(
                  'Harga / kg',
                  _formatRupiah(
                    transaksi['harga'],
                  ),
                ),
                _detailRow(
                  'Tanggal',
                  transaksi['tanggal'],
                ),
                _detailRow(
                  'Waktu',
                  transaksi['waktu'],
                ),
                const Divider(height: 24),
                _detailRow(
                  'Total',
                  _formatRupiah(
                    transaksi['total'],
                  ),
                  bold: true,
                ),
                _detailRow(
                  'Bayar',
                  _formatRupiah(
                    transaksi['bayar'],
                  ),
                ),
                _detailRow(
                  'Kembalian',
                  _formatRupiah(
                    transaksi['kembalian'],
                  ),
                  color: const Color(0xFF10B981),
                  bold: true,
                ),
              ],
            ),
          ),
          actions: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color(0xFF10B981),
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Tutup',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==========================================================
  // DETAIL ROW
  // ==========================================================

  Widget _detailRow(
    String label,
    String value, {
    bool bold = false,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 7,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF7B8195),
              ),
            ),
          ),
          const SizedBox(width: 15),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 12,
                fontWeight: bold
                    ? FontWeight.w800
                    : FontWeight.w600,
                color: color ??
                    const Color(0xFF35394D),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // FORMAT RUPIAH
  // ==========================================================

  String _formatRupiah(int angka) {
    final angkaString = angka.toString();
    final buffer = StringBuffer();

    for (int i = 0;
        i < angkaString.length;
        i++) {
      if (i > 0 &&
          (angkaString.length - i) % 3 == 0) {
        buffer.write('.');
      }

      buffer.write(angkaString[i]);
    }

    return 'Rp${buffer.toString()}';
  }
}