import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screens/home_screen.dart';
import 'screens/map_screen.dart';
import 'screens/gameplay_screen.dart';
import 'theme/app_colors.dart';
import 'theme/app_text_styles.dart';

const String _gameStateKey = 'animalFriendsRescue';

/// Centralized game state mirrored from the original HTML/JS version.
class GameState {
  const GameState({
    this.currentScreen = 'HOME',
    this.selectedStage = 1,
    this.completedStages = const [],
    this.stars = 0,
  });

  final String currentScreen;
  final int selectedStage;
  final List<int> completedStages;
  final int stars;

  factory GameState.fromJson(Map<String, dynamic> json) => GameState(
        currentScreen: json['currentScreen'] as String? ?? 'HOME',
        selectedStage: json['selectedStage'] as int? ?? 1,
        completedStages:
            (json['completedStages'] as List<dynamic>?)
                    ?.map((e) => e as int)
                    .toList() ??
                const [],
        stars: json['stars'] as int? ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'currentScreen': currentScreen,
        'selectedStage': selectedStage,
        'completedStages': completedStages,
        'stars': stars,
      };

  GameState copyWith({
    String? currentScreen,
    int? selectedStage,
    List<int>? completedStages,
    int? stars,
  }) =>
      GameState(
        currentScreen: currentScreen ?? this.currentScreen,
        selectedStage: selectedStage ?? this.selectedStage,
        completedStages: completedStages ?? this.completedStages,
        stars: stars ?? this.stars,
      );
}

/// Persists/retrieves [GameState] via SharedPreferences (localStorage equivalent).
class StorageService {
  const StorageService._();

  static Future<GameState> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_gameStateKey);
    if (raw != null) {
      try {
        return GameState.fromJson(jsonDecode(raw) as Map<String, dynamic>);
      } catch (_) {
        // ignore parse errors, return defaults
      }
    }
    return const GameState();
  }

  static Future<void> save(GameState state) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_gameStateKey, jsonEncode(state.toJson()));
  }
}

/// Shared, in-memory game state with change notification.
class GameStateNotifier extends ChangeNotifier {
  GameStateNotifier(this._state);

  GameState _state;

  GameState get state => _state;

  static GameStateNotifier? _instance;

  static GameStateNotifier get instance {
    return _instance ??= GameStateNotifier(const GameState());
  }

  Future<void> load() async {
    _state = await StorageService.load();
    notifyListeners();
  }

  Future<void> _persist(GameState next) async {
    _state = next;
    notifyListeners();
    await StorageService.save(next);
  }

  Future<void> selectStage(int stage) =>
      _persist(_state.copyWith(selectedStage: stage));

  Future<void> completeStage(int stage) async {
    final completed = {..._state.completedStages, stage}.toList()..sort();
    await _persist(
      _state.copyWith(
        completedStages: completed,
        stars: _state.stars + 1,
      ),
    );
  }

  Future<void> reset() => _persist(const GameState());
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AnimalFriendsRescueApp());
}

class AnimalFriendsRescueApp extends StatelessWidget {
  const AnimalFriendsRescueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'صغار الحيوانات',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.mintPrimary,
          primary: AppColors.mintPrimary,
          surface: AppColors.bgCream,
        ),
        scaffoldBackgroundColor: AppColors.bgCream,
        fontFamily: AppTextStyles.arabicFont,
      ),
      // RTL layout throughout — Arabic is the primary language.
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child ?? const SizedBox.shrink(),
      ),
      home: const HomeScreen(),
      routes: {
        '/home': (context) => const HomeScreen(),
        '/map': (context) => const MapScreen(),
        '/gameplay': (context) => const GameplayScreen(),
      },
    );
  }
}