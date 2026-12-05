import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../main.dart';
import '../theme/app_colors.dart';
import '../utils/responsive.dart';
import '../widgets/character_held_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    GameStateNotifier.instance.load();
  }

  void _navigateToMap() {
    Navigator.pushReplacementNamed(context, '/map');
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
              'assets/svg/background/MainScreen.svg',
              fit: BoxFit.cover,
              placeholderBuilder: (_) => Container(color: AppColors.bgCream),
            ),
          ),

          // Center content: Bunny holding Play button
          Center(
            child: Padding(
              padding: EdgeInsets.only(bottom: responsive.h(50)),
              child: CharacterHeldButton(
                svgAsset: 'assets/svg/ui/StartButton.svg',
                viewBox: '0 0 1376 768',
                width: responsive.s(470),
                onTap: _navigateToMap,
              ),
            ),
          ),
        ],
      ),
    );
  }
}