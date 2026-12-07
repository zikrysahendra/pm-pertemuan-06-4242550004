import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/foundation.dart';

import '../data/data_destinasi.dart';
import '../models/destinasi.dart';
import '../screens/kerangka_halaman.dart';
import '../screens/halaman_daftar.dart';
import '../screens/halaman_favorit.dart';
import '../screens/halaman_detail.dart';
import '../screens/halaman_tidak_ditemukan.dart';

GoRouter buatRouter({
  required ValueListenable<Set<String>> favoritIds,
  required ValueChanged<Destinasi> onFavoriteTap,
}) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          // Menentukan tab aktif berdasarkan alamat halaman.
          final int selectedIndex = state.matchedLocation == '/favorit' ? 1 : 0;

          return KerangkaHalaman(
            selectedIndex: selectedIndex,
            onDestinationSelected: (index) {
              context.go(index == 0 ? '/' : '/favorit');
            },
            child: child,
          );
        },
        routes: [
          // Halaman daftar seluruh destinasi.
          GoRoute(
            path: '/',
            builder: (context, state) {
              return ValueListenableBuilder<Set<String>>(
                valueListenable: favoritIds,
                builder: (context, ids, _) {
                  return HalamanDaftar(
                    destinasi: daftarDestinasi,
                    favoritIds: ids,
                    onDestinasiTap: (item) {
                      context.go('/destinasi/${item.id}');
                    },
                    onFavoriteTap: onFavoriteTap,
                  );
                },
              );
            },
          ),

          // Halaman destinasi favorit.
          GoRoute(
            path: '/favorit',
            builder: (context, state) {
              return ValueListenableBuilder<Set<String>>(
                valueListenable: favoritIds,
                builder: (context, ids, _) {
                  return HalamanFavorit(
                    destinasi: daftarDestinasi,
                    favoritIds: ids,
                    onDestinasiTap: (item) {
                      context.go('/destinasi/${item.id}');
                    },
                    onFavoriteTap: onFavoriteTap,
                  );
                },
              );
            },
          ),

          // Detail destinasi menggunakan path parameter.
          GoRoute(
            path: '/destinasi/:id',
            builder: (context, state) {
              final String id = state.pathParameters['id'] ?? '';

              final Destinasi? destinasi = cariDestinasi(id);

              // Jika ID tidak ditemukan, tampilkan halaman khusus.
              if (destinasi == null) {
                return const HalamanTidakDitemukan();
              }

              return ValueListenableBuilder<Set<String>>(
                valueListenable: favoritIds,
                builder: (context, ids, _) {
                  return HalamanDetail(
                    destinasi: destinasi,
                    isFavorite: ids.contains(destinasi.id),
                    onFavoriteTap: () {
                      onFavoriteTap(destinasi);
                    },
                  );
                },
              );
            },
          ),
        ],
      ),
    ],
  );
}

// Mencari destinasi berdasarkan ID.
Destinasi? cariDestinasi(String id) {
  for (final destinasi in daftarDestinasi) {
    if (destinasi.id == id) {
      return destinasi;
    }
  }

  return null;
}
