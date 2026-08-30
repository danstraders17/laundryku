import 'package:flutter/material.dart';
import 'pelanggan_page.dart';
import 'layanan_page.dart';
import 'transaksi_page.dart';
import 'riwayat_page.dart';

void main() {
  runApp(const LaundryKuApp());
}

class LaundryKuApp extends StatelessWidget {
  const LaundryKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LaundryKu',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF6F8FC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4F46E5),
          brightness: Brightness.light,
        ),
      ),
      home: const HomePage(),
    );
  }
}

// ============================================================
// HOME PAGE
// ============================================================

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ==================================================
              // HEADER
              // ==================================================

              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF6366F1),
                          Color(0xFF4F46E5),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF4F46E5)
                              .withValues(alpha: 0.25),
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.local_laundry_service_rounded,
                      color: Colors.white,
                      size: 27,
                    ),
                  ),

                  const SizedBox(width: 12),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'LaundryKu',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF171A2B),
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Laundry Management',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF7B8195),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xFFE8EAF1),
                      ),
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.notifications_none_rounded,
                        color: Color(0xFF35394D),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // ==================================================
              // GREETING
              // ==================================================

              const Text(
                'Halo, Zidan 👋',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF171A2B),
                ),
              ),

              const SizedBox(height: 7),

              const Text(
                'Kelola usaha laundry dengan lebih mudah.',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF7B8195),
                ),
              ),

              const SizedBox(height: 24),

              // ==================================================
              // TOTAL TRANSAKSI
              // ==================================================

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF6366F1),
                      Color(0xFF4338CA),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF4F46E5)
                          .withValues(alpha: 0.25),
                      blurRadius: 20,
                      offset: const Offset(0, 9),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(7),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(
                                    alpha: 0.15,
                                  ),
                                  borderRadius:
                                      BorderRadius.circular(9),
                                ),
                                child: const Icon(
                                  Icons.receipt_long_rounded,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                              const SizedBox(width: 9),
                              const Text(
                                'Total Transaksi',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 14),

                          const Text(
                            '48',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 36,
                              fontWeight: FontWeight.w800,
                            ),
                          ),

                          const SizedBox(height: 3),

                          const Text(
                            'Transaksi bulan ini',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.trending_up_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // ==================================================
              // STATISTIK
              // ==================================================

              Row(
                children: [
                  Expanded(
                    child: _statCard(
                      icon: Icons.people_alt_rounded,
                      title: 'Pelanggan',
                      value: '25',
                      iconColor: const Color(0xFF4F46E5),
                      backgroundColor: const Color(0xFFEEF2FF),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _statCard(
                      icon: Icons.local_laundry_service_rounded,
                      title: 'Diproses',
                      value: '12',
                      iconColor: const Color(0xFFF59E0B),
                      backgroundColor: const Color(0xFFFFF7E6),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(
                    child: _statCard(
                      icon: Icons.check_circle_rounded,
                      title: 'Selesai',
                      value: '30',
                      iconColor: const Color(0xFF10B981),
                      backgroundColor: const Color(0xFFECFDF5),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _statCard(
                      icon: Icons.payments_rounded,
                      title: 'Pendapatan',
                      value: 'Rp2,4jt',
                      iconColor: const Color(0xFF8B5CF6),
                      backgroundColor: const Color(0xFFF5F3FF),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // ==================================================
              // MENU UTAMA
              // ==================================================

              const Text(
                'Menu Utama',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF171A2B),
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Pilih menu yang ingin kamu kelola',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF7B8195),
                ),
              ),

              const SizedBox(height: 16),

              // ==================================================
              // MENU BARIS 1
              // ==================================================

              Row(
                children: [
                  Expanded(
                    child: _menuCard(
                      context: context,
                      icon: Icons.people_alt_rounded,
                      title: 'Pelanggan',
                      subtitle: 'Data pelanggan',
                      color: const Color(0xFF4F46E5),
                      backgroundColor: const Color(0xFFEEF2FF),
                      page: const PelangganPage(),
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: _menuCard(
                      context: context,
                      icon: Icons.receipt_long_rounded,
                      title: 'Transaksi',
                      subtitle: 'Kelola transaksi',
                      color: const Color(0xFF0891B2),
                      backgroundColor: const Color(0xFFECFEFF),
                      page: const TransaksiPage(),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // ==================================================
              // MENU BARIS 2
              // ==================================================

              Row(
                children: [
                  Expanded(
                    child: _menuCard(
                      context: context,
                      icon: Icons.local_laundry_service_rounded,
                      title: 'Layanan',
                      subtitle: 'Paket laundry',
                      color: const Color(0xFFF59E0B),
                      backgroundColor: const Color(0xFFFFF7E6),
                      page: const LayananPage(),
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: _menuCard(
                      context: context,
                      icon: Icons.history_rounded,
                      title: 'Riwayat',
                      subtitle: 'Riwayat transaksi',
                      color: const Color(0xFF10B981),
                      backgroundColor: const Color(0xFFECFDF5),
                      page: const RiwayatPage(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // STAT CARD
  // ============================================================

  Widget _statCard({
    required IconData icon,
    required String title,
    required String value,
    required Color iconColor,
    required Color backgroundColor,
  }) {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 22,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            value,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w800,
              color: Color(0xFF171A2B),
            ),
          ),

          const SizedBox(height: 3),

          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF7B8195),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // MENU CARD
  // ============================================================

  Widget _menuCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required Color backgroundColor,
    required Widget page,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => page,
          ),
        );
      },
      child: Container(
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icon,
                color: color,
                size: 24,
              ),
            ),

            const SizedBox(height: 14),

            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Color(0xFF171A2B),
              ),
            ),

            const SizedBox(height: 3),

            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF8A8FA3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}