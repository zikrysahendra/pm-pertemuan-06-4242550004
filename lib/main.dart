import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'models/destinasi.dart';
import 'router/app_router.dart';

void main() {
  runApp(const JelajahSumutApp());
}

class JelajahSumutApp extends StatefulWidget {
  const JelajahSumutApp({super.key});

  @override
  State<JelajahSumutApp> createState() => _JelajahSumutAppState();
}

class _JelajahSumutAppState extends State<JelajahSumutApp> {
  // Menyimpan ID destinasi yang ditandai sebagai favorit.
  late final ValueNotifier<Set<String>> _favoritIds;

  // Router dibuat satu kali selama aplikasi berjalan.
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();

    _favoritIds = ValueNotifier<Set<String>>({});

    _router = buatRouter(favoritIds: _favoritIds, onFavoriteTap: _ubahFavorit);
  }

  // Menambahkan atau menghapus destinasi dari favorit.
  void _ubahFavorit(Destinasi destinasi) {
    final Set<String> dataBaru = Set<String>.from(_favoritIds.value);

    if (!dataBaru.add(destinasi.id)) {
      dataBaru.remove(destinasi.id);
    }

    _favoritIds.value = dataBaru;
  }

  @override
  void dispose() {
    _router.dispose();
    _favoritIds.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Jelajah Sumut',
      debugShowCheckedModeBanner: false,

      // Tema Material 3 aplikasi.
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF287D76)),
      ),

      routerConfig: _router,
    );
  }
}
