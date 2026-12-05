import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../main.dart';
import '../models/stage.dart';
import '../theme/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/character_held_button.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _waveController;
  List<int> _completed = <int>[];

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    )..repeat();
    _load();
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final notifier = GameStateNotifier.instance;
      await notifier.load();
      if (!mounted) return;
      setState(() {
        _completed = List<int>.from(notifier.state.completedStages);
      });
    } catch (e, st) {
      debugPrint('MapScreen _load error: $e\n$st');
    }
  }

  void _goHome() => Navigator.pushReplacementNamed(context, '/home');

  void _selectStage(int number) async {
    await GameStateNotifier.instance.selectStage(number);
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/gameplay');
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive.of(context);
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: AppColors.bgCream,
        body: Stack(
          fit: StackFit.expand,
          children: [
            // Full-screen map background
            Positioned.fill(
              child: SvgPicture.asset(
                'assets/svg/background/MapBG.svg',
                fit: BoxFit.cover,
                placeholderBuilder: (_) => Container(color: AppColors.bgCream),
              ),
            ),

            // Back button (top-left for LTR)
            Positioned(
              top: responsive.h(20),
              left: responsive.w(20),
              child: SizedBox(
                width: responsive.s(160),
                height: responsive.s(160),
                child: CharacterHeldButton(
                  svgAsset: 'assets/svg/ui/backButton.svg',
                  viewBox: '0 0 100 100',
                  width: responsive.s(160),
                  onTap: _goHome,
                ),
              ),
            ),

            // Stage cards row with wave breathing & shadow
            Positioned(
              bottom: responsive.h(250),
              left: 0,
              right: 0,
              child: _stageCardsRow(responsive, screenWidth),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stageCardsRow(Responsive responsive, double screenWidth) {
    if (kStages.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: responsive.s(320),
      child: AnimatedBuilder(
        animation: _waveController,
        builder: (context, _) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: screenWidth),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(kStages.length, (index) {
                  final stage = kStages[index];
                  final completed = _completed.contains(stage.number);

                  // Normalized wave in [-1.0, 1.0], staggered per card index
                  final phase = _waveController.value * 2 * math.pi - (index * 1.1);
                  final wave = math.sin(phase);
                  final breath01 = (wave + 1.0) * 0.5; // 0.0 (inhale low) -> 1.0 (inhale peak)

                  final scale = 0.95 + (0.03 * breath01);           // light zoom: ~0.985 to 1.015 (was 0.96 to 1.04)
                  final yOffset = responsive.s(2.0 - (5.0 * breath01));  // subtle lift: +2px to -2px (was +6px to -6px)
                  final shadowBlur = responsive.s(12.0 + (8.0 * breath01));
                  final shadowDy = responsive.s(4.0 + (3.0 * breath01));
                  final shadowAlpha = 0.10 + (0.06 * breath01);

                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: responsive.w(10)),
                    child: Transform.translate(
                      offset: Offset(0, yOffset),
                      child: Transform.scale(
                        scale: scale,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => _selectStage(stage.number),
                          child: Container(
                            width: responsive.s(190),
                            height: responsive.s(280),
                            decoration: BoxDecoration(
                              color: stage.cardColor
                                  .withValues(alpha: completed ? 0.75 : 1.0),
                              borderRadius:
                                  BorderRadius.circular(responsive.s(24)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black
                                      .withValues(alpha: shadowAlpha),
                                  blurRadius: shadowBlur,
                                  spreadRadius: responsive.s(1.0 * breath01),
                                  offset: Offset(0, shadowDy),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.star,
                                  color: completed
                                      ? const Color(0xFFFFD59E)
                                      : Colors.transparent,
                                  size: responsive.s(36),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${stage.number}',
                                  style: TextStyle(
                                    fontFamily: 'BalooBhaijaan2',
                                    fontSize: responsive.s(56),
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xFF8D6E63),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          );
        },
      ),
    );
  }
}