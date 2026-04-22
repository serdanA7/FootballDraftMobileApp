import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/db/app_database.dart';
import 'data/repository/draft_repository.dart';
import 'viewmodels/draft_viewmodel.dart';
import 'viewmodels/player_viewmodel.dart';

import 'screens/home_screen.dart';
import 'screens/draft_builder_screen.dart';
import 'screens/saved_drafts_screen.dart';
import 'screens/draft_detail_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  final db = AppDatabase();
  final repository = DraftRepository(db: db); // Pass DB
  final viewModel = DraftViewModel(repository);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: viewModel),
        ChangeNotifierProvider(create: (_) => PlayerViewModel(db)..loadPlayers()),
        // If we needed to provide the DB or Repo directly, we could:
        // Provider.value(value: db),
        // Provider.value(value: repository),
      ],
      child: const FootballDraftBuilderApp(),
    ),
  );
}

class FootballDraftBuilderApp extends StatelessWidget {
  const FootballDraftBuilderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Football Draft Builder',
      theme: ThemeData.dark().copyWith(
        colorScheme: const ColorScheme.dark(
          primary: Colors.greenAccent,
          secondary: Colors.green,
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
        cardColor: const Color(0xFF1E1E1E),
      ),
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName: (ctx) => const HomeScreen(),
        DraftBuilderScreen.routeName: (ctx) => const DraftBuilderScreen(),
        SavedDraftsScreen.routeName: (ctx) => const SavedDraftsScreen(),
        DraftDetailScreen.routeName: (ctx) => const DraftDetailScreen(),
      },
    );
  }
}


