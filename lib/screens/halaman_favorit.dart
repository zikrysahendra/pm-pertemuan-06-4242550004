import 'package:material_ui/material_ui.dart';

import '../models/destinasi.dart';
import '../widgets/kartu_destinasi.dart';

class HalamanFavorit extends StatelessWidget {
  final List<Destinasi> destinasi;
  final Set<String> favoritIds;
  final ValueChanged<Destinasi> onDestinasiTap;
  final ValueChanged<Destinasi> onFavoriteTap;

  const HalamanFavorit({
    super.key,
    required this.destinasi,
    required this.favoritIds,
    required this.onDestinasiTap,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Memfilter destinasi yang ditandai sebagai favorit.
    final List<Destinasi> daftarFavorit = destinasi
        .where((item) => favoritIds.contains(item.id))
        .toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final double lebar = constraints.maxWidth;

        final int jumlahKolom = lebar < 600
            ? 2
            : lebar < 840
            ? 3
            : 4;

        final double padding = lebar < 600 ? 12 : 20;
        final double jarak = lebar < 600 ? 12 : 16;

        final double lebarArea = lebar - padding * 2;
        final double lebarKartu =
            (lebarArea - jarak * (jumlahKolom - 1)) / jumlahKolom;

        final double tinggiKartu = (lebarKartu * 0.625) + 145;
        final double rasioKartu = (lebarKartu / tinggiKartu).clamp(0.55, 1.0);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(padding, 20, padding, 12),
              child: Text(
                'Destinasi Favorit',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Expanded(
              child: daftarFavorit.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.favorite_border,
                            size: 64,
                            color: theme.colorScheme.secondary,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Belum ada destinasi favorit.',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Tandai destinasi yang ingin kamu kunjungi.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    )
                  : GridView.builder(
                      padding: EdgeInsets.fromLTRB(padding, 8, padding, 24),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: jumlahKolom,
                        crossAxisSpacing: jarak,
                        mainAxisSpacing: jarak,
                        childAspectRatio: rasioKartu,
                      ),
                      itemCount: daftarFavorit.length,
                      itemBuilder: (context, index) {
                        final item = daftarFavorit[index];

                        return KartuDestinasi(
                          destinasi: item,
                          isFavorite: true,
                          onTap: () => onDestinasiTap(item),
                          onFavoriteTap: () => onFavoriteTap(item),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
