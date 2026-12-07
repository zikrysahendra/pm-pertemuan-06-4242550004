import 'package:material_ui/material_ui.dart';

import '../models/destinasi.dart';

class HalamanDetail extends StatelessWidget {
  final Destinasi destinasi;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const HalamanDetail({
    super.key,
    required this.destinasi,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  // Tampilan ilustrasi destinasi menggunakan Stack.
  Widget _buildGambar(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: AspectRatio(
        aspectRatio: 4 / 3,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              color: destinasi.warna.withValues(alpha: 0.15),
              child: Icon(destinasi.ikon, size: 110, color: destinasi.warna),
            ),

            // Label kategori berada di atas ilustrasi.
            Positioned(
              top: 16,
              left: 16,
              child: Chip(
                backgroundColor: theme.colorScheme.surface,
                label: Text(destinasi.kategori),
              ),
            ),

            // Ikon dekoratif di bagian kanan bawah.
            Positioned(
              bottom: 12,
              right: 12,
              child: Icon(
                Icons.explore_outlined,
                size: 32,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Menampilkan informasi lengkap destinasi.
  Widget _buildInformasi(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          destinasi.kategori.toUpperCase(),
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          destinasi.nama,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Icon(Icons.location_on_outlined, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                destinasi.kabupatenKota,
                style: theme.textTheme.bodyLarge,
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        Text(
          'Tentang Destinasi',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        Text(destinasi.deskripsi, style: theme.textTheme.bodyLarge),

        const SizedBox(height: 24),

        Card(
          child: ListTile(
            leading: Icon(
              Icons.confirmation_number_outlined,
              color: theme.colorScheme.primary,
            ),
            title: const Text('Informasi Tiket'),
            subtitle: Text(destinasi.hargaTiket),
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: onFavoriteTap,
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            label: Text(
              isFavorite ? 'Hapus dari Favorit' : 'Tambahkan ke Favorit',
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWide = constraints.maxWidth >= 700;

        final gambar = _buildGambar(context);
        final informasi = _buildInformasi(context);

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: isWide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 6, child: gambar),
                            const SizedBox(width: 24),
                            Expanded(flex: 5, child: informasi),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            gambar,
                            const SizedBox(height: 20),
                            informasi,
                          ],
                        ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
