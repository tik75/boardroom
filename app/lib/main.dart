import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const _walnut = Color(0xFF38251D);
const _ivory = Color(0xFFFFF4DF);
const _ebony = Color(0xFF211914);
const _brass = Color(0xFFE0B76A);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const BoardroomApp());
}

class BoardroomApp extends StatelessWidget {
  const BoardroomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Boardroom',
      theme: ThemeData(
        colorScheme: const ColorScheme.dark(
          primary: _brass,
          onPrimary: _ebony,
          surface: _walnut,
          onSurface: _ivory,
        ),
        scaffoldBackgroundColor: _walnut,
      ),
      home: const _GameSelectionScreen(),
    );
  }
}

class _GameSelectionScreen extends StatelessWidget {
  const _GameSelectionScreen();

  static const _plannedGames = ["Nine Men's Morris", 'Checkers', 'Chess', 'Go'];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 960),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final columnCount = constraints.maxWidth >= 560 ? 2 : 1;
                  const gap = 12.0;
                  final cardWidth =
                      (constraints.maxWidth - gap * (columnCount - 1)) /
                      columnCount;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          'Boardroom',
                          style: textTheme.headlineLarge?.copyWith(
                            color: _ivory,
                            fontFamily: 'serif',
                          ),
                        ),
                      ),
                      Text('Choose a game', style: textTheme.titleMedium),
                      const SizedBox(height: 16),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(48, 56),
                          padding: const EdgeInsets.all(16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) => const _BackgammonScreen(),
                            ),
                          );
                        },
                        child: Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'Backgammon',
                                style: TextStyle(fontSize: 18),
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Icon(Icons.arrow_forward),
                          ],
                        ),
                      ),
                      const SizedBox(height: gap),
                      Wrap(
                        spacing: gap,
                        runSpacing: gap,
                        children: [
                          for (final game in _plannedGames)
                            SizedBox(
                              width: cardWidth,
                              child: _PlannedGameTile(game: game),
                            ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PlannedGameTile extends StatelessWidget {
  const _PlannedGameTile({required this.game});

  final String game;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return MergeSemantics(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: _ebony,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(game, style: textTheme.titleMedium),
              Text(
                'Planned',
                style: textTheme.labelMedium?.copyWith(color: _brass),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BackgammonScreen extends StatelessWidget {
  const _BackgammonScreen();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Backgammon')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    'Backgammon placeholder',
                    textAlign: TextAlign.center,
                    style: textTheme.headlineSmall,
                  ),
                ),
                const SizedBox(height: 8),
                const Text('Gameplay is coming in a later version.'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
