import 'package:flutter/material.dart';

import '../widgets/continue_learning_card.dart';
import '../widgets/daily_mission_card.dart';
import '../widgets/header_section.dart';
import '../widgets/menu_card.dart';
import '../widgets/news_card.dart';
import '../widgets/progress_card.dart';
import '../widgets/section_title.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    _HomePage(),
    _RoadmapPage(),
    _AiMentorPage(),
    _PracticePage(),
    _ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (value) {
          setState(() {
            _selectedIndex = value;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: "Home",
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map),
            label: "Roadmap",
          ),
          NavigationDestination(
            icon: Icon(Icons.smart_toy_outlined),
            selectedIcon: Icon(Icons.smart_toy),
            label: "AI",
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: "Latihan",
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: "Profil",
          ),
        ],
      ),
    );
  }
}

class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Misi Negeri AI"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            HeaderSection(),

            SizedBox(height: 24),

            ProgressCard(),

            SizedBox(height: 30),

            SectionTitle(
              title: "Target Hari Ini",
            ),

            DailyMissionCard(),

            SizedBox(height: 30),

            SectionTitle(
              title: "Lanjutkan Belajar",
            ),

            ContinueLearningCard(),

            SizedBox(height: 30),

            SectionTitle(
              title: "Menu",
            ),

            _MenuGrid(),

            SizedBox(height: 30),

            SectionTitle(
              title: "Berita Terbaru",
            ),

            NewsCard(),

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _MenuGrid extends StatelessWidget {
  const _MenuGrid();

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      childAspectRatio: 1.25,
      children: const [
        MenuCard(
          icon: Icons.map,
          title: "Roadmap",
        ),
        MenuCard(
          icon: Icons.smart_toy,
          title: "AI Mentor",
        ),
        MenuCard(
          icon: Icons.fitness_center,
          title: "Tes Fisik",
        ),
        MenuCard(
          icon: Icons.quiz,
          title: "Latihan",
        ),
      ],
    );
  }
}

class _RoadmapPage extends StatelessWidget {
  const _RoadmapPage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "Roadmap",
          style: TextStyle(fontSize: 26),
        ),
      ),
    );
  }
}

class _AiMentorPage extends StatelessWidget {
  const _AiMentorPage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "AI Mentor",
          style: TextStyle(fontSize: 26),
        ),
      ),
    );
  }
}

class _PracticePage extends StatelessWidget {
  const _PracticePage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "Latihan",
          style: TextStyle(fontSize: 26),
        ),
      ),
    );
  }
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "Profil",
          style: TextStyle(fontSize: 26),
        ),
      ),
    );
  }
}