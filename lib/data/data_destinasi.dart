import 'package:material_ui/material_ui.dart';

import '../models/destinasi.dart';

const List<Destinasi> daftarDestinasi = [
  Destinasi(
    id: 'danau-toba',
    nama: 'Danau Toba',
    kabupatenKota: 'Kabupaten Samosir',
    kategori: 'Alam',
    deskripsi:
        'Danau vulkanik terbesar di Indonesia yang terkenal '
        'dengan keindahan alam dan Pulau Samosir.',
    hargaTiket: 'Rp10.000 (contoh)',
    ikon: Icons.landscape,
    warna: Color(0xFF287DA8),
  ),

  Destinasi(
    id: 'bukit-lawang',
    nama: 'Bukit Lawang',
    kabupatenKota: 'Kabupaten Langkat',
    kategori: 'Ekowisata',
    deskripsi:
        'Kawasan wisata alam yang terkenal dengan hutan tropis '
        'dan habitat orangutan Sumatera.',
    hargaTiket: 'Rp5.000 (contoh)',
    ikon: Icons.forest,
    warna: Color(0xFF39845A),
  ),

  Destinasi(
    id: 'berastagi',
    nama: 'Berastagi',
    kabupatenKota: 'Kabupaten Karo',
    kategori: 'Pegunungan',
    deskripsi:
        'Kawasan dataran tinggi dengan udara sejuk, '
        'pemandangan Gunung Sibayak, dan pasar buah.',
    hargaTiket: 'Gratis',
    ikon: Icons.terrain,
    warna: Color(0xFF9B7146),
  ),

  Destinasi(
    id: 'istana-maimun',
    nama: 'Istana Maimun',
    kabupatenKota: 'Kota Medan',
    kategori: 'Budaya',
    deskripsi:
        'Bangunan bersejarah peninggalan Kesultanan Deli '
        'dengan arsitektur Melayu, Islam, dan Eropa.',
    hargaTiket: 'Rp10.000 (contoh)',
    ikon: Icons.account_balance,
    warna: Color(0xFFB28A27),
  ),

  Destinasi(
    id: 'sipiso-piso',
    nama: 'Air Terjun Sipiso-piso',
    kabupatenKota: 'Kabupaten Karo',
    kategori: 'Air Terjun',
    deskripsi:
        'Air terjun tinggi dengan pemandangan alam '
        'yang menghadap kawasan Danau Toba.',
    hargaTiket: 'Rp7.000 (contoh)',
    ikon: Icons.waterfall_chart,
    warna: Color(0xFF358FAD),
  ),

  Destinasi(
    id: 'lumban-bulbul',
    nama: 'Pantai Lumban Bulbul',
    kabupatenKota: 'Kabupaten Toba',
    kategori: 'Pantai',
    deskripsi:
        'Destinasi wisata tepi Danau Toba dengan suasana '
        'pantai yang cocok untuk bersantai bersama keluarga.',
    hargaTiket: 'Rp5.000 (contoh)',
    ikon: Icons.beach_access,
    warna: Color(0xFF398C85),
  ),
];
