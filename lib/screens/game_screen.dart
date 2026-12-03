import 'package:material_ui/material_ui.dart';

import '../app_scope.dart';
import '../data/constellations.dart';
import '../game/game_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/constellation_card.dart';
import '../widgets/starfield.dart';
import '../widgets/tube_widget.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key, required this.levelNumber});

  final int levelNumber;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final GameController _controller;
  bool _winHandled = false;

  @override
  void initState() {
    super.initState();
    _controller = GameController()..loadLevel(widget.levelNumber);
    _controller.addListener(_onUpdate);
  }

  void _onUpdate() {
    if (_controller.isWon && !_winHandled) {
      _winHandled = true;
      _handleWin();
    }
    setState(() {});
  }

  Future<void> _handleWin() async {
    final scope = AppScope.of(context);
    await scope.audio.win();
    await scope.haptics.medium();
    await scope.progress.completeLevel(_controller.level!.levelNumber);
    if (!mounted) return;
    await showGeneralDialog<void>(
      context: context,
      barrierDismissible: false,
      barrierLabel: 'Win',
      barrierColor: Colors.black54,
      pageBuilder: (ctx, a, b) {
        final level = _controller.level!.levelNumber;
        final def = constellationForLevel(level);
        final lit = scope.progress.progress.starsLitInConstellation(def.id);
        return Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 28),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.navyMid,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.accent.withValues(alpha: 0.4)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Constellation star lit!',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Level $level cleared in ${_controller.moves} moves',
                    style: const TextStyle(color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 140,
                    width: double.infinity,
                    child: ConstellationCardView(
                      def: def,
                      starsLit: lit,
                      compact: true,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(ctx).pop();
                            Navigator.of(context).pop();
                          },
                          child: const Text('Map'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton(
                          onPressed: () {
                            Navigator.of(ctx).pop();
                            final next = level + 1;
                            if (next > kTotalLevels) {
                              Navigator.of(context).pop();
                              return;
                            }
                            setState(() {
                              _winHandled = false;
                              _controller.loadLevel(next);
                            });
                          },
                          child: const Text('Next'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.removeListener(_onUpdate);
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onTubeTap(int index) async {
    final before = _controller.selectedIndex;
    final movesBefore = _controller.moves;
    _controller.tapTube(index);
    final scope = AppScope.of(context);
    if (_controller.moves > movesBefore) {
      await scope.audio.pour();
      await scope.haptics.light();
    } else if (_controller.selectedIndex != null &&
        _controller.selectedIndex != before) {
      await scope.audio.pick();
      await scope.haptics.selection();
    }
  }

  @override
  Widget build(BuildContext context) {
    final level = _controller.level;
    if (level == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: StarfieldBackground(
        speed: 0.4,
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(Icons.arrow_back),
                    ),
                    Expanded(
                      child: Text(
                        'Level ${level.levelNumber}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              Text(
                'Moves ${_controller.moves}',
                style: const TextStyle(color: AppColors.textMuted),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ColorLegend(colorCount: level.colorCount),
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        for (var i = 0; i < level.tubes.length; i++) ...[
                          if (i > 0) const SizedBox(width: 10),
                          TubeWidget(
                            tube: level.tubes[i],
                            selected: _controller.selectedIndex == i,
                            onTap: () => _onTubeTap(i),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _controller.canUndo
                            ? () {
                                _controller.undo();
                                AppScope.of(context).haptics.selection();
                              }
                            : null,
                        icon: const Icon(Icons.undo),
                        label: const Text('Undo'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          _winHandled = false;
                          _controller.restart();
                          AppScope.of(context).haptics.selection();
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text('Restart'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
