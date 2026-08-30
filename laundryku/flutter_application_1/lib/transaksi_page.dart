import 'package:flutter/material.dart';

class TransaksiPage extends StatefulWidget {
  const TransaksiPage({super.key});

  @override
  State<TransaksiPage> createState() => _TransaksiPageState();
}

class _TransaksiPageState extends State<TransaksiPage> {
  // ==========================================================
  // DATA PELANGGAN SEMENTARA
  // ==========================================================

  final List<String> daftarPelanggan = [
    'Ahmad Fauzan',
    'Budi Santoso',
    'Citra Amelia',
    'Dewi Lestari',
    'Eko Pratama',
  ];

  // ==========================================================
  // DATA LAYANAN SEMENTARA
  // ==========================================================

  final List<Map<String, dynamic>> daftarLayanan = [
    {
      'nama': 'Cuci Kering',
      'harga': 5000,
    },
    {
      'nama': 'Cuci + Setrika',
      'harga': 7000,
    },
    {
      'nama': 'Setrika',
      'harga': 4000,
    },
    {
      'nama': 'Express',
      'harga': 10000,
    },
  ];

  // ==========================================================
  // DATA TRANSAKSI
  // ==========================================================

  final List<Map<String, dynamic>> daftarTransaksi = [
    {
      'kode': 'TRX-001',
      'pelanggan': 'Ahmad Fauzan',
      'layanan': 'Cuci + Setrika',
      'berat': 4.0,
      'harga': 7000,
      'total': 28000,
      'bayar': 30000,
      'kembalian': 2000,
      'status': 'Diproses',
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
    },
  ];

