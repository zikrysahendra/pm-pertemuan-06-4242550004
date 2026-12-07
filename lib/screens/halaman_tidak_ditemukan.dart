import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HalamanTidakDitemukan extends StatelessWidget {
  const HalamanTidakDitemukan({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.travel_explore,
              size: 76,
              color: theme.colorScheme.secondary,
            ),
            const SizedBox(height: 20),
            Text(
              'Destinasi Tidak Ditemukan',
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Maaf, destinasi yang kamu cari tidak tersedia '
              'dalam daftar wisata Jelajah Sumut.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () {
                context.go('/');
              },
              icon: const Icon(Icons.home_outlined),
              label: const Text('Kembali ke Jelajah'),
            ),
          ],
        ),
      ),
    );
  }
}
