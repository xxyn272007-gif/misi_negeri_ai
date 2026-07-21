import 'package:flutter/material.dart';

class OnboardingItem {
  final IconData icon;
  final String title;
  final String description;

  const OnboardingItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}

const onboardingItems = [
  OnboardingItem(
    icon: Icons.school,
    title: 'Persiapkan Karier Impianmu',
    description:
        'Belajar dan berlatih untuk menghadapi seleksi kedinasan, CPNS, BUMN, dan karier lainnya.',
  ),
  OnboardingItem(
    icon: Icons.psychology,
    title: 'Belajar Bersama AI',
    description:
        'Dapatkan bimbingan belajar dan latihan soal yang disesuaikan dengan kebutuhanmu.',
  ),
  OnboardingItem(
    icon: Icons.emoji_events,
    title: 'Capai Targetmu',
    description:
        'Pantau progres belajar dan raih hasil terbaik untuk masa depanmu.',
  ),
];