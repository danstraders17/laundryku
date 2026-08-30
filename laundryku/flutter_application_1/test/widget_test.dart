import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets(
    'LaundryKu berhasil ditampilkan',
    (WidgetTester tester) async {
      await tester.pumpWidget(const LaundryKuApp());

      // Memastikan judul aplikasi tampil
      expect(find.text('LaundryKu'), findsOneWidget);

      // Memastikan teks sambutan tampil
      expect(find.text('Selamat Datang 👋'), findsOneWidget);

      // Memastikan menu utama tampil
      expect(find.text('Data Pelanggan'), findsOneWidget);
      expect(find.text('Layanan Laundry'), findsOneWidget);
      expect(find.text('Riwayat Transaksi'), findsOneWidget);

      // "Transaksi" muncul 2 kali:
      // 1. Pada statistik
      // 2. Pada menu utama
      expect(find.text('Transaksi'), findsNWidgets(2));
    },
  );
}