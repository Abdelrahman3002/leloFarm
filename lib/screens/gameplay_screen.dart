import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../main.dart';
import '../models/stage.dart';
import '../theme/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/character_held_button.dart';

class GameplayScreen extends StatefulWidget {
  const GameplayScreen({super.key});

  @override
  State<GameplayScreen> createState() => _GameplayScreenState();
}

class _GameplayScreenState extends State<GameplayScreen>
    with SingleTickerProviderStateMixin {
  late final Stage _stage;
  late final AudioPlayer _audioPlayer;
  late final AnimationController _breatheController;
  bool _rescued = false;
  bool _soundPlaying = false;

  @override
  void initState() {
    super.initState();
    final notifier = GameStateNotifier.instance;
    _stage = kStages.firstWhere((s) => s.number == notifier.state.selectedStage);
    _audioPlayer = AudioPlayer();
    _breatheController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _breatheController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _playSound() async {
    if (_soundPlaying) return;
    _soundPlaying = true;
    try {
      await _audioPlayer.play(AssetSource('audio/ui/click.mp3'));
    } catch (_) {
    } finally {
      _soundPlaying = false;
    }
  }

  Future<void> _rescue() async {
    if (_rescued) return;
    _rescued = true;

    try {
      await _audioPlayer.play(AssetSource('audio/ui/success.mp3'));
    } catch (_) {}

    await GameStateNotifier.instance.completeStage(_stage.number);
    _showCelebration();
  }

  void _showCelebration() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => _CelebrationOverlay(
        stage: _stage,
        onNext: () {
          Navigator.pop(context);
          _nextStage();
        },
        onMap: () {
          Navigator.pop(context);
          Navigator.pushReplacementNamed(context, '/map');
        },
      ),
    );
  }

  void _nextStage() {
    final next = _stage.number + 1;
    if (next <= kStages.length) {
      GameStateNotifier.instance.selectStage(next);
      Navigator.pushReplacementNamed(context, '/gameplay');
    } else {
      Navigator.pushReplacementNamed(context, '/map');
    }
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive.of(context);
    return Scaffold(
      backgroundColor: AppColors.bgCream,
      body: Stack(
        children: [
          // Full-screen farm background
          Positioned.fill(
            child: SvgPicture.asset(
              'assets/svg/background/BG.svg',
              fit: BoxFit.cover,
              placeholderBuilder: (_) => Container(color: AppColors.bgCream),
            ),
          ),

          // HUD star counter
          Positioned(
            top: responsive.h(24),
            left: responsive.w(24),
            child: StarCounter(
              earned: GameStateNotifier.instance.state.stars,
            ),
          ),

          // Instruction header
          Positioned(
            top: responsive.h(60),
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: responsive.symmetric(horizontal: 32, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(responsive.s(40)),
                  border: Border.all(
                    color: const Color(0xFFD7CCC8),
                    width: responsive.s(2),
                  ),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black12,
                        blurRadius: responsive.s(12),
                        offset: Offset(0, responsive.s(4))),
                  ],
                ),
                child: Text(
                  'اسمع النداء',
                  style: TextStyle(
                    fontFamily: 'BalooBhaijaan2',
                    fontSize: responsive.s(28),
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF8D6E63),
                  ),
                ),
              ),
            ),
          ),

          // Hiding spot (center)
          Center(
            child: _HidingSpot(stage: _stage, breathe: _breatheController),
          ),

          // Bunny guide (bottom corner)
          Positioned(
            bottom: responsive.h(20),
            right: responsive.w(20),
            child: _BunnyGuide(breathe: _breatheController),
          ),

          // Sound button (Chick-held) - bottom left area
          Positioned(
            bottom: responsive.h(80),
            left: responsive.w(60),
            child: CharacterHeldButton(
              svgAsset: 'assets/svg/characters/baby-chick.svg',
              viewBox: '0 0 100 100',
              width: responsive.s(120),
              height: responsive.s(120),
              onTap: _playSound,
              elevation: 0.5,
              shadowColor: AppColors.apricot,
            ),
          ),

          // Rescue button (Target animal-held) - bottom right area
          Positioned(
            bottom: responsive.h(80),
            right: responsive.w(60),
            child: CharacterHeldButton(
              svgAsset: _stage.characterAsset,
              viewBox: '0 0 100 100',
              width: responsive.s(120),
              height: responsive.s(120),
              onTap: _rescue,
              elevation: 0.5,
              shadowColor: AppColors.mintPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _HidingSpot extends StatelessWidget {
  const _HidingSpot({required this.stage, required this.breathe});

  final Stage stage;
  final AnimationController breathe;

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive.of(context);
    return AnimatedBuilder(
      animation: breathe,
      builder: (context, child) {
        final scale = 1 + 0.03 * (0.5 - 0.5 * breathe.value * 2);
        return Transform.scale(
          scale: scale,
          child: SizedBox(
            width: responsive.s(200),
            height: responsive.s(200),
            child: SvgPicture.asset(
              stage.characterAsset,
              fit: BoxFit.contain,
              placeholderBuilder: (_) => Container(),
            ),
          ),
        );
      },
    );
  }
}

class _BunnyGuide extends StatelessWidget {
  const _BunnyGuide({required this.breathe});

  final AnimationController breathe;

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive.of(context);
    return AnimatedBuilder(
      animation: breathe,
      builder: (context, child) {
        final scale = 1 + 0.05 * (0.5 - 0.5 * breathe.value * 2);
        return Transform.scale(
          scale: scale,
          child: SvgPicture.asset(
            'assets/svg/characters/baby-bunny.svg',
            width: responsive.s(140),
            height: responsive.s(140),
            fit: BoxFit.contain,
            placeholderBuilder: (_) => Container(),
          ),
        );
      },
    );
  }
}

