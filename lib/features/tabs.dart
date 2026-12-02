import 'package:flutter/material.dart';
import '../core/store.dart';
import '../core/theme.dart';
import '../data/catalog.dart';
import '../shared/widgets.dart';
import 'workout.dart';
import 'explore.dart';
import 'progress.dart';
import 'profile.dart';

class MainTabs extends StatefulWidget {
  final StrivoStore store;
  const MainTabs({super.key, required this.store});
  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  int tab = 0;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(
      index: tab,
      children: [
        HomePage(
          store: widget.store,
          changeTab: (i) => setState(() => tab = i),
        ),
        WorkoutPage(store: widget.store),
        ExplorePage(store: widget.store),
        ProgressPage(store: widget.store),
        ProfilePage(store: widget.store),
      ],
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: tab,
      onDestinationSelected: (i) => setState(() => tab = i),
      backgroundColor: S.white,
      indicatorColor: S.orange,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.fitness_center_outlined),
          label: 'Workout',
        ),
        NavigationDestination(
          icon: Icon(Icons.explore_outlined),
          label: 'Explore',
        ),
        NavigationDestination(
          icon: Icon(Icons.bar_chart_outlined),
          label: 'Progress',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          label: 'Profile',
        ),
      ],
    ),
  );
}

class HomePage extends StatelessWidget {
  final StrivoStore store;
  final ValueChanged<int> changeTab;
  const HomePage({super.key, required this.store, required this.changeTab});
  @override
  Widget build(BuildContext context) {
    final recommended = Catalog.programs
        .where(
          (p) => p.level == store.experience || p.category == store.preference,
        )
        .toList();
    final picks = recommended.isEmpty ? Catalog.programs : recommended;
    final today = DateTime.now();
    return PageFrame(
      title: 'STRIVO',
      actions: [
        IconButton(
          tooltip: 'Notifikasi',
          onPressed: () => Navigator.push(
            context,
            StrivoRoute(builder: (_) => NotificationsPage(store: store)),
          ),
          icon: const Icon(Icons.notifications_none),
        ),
      ],
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Halo, ${store.name.split(' ').first}',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(dateLabel(today)),
                ],
              ),
            ),
            CircleAvatar(
              backgroundColor: S.dark,
              foregroundColor: S.white,
              child: Text(
                store.name.isEmpty ? 'S' : store.name[0].toUpperCase(),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        if (store.storageError != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ErrorView(store.storageError!, onRetry: store.save),
          ),
        Surface(
          color: S.dark,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Aktivitas Minggu Ini',
                style: TextStyle(
                  color: S.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${store.history.length} sesi tercatat',
                style: const TextStyle(
                  color: S.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 70,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (var i = 6; i >= 0; i--)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: Container(
                            height:
                                15.0 +
                                store.history
                                        .where(
                                          (e) =>
                                              DateTime.tryParse(
                                                e['date'] as String,
                                              )?.day ==
                                              today
                                                  .subtract(Duration(days: i))
                                                  .day,
                                        )
                                        .length *
                                    26,
                            decoration: BoxDecoration(
                              color: S.orange,
                              borderRadius: BorderRadius.circular(7),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Aktivitas dan istirahat sama-sama berarti.',
                style: TextStyle(color: S.white, fontSize: 12),
              ),
            ],
          ),
        ),
        const SectionTitle('Aktivitas Hari Ini'),
        ProgramCard(
          picks.first,
          onTap: () => openProgram(context, store, picks.first),
        ),
        const SectionTitle('Statistik Singkat'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _Stat(
              'Sesi',
              '${store.history.length}',
              Icons.check_circle_outline,
            ),
            _Stat(
              'Hari aktif',
              '${store.activeDays}',
              Icons.calendar_today_outlined,
            ),
            _Stat('Hari istirahat', '${store.restDays}', Icons.spa_outlined),
            _Stat(
              'Pencapaian',
              '${store.unlocked.length}',
              Icons.emoji_events_outlined,
            ),
          ],
        ),
        const SectionTitle('Aksi Cepat'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ActionChip(
              label: const Text('Cari latihan'),
              avatar: const Icon(Icons.fitness_center_outlined),
              onPressed: () => changeTab(1),
            ),
            ActionChip(
              label: const Text('Gerakan'),
              avatar: const Icon(Icons.explore_outlined),
              onPressed: () => changeTab(2),
            ),
            ActionChip(
              label: const Text('Kalender'),
              avatar: const Icon(Icons.calendar_month_outlined),
              onPressed: () => Navigator.push(
                context,
                StrivoRoute(builder: (_) => CalendarPage(store: store)),
              ),
            ),
          ],
        ),
        const SectionTitle('Rekomendasi'),
        SizedBox(
          height: 190,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              for (final p in picks.take(5))
                SizedBox(
                  width: 220,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Surface(
                      child: InkWell(
                        onTap: () => openProgram(context, store, p),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(p.icon, color: S.orange, size: 34),
                            const Spacer(),
                            Text(
                              p.name,
                              style: Theme.of(context).textTheme.titleMedium,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              '${p.category}  -  ${p.level}',
                              style: const TextStyle(fontSize: 12),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Lihat detail',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: S.orange,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 4),
                                Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 16,
                                  color: S.orange,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SectionTitle('Tips Hari Ini'),
        const Surface(
          child: Text(
            'Istirahat cukup dan sediakan air minum. Mulai dari aktivitas yang nyaman untukmu.',
          ),
        ),
        const SectionTitle('Tantangan Sehat'),
        ChallengeCard(
          store: store,
          challenge: Catalog.challenges[today.day % Catalog.challenges.length],
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  final String title, value;
  final IconData icon;
  const _Stat(this.title, this.value, this.icon);
  @override
  Widget build(BuildContext context) => SizedBox(
    width: (MediaQuery.sizeOf(context).width - 52) / 2,
    child: Surface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: S.orange),
          const SizedBox(height: 12),
          Text(value, style: Theme.of(context).textTheme.headlineMedium),
          Text(title),
        ],
      ),
    ),
  );
}

class ChallengeCard extends StatelessWidget {
  final StrivoStore store;
  final Challenge challenge;
  const ChallengeCard({
    super.key,
    required this.store,
    required this.challenge,
  });
  @override
  Widget build(BuildContext context) => Surface(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(challenge.title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 5),
        Text(challenge.description),
        const SizedBox(height: 10),
        TextButton(
          onPressed: () => showDialog<void>(
            context: context,
            builder: (c) => AlertDialog(
              title: Text(challenge.title),
              content: Text(
                '${challenge.description}\n\nTantangan ini opsional. Pilih sesuai kenyamananmu.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(c),
                  child: const Text('Tutup'),
                ),
              ],
            ),
          ),
          child: const Text('Lihat detail'),
        ),
        TextButton.icon(
          onPressed: store.completedChallenges.contains(challenge.id)
              ? null
              : () async {
                  await store.completeChallenge(challenge.id);
                  if (context.mounted) {
                    toast(context, 'Bagus! Tantangan opsional selesai.');
                  }
                },
          icon: Icon(
            store.completedChallenges.contains(challenge.id)
                ? Icons.check_circle
                : Icons.add_task,
          ),
          label: Text(
            store.completedChallenges.contains(challenge.id)
                ? 'Selesai'
                : 'Tandai selesai',
          ),
        ),
      ],
    ),
  );
}
