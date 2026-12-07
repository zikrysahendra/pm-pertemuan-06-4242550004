import 'package:flutter_test/flutter_test.dart';
import 'package:tugas_rutin_6_wisata_sumut/main.dart';

void main() {
  testWidgets('Jelajah Sumut berhasil menampilkan halaman daftar wisata', (
    WidgetTester tester,
  ) async {
    // Menjalankan aplikasi Jelajah Sumut.
    await tester.pumpWidget(const JelajahSumutApp());

    // Menunggu proses pembangunan tampilan selesai.
    await tester.pumpAndSettle();

    // Memastikan judul halaman daftar wisata tampil.
    expect(find.text('Jelajahi Sumatera Utara'), findsOneWidget);
  });
}
