import 'package:flutter/material.dart';

/// Data for a single rescue stage, mirrored from locales/ar.json.
class Stage {
  const Stage({
    required this.number,
    required this.name,
    required this.sound,
    required this.hidingSpot,
    required this.cardColor,
    required this.characterAsset,
  });

  final int number;
  final String name;
  final String sound;
  final String hidingSpot;
  final Color cardColor;
  final String characterAsset;

  /// Arabic-indic numeral equivalent used on the stage cards (١-٥).
  String get arabicNumber => const ['١', '٢', '٣', '٤', '٥'][number - 1];
}

/// All five progressive stages from agents.md / locales/ar.json.
const List<Stage> kStages = [
  Stage(
    number: 1,
    name: 'الخروف الصغير',
    sound: 'baa',
    hidingSpot: 'bush',
    cardColor: Color(0xFFFFD59E),
    characterAsset: 'assets/svg/characters/baby-lamb.svg',
  ),
  Stage(
    number: 2,
    name: 'الكتكوت الصغير',
    sound: 'cheep',
    hidingSpot: 'haystack',
    cardColor: Color(0xFFFFE082),
    characterAsset: 'assets/svg/characters/baby-chick.svg',
  ),
  Stage(
    number: 3,
    name: 'البطة الصغيرة',
    sound: 'quack',
    hidingSpot: 'pond-reeds',
    cardColor: Color(0xFFC8E6C9),
    characterAsset: 'assets/svg/characters/baby-duckling.svg',
  ),
  Stage(
    number: 4,
    name: 'العجل الصغير',
    sound: 'moo',
    hidingSpot: 'barn-door',
    cardColor: Color(0xFF80CBC4),
    characterAsset: 'assets/svg/characters/baby-calf.svg',
  ),
  Stage(
    number: 5,
    name: 'المهر الصغير',
    sound: 'neigh',
    hidingSpot: 'fence',
    cardColor: Color(0xFFFFCCBC),
    characterAsset: 'assets/svg/characters/baby-pony.svg',
  ),
];