  String kataKunci = '';

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    final transaksiTampil = daftarTransaksi.where((transaksi) {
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
              'Transaksi',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w800,
                color: Color(0xFF171A2B),
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Kelola transaksi laundry',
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
                  hintText: 'Cari transaksi...',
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
                    color: const Color(0xFFECFEFF),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.receipt_long_rounded,
                    color: Color(0xFF0891B2),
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
                        'Daftar Transaksi',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF171A2B),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${transaksiTampil.length} transaksi',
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
                    color: const Color(0xFFECFEFF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${transaksiTampil.length}',
                    style: const TextStyle(
                      color: Color(0xFF0891B2),
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ====================================================
          // LIST TRANSAKSI
          // ====================================================

          Expanded(
            child: transaksiTampil.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.receipt_long_outlined,
                          size: 65,
                          color: Color(0xFFB5B9C7),
                        ),
                        SizedBox(height: 14),
                        Text(
                          'Transaksi tidak ditemukan',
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
                    itemCount: transaksiTampil.length,
                    itemBuilder: (context, index) {
                      final transaksi =
                          transaksiTampil[index];

                      return _transaksiCard(
                        transaksi,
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
        onPressed: _tambahTransaksi,
        backgroundColor: const Color(0xFF4F46E5),
        foregroundColor: Colors.white,
        elevation: 5,
        icon: const Icon(
          Icons.add_rounded,
        ),
        label: const Text(
          'Transaksi Baru',
          style: TextStyle(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // CARD TRANSAKSI
  // ==========================================================

  Widget _transaksiCard(
    Map<String, dynamic> transaksi,
  ) {
    final status = transaksi['status'].toString();

    Color statusColor;
    Color statusBackground;

    switch (status) {
      case 'Selesai':
        statusColor = const Color(0xFF10B981);
        statusBackground = const Color(0xFFECFDF5);
        break;

      case 'Dicuci':
        statusColor = const Color(0xFF0891B2);
        statusBackground = const Color(0xFFECFEFF);
        break;

      case 'Disetrika':
        statusColor = const Color(0xFF8B5CF6);
        statusBackground = const Color(0xFFF5F3FF);
        break;

      case 'Siap Diambil':
        statusColor = const Color(0xFF3B82F6);
        statusBackground = const Color(0xFFEFF6FF);
        break;

      default:
        statusColor = const Color(0xFFF59E0B);
        statusBackground = const Color(0xFFFFF7E6);
    }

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
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          // ==================================================
          // KODE + STATUS
          // ==================================================

          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEEF2FF),
                  borderRadius:
                      BorderRadius.circular(9),
                ),
                child: Text(
                  transaksi['kode'],
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF4F46E5),
                  ),
                ),
              ),

              const Spacer(),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: statusBackground,
                  borderRadius:
                      BorderRadius.circular(9),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: statusColor,
                  ),
                ),
              ),

              PopupMenuButton<String>(
                icon: const Icon(
                  Icons.more_vert_rounded,
                  color: Color(0xFF7B8195),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(14),
                ),
                onSelected: (value) {
                  if (value == 'edit') {
                    _editTransaksi(transaksi);
                  }

                  if (value == 'hapus') {
                    _hapusTransaksi(transaksi);
                  }

                  if (value == 'status') {
                    _ubahStatus(transaksi);
                  }
                },
                itemBuilder: (context) {
                  return [
                    const PopupMenuItem(
                      value: 'status',
                      child: Row(
                        children: [
                          Icon(
                            Icons.sync_rounded,
                            size: 20,
                            color: Color(0xFF0891B2),
                          ),
                          SizedBox(width: 10),
                          Text('Ubah Status'),
                        ],
                      ),
                    ),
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

          const SizedBox(height: 15),

          // ==================================================
          // PELANGGAN
          // ==================================================

          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF6366F1),
                      Color(0xFF4F46E5),
                    ],
                  ),
                  borderRadius:
                      BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.person_rounded,
                  color: Colors.white,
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
            ],
          ),

          const SizedBox(height: 15),

          // ==================================================
          // DETAIL
          // ==================================================

          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FC),
              borderRadius:
                  BorderRadius.circular(13),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _detailItem(
                    icon: Icons.scale_rounded,
                    title: 'Berat',
                    value:
                        '${transaksi['berat']} kg',
                  ),
                ),

                Expanded(
                  child: _detailItem(
                    icon: Icons.payments_outlined,
                    title: 'Harga',
                    value:
                        '${_formatRupiah(transaksi['harga'])}/kg',
                  ),
                ),

                Expanded(
                  child: _detailItem(
                    icon: Icons.receipt_long_rounded,
                    title: 'Total',
                    value:
                        _formatRupiah(transaksi['total']),
                    highlight: true,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // DETAIL ITEM
  // ==========================================================

  Widget _detailItem({
    required IconData icon,
    required String title,
    required String value,
    bool highlight = false,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          size: 17,
          color: highlight
              ? const Color(0xFF4F46E5)
              : const Color(0xFF7B8195),
        ),

        const SizedBox(height: 5),

        Text(
          title,
          style: const TextStyle(
            fontSize: 9,
            color: Color(0xFF9CA1B1),
          ),
        ),

        const SizedBox(height: 3),

        Text(
          value,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: highlight
                ? const Color(0xFF4F46E5)
                : const Color(0xFF35394D),
          ),
        ),
      ],
    );
  }

  // ==========================================================
  // TAMBAH TRANSAKSI
  // ==========================================================

  void _tambahTransaksi() {
    String? pelangganTerpilih;
    String? layananTerpilih;
    String statusTerpilih = 'Diproses';

    final beratController =
        TextEditingController();

    final bayarController =
        TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final layanan = layananTerpilih == null
                ? null
                : daftarLayanan.firstWhere(
                    (item) =>
                        item['nama'] ==
                        layananTerpilih,
                  );

            final harga =
                layanan?['harga'] ?? 0;

            final berat =
                double.tryParse(
                      beratController.text
                          .replaceAll(',', '.'),
                    ) ??
                    0;

            final total =
                harga * berat;

            final bayar =
                double.tryParse(
                      bayarController.text,
                    ) ??
                    0;

            final kembalian =
                bayar - total;

            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(24),
              ),

              title: const Text(
                'Transaksi Baru',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                ),
              ),

              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize:
                      MainAxisSize.min,
                  children: [
                    // PELANGGAN
                    DropdownButtonFormField<String>(
                      initialValue:
                          pelangganTerpilih,
                      decoration:
                          _dropdownDecoration(
                        'Pilih Pelanggan',
                        Icons.person_outline_rounded,
                      ),
                      items: daftarPelanggan
                          .map(
                            (pelanggan) =>
                                DropdownMenuItem(
                              value: pelanggan,
                              child:
                                  Text(pelanggan),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setDialogState(() {
                          pelangganTerpilih =
                              value;
                        });
                      },
                    ),

                    const SizedBox(height: 13),

                    // LAYANAN
                    DropdownButtonFormField<String>(
                      initialValue:
                          layananTerpilih,
                      decoration:
                          _dropdownDecoration(
                        'Pilih Layanan',
                        Icons.local_laundry_service_outlined,
                      ),
                      items: daftarLayanan
                          .map(
                            (layanan) =>
                                DropdownMenuItem(
                              value:
                                  layanan['nama']
                                      as String,
                              child: Text(
                                '${layanan['nama']} - ${_formatRupiah(layanan['harga'])}/kg',
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setDialogState(() {
                          layananTerpilih =
                              value;
                        });
                      },
                    ),

                    const SizedBox(height: 13),

                    // BERAT
                    TextField(
                      controller:
                          beratController,
                      keyboardType:
                          const TextInputType
                              .numberWithOptions(
                        decimal: true,
                      ),
                      onChanged: (_) {
                        setDialogState(() {});
                      },
                      decoration:
                          _inputDecoration(
                        'Berat Cucian (kg)',
                        Icons.scale_outlined,
                      ),
                    ),

                    const SizedBox(height: 13),

                    // BAYAR
                    TextField(
                      controller:
                          bayarController,
                      keyboardType:
                          TextInputType.number,
                      onChanged: (_) {
                        setDialogState(() {});
                      },
                      decoration:
                          _inputDecoration(
                        'Uang Dibayar',
                        Icons.payments_outlined,
                      ),
                    ),

                    const SizedBox(height: 15),

                    // TOTAL
                    Container(
                      width: double.infinity,
                      padding:
                          const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color:
                            const Color(0xFFEEF2FF),
                        borderRadius:
                            BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            'Total Pembayaran',
                            style: TextStyle(
                              fontSize: 11,
                              color:
                                  Color(0xFF7B8195),
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            _formatRupiah(
                              total.round(),
                            ),
                            style:
                                const TextStyle(
                              fontSize: 24,
                              fontWeight:
                                  FontWeight.w800,
                              color:
                                  Color(0xFF4F46E5),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // KEMBALIAN
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                      children: [
                        const Text(
                          'Kembalian',
                          style: TextStyle(
                            fontSize: 12,
                            color:
                                Color(0xFF7B8195),
                          ),
                        ),
                        Text(
                          kembalian >= 0
                              ? _formatRupiah(
                                  kembalian.round(),
                                )
                              : 'Uang kurang',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight:
                                FontWeight.w800,
                            color: kembalian >= 0
                                ? const Color(
                                    0xFF10B981,
                                  )
                                : Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              actionsPadding:
                  const EdgeInsets.fromLTRB(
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
                  child:
                      const Text('Batal'),
                ),

                ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(
                      0xFF4F46E5,
                    ),
                    foregroundColor:
                        Colors.white,
                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                        12,
                      ),
                    ),
                  ),
                  onPressed: () {
                    if (pelangganTerpilih ==
                            null ||
                        layananTerpilih ==
                            null ||
                        berat <= 0 ||
                        bayar < total) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Periksa data transaksi',
                          ),
                        ),
                      );

                      return;
                    }

                    final nomor =
                        'TRX-${(daftarTransaksi.length + 1).toString().padLeft(3, '0')}';

                    setState(() {
                      daftarTransaksi.insert(
                        0,
                        {
                          'kode': nomor,
                          'pelanggan':
                              pelangganTerpilih,
                          'layanan':
                              layananTerpilih,
                          'berat': berat,
                          'harga': harga,
                          'total':
                              total.round(),
                          'bayar':
                              bayar.round(),
                          'kembalian':
                              kembalian.round(),
                          'status':
                              statusTerpilih,
                        },
                      );
                    });

                    Navigator.pop(context);

                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Transaksi berhasil dibuat',
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'Simpan Transaksi',
                    style: TextStyle(
                      fontWeight:
                          FontWeight.w700,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ==========================================================
  // EDIT TRANSAKSI
  // ==========================================================

  void _editTransaksi(
    Map<String, dynamic> transaksi,
  ) {
    final beratController =
        TextEditingController(
      text: transaksi['berat'].toString(),
    );

    showDialog(
      context: context,
      builder: (context) {
        String? layananTerpilih =
            transaksi['layanan'];

        return StatefulBuilder(
          builder: (
            context,
            setDialogState,
          ) {
            final layanan =
                daftarLayanan.firstWhere(
              (item) =>
                  item['nama'] ==
                  layananTerpilih,
              orElse: () =>
                  daftarLayanan.first,
            );

            final harga =
                layanan['harga'];

            final berat =
                double.tryParse(
                      beratController.text
                          .replaceAll(',', '.'),
                    ) ??
                    0;

            final total =
                harga * berat;

            return AlertDialog(
              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(24),
              ),

              title: const Text(
                'Edit Transaksi',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                ),
              ),

              content: Column(
                mainAxisSize:
                    MainAxisSize.min,
                children: [
                  DropdownButtonFormField<
                      String>(
                    initialValue:
                        layananTerpilih,
                    decoration:
                        _dropdownDecoration(
                      'Pilih Layanan',
                      Icons.local_laundry_service_outlined,
                    ),
                    items: daftarLayanan
                        .map(
                          (item) =>
                              DropdownMenuItem(
                            value:
                                item['nama']
                                    as String,
                            child: Text(
                              item['nama'],
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setDialogState(() {
                        layananTerpilih =
                            value;
                      });
                    },
                  ),

                  const SizedBox(height: 13),

                  TextField(
                    controller:
                        beratController,
                    keyboardType:
                        const TextInputType
                            .numberWithOptions(
                      decimal: true,
                    ),
                    onChanged: (_) {
                      setDialogState(() {});
                    },
                    decoration:
                        _inputDecoration(
                      'Berat Cucian (kg)',
                      Icons.scale_outlined,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.all(14),
                    decoration:
                        BoxDecoration(
                      color:
                          const Color(
                        0xFFEEF2FF,
                      ),
                      borderRadius:
                          BorderRadius.circular(
                        14,
                      ),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Total Baru',
                          style: TextStyle(
                            fontSize: 11,
                            color:
                                Color(
                              0xFF7B8195,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatRupiah(
                            total.round(),
                          ),
                          style:
                              const TextStyle(
                            fontSize: 23,
                            fontWeight:
                                FontWeight.w800,
                            color:
                                Color(
                              0xFF4F46E5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child:
                      const Text('Batal'),
                ),

                ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(
                      0xFF4F46E5,
                    ),
                    foregroundColor:
                        Colors.white,
                  ),
                  onPressed: () {
                    if (berat <= 0) {
                      return;
                    }

                    setState(() {
                      transaksi['layanan'] =
                          layananTerpilih;

                      transaksi['berat'] =
                          berat;

                      transaksi['harga'] =
                          harga;

                      transaksi['total'] =
                          total.round();
                    });

                    Navigator.pop(context);

                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Transaksi berhasil diperbarui',
                        ),
                      ),
                    );
                  },
                  child:
                      const Text('Simpan'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ==========================================================
  // UBAH STATUS
  // ==========================================================

  void _ubahStatus(
    Map<String, dynamic> transaksi,
  ) {
    final statusList = [
      'Diproses',
      'Dicuci',
      'Disetrika',
      'Siap Diambil',
      'Selesai',
    ];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(24),
          ),

          title: const Text(
            'Ubah Status',
            style: TextStyle(
              fontWeight: FontWeight.w800,
            ),
          ),

          content: Column(
            mainAxisSize:
                MainAxisSize.min,
            children: statusList.map(
              (status) {
                final aktif =
                    transaksi['status'] ==
                        status;

                return ListTile(
                  contentPadding:
                      EdgeInsets.zero,

                  leading: Icon(
                    aktif
                        ? Icons
                            .radio_button_checked
                        : Icons
                            .radio_button_off,
                    color: aktif
                        ? const Color(
                            0xFF4F46E5,
                          )
                        : const Color(
                            0xFF9CA1B1,
                          ),
                  ),

                  title: Text(status),

                  onTap: () {
                    setState(() {
                      transaksi['status'] =
                          status;
                    });

                    Navigator.pop(context);

                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Status diubah menjadi $status',
                        ),
                      ),
                    );
                  },
                );
              },
            ).toList(),
          ),
        );
      },
    );
  }

  // ==========================================================
  // HAPUS TRANSAKSI
  // ==========================================================

  void _hapusTransaksi(
    Map<String, dynamic> transaksi,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(24),
          ),

          title: const Text(
            'Hapus Transaksi?',
            style: TextStyle(
              fontWeight: FontWeight.w800,
            ),
          ),

          content: Text(
            'Apakah kamu yakin ingin menghapus '
            '${transaksi['kode']}?',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child:
                  const Text('Batal'),
            ),

            ElevatedButton(
              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.red,
                foregroundColor:
                    Colors.white,
              ),
              onPressed: () {
                setState(() {
                  daftarTransaksi
                      .remove(transaksi);
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Transaksi berhasil dihapus',
                    ),
                  ),
                );
              },
              child:
                  const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  // ==========================================================
  // INPUT DECORATION
  // ==========================================================

  InputDecoration _inputDecoration(
    String label,
    IconData icon,
  ) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(14),
      ),
      enabledBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(14),
        borderSide:
            const BorderSide(
          color: Color(0xFFE1E4EC),
        ),
      ),
      focusedBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(14),
        borderSide:
            const BorderSide(
          color: Color(0xFF4F46E5),
          width: 2,
        ),
      ),
    );
  }

  InputDecoration _dropdownDecoration(
    String label,
    IconData icon,
  ) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(14),
      ),
      enabledBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(14),
        borderSide:
            const BorderSide(
          color: Color(0xFFE1E4EC),
        ),
      ),
      focusedBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(14),
        borderSide:
            const BorderSide(
          color: Color(0xFF4F46E5),
          width: 2,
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

    for (int i = 0;
        i < angkaString.length;
        i++) {
      if (i > 0 &&
          (angkaString.length - i) % 3 ==
              0) {
        buffer.write('.');
      }

      buffer.write(angkaString[i]);
    }

    return 'Rp${buffer.toString()}';
  }
}