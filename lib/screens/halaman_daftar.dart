import 'package:material_ui/material_ui.dart';

import '../models/destinasi.dart';
import '../widgets/kartu_destinasi.dart';

class HalamanDaftar extends StatelessWidget {
  final List<Destinasi> destinasi;
  final Set<String> favoritIds;
  final ValueChanged<Destinasi> onDestinasiTap;
  final ValueChanged<Destinasi> onFavoriteTap;

  const HalamanDaftar({
    super.key,
    required this.destinasi,
    required this.favoritIds,
    required this.onDestinasiTap,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Menentukan jumlah kolom berdasarkan lebar tersedia.
            final double lebar = constraints.maxWidth;

            final int jumlahKolom = lebar < 600
                ? 2
                : lebar < 840
                ? 3
                : 4;

            final double paddingHorizontal = lebar < 600 ? 12 : 20;

            final double jarak = lebar < 600 ? 12 : 16;

            // Menghitung lebar setiap kartu.
            final double lebarArea = lebar - (paddingHorizontal * 2);

            final double lebarKartu =
                (lebarArea - jarak * (jumlahKolom - 1)) / jumlahKolom;

            // Tinggi kartu mengikuti lebar yang tersedia.
            final double tinggiKartu = (lebarKartu * 0.625) + 145;

            final double rasioKartu = (lebarKartu / tinggiKartu).clamp(
              0.55,
              1.0,
            );

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Judul halaman.
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    paddingHorizontal,
                    20,
                    paddingHorizontal,
                    12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Jelajahi Sumatera Utara',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Temukan destinasi wisata menarik '
                        'di Sumatera Utara.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),

                // Daftar destinasi.
                Expanded(
                  child: destinasi.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.travel_explore,
                                size: 56,
                                color: theme.colorScheme.secondary,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Belum ada destinasi wisata.',
                                style: theme.textTheme.bodyLarge,
                              ),
                            ],
                          ),
                        )
                      : GridView.builder(
                          padding: EdgeInsets.fromLTRB(
                            paddingHorizontal,
                            8,
                            paddingHorizontal,
                            24,
                          ),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: jumlahKolom,
                                crossAxisSpacing: jarak,
                                mainAxisSpacing: jarak,
                                childAspectRatio: rasioKartu,
                              ),
                          itemCount: destinasi.length,
                          itemBuilder: (context, index) {
                            final item = destinasi[index];

                            return KartuDestinasi(
                              destinasi: item,
                              isFavorite: favoritIds.contains(item.id),
                              onTap: () => onDestinasiTap(item),
                              onFavoriteTap: () => onFavoriteTap(item),
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