/// Celebration overlay shown after a successful rescue.
class _CelebrationOverlay extends StatelessWidget {
  const _CelebrationOverlay({
    required this.stage,
    required this.onNext,
    required this.onMap,
  });

  final Stage stage;
  final VoidCallback onNext;
  final VoidCallback onMap;

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive.of(context);
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: responsive.all(32),
        decoration: BoxDecoration(
          color: AppColors.bgCream,
          borderRadius: BorderRadius.circular(responsive.s(32)),
          boxShadow: [
            BoxShadow(
                color: Colors.black12,
                blurRadius: responsive.s(24),
                offset: Offset(0, responsive.s(8))),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'أحسنت!',
              style: TextStyle(
                fontFamily: 'BalooBhaijaan2',
                fontSize: responsive.s(40),
                fontWeight: FontWeight.w700,
                color: Color(0xFF80CBC4),
              ),
            ),
            SizedBox(height: responsive.h(16)),
            SvgPicture.asset(
              stage.characterAsset,
              width: responsive.s(180),
              height: responsive.s(180),
              fit: BoxFit.contain,
              placeholderBuilder: (_) => Container(),
            ),
            SizedBox(height: responsive.h(24)),
            Text(
              'أنقذت ${stage.name}!',
              style: TextStyle(
                fontFamily: 'BalooBhaijaan2',
                fontSize: responsive.s(24),
                fontWeight: FontWeight.w700,
                color: Color(0xFF8D6E63),
              ),
            ),
            SizedBox(height: responsive.h(32)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _CelebrationButton(
                  label: 'الخريطة',
                  color: AppColors.apricot,
                  onTap: onMap,
                ),
                SizedBox(width: responsive.w(16)),
                if (stage.number < 5)
                  _CelebrationButton(
                    label: 'التالي',
                    color: AppColors.mintPrimary,
                    onTap: onNext,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CelebrationButton extends StatelessWidget {
  const _CelebrationButton({
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive.of(context);
    return SizedBox(
      width: responsive.s(140),
      height: responsive.s(56),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(responsive.s(28)),
          ),
          elevation: responsive.s(4),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'BalooBhaijaan2',
            fontSize: responsive.s(20),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}