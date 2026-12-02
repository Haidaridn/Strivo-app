import 'package:flutter/material.dart';
import '../core/store.dart';
import '../core/theme.dart';
import '../data/catalog.dart';
import '../shared/widgets.dart';
import 'progress.dart';
import 'explore.dart';
import 'tabs.dart';

class ProfilePage extends StatelessWidget {
  final StrivoStore store;
  const ProfilePage({super.key, required this.store});
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'Profile',
    children: [
      Surface(
        color: S.dark,
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: S.orange,
              foregroundColor: S.dark,
              child: Text(
                store.name.isEmpty ? 'S' : store.name[0].toUpperCase(),
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    store.name,
                    style: const TextStyle(
                      color: S.white,
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(store.email, style: const TextStyle(color: S.white)),
                  Text(
                    '${store.experience}  -  ${store.preference}',
                    style: const TextStyle(color: S.white, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      SectionTitle(
        'Pencapaian',
        onTap: () => Navigator.push(
          context,
          StrivoRoute(builder: (_) => AchievementPage(store: store)),
        ),
      ),
      Text('${store.unlocked.length} dari 6 pencapaian terbuka'),
      const SectionTitle('Menu'),
      _Menu(
        'Edit Profile',
        Icons.edit_outlined,
        () => Navigator.push(
          context,
          StrivoRoute(builder: (_) => SettingsPage(store: store)),
        ),
      ),
      _Menu(
        'Fitness Preferences',
        Icons.tune_outlined,
        () => Navigator.push(
          context,
          StrivoRoute(builder: (_) => SettingsPage(store: store)),
        ),
      ),
      _Menu(
        'Activity History',
        Icons.history,
        () => Navigator.push(
          context,
          StrivoRoute(builder: (_) => HistoryPage(store: store)),
        ),
      ),
      _Menu(
        'Saved Content',
        Icons.bookmark_border,
        () => Navigator.push(
          context,
          StrivoRoute(builder: (_) => SavedPage(store: store)),
        ),
      ),
      _Menu(
        'Achievements',
        Icons.emoji_events_outlined,
        () => Navigator.push(
          context,
          StrivoRoute(builder: (_) => AchievementPage(store: store)),
        ),
      ),
      _Menu(
        'Daily Challenges',
        Icons.celebration_outlined,
        () => Navigator.push(
          context,
          StrivoRoute(builder: (_) => ChallengesPage(store: store)),
        ),
      ),
      _Menu(
        'Notification Settings',
        Icons.notifications_none,
        () => Navigator.push(
          context,
          StrivoRoute(builder: (_) => SettingsPage(store: store)),
        ),
      ),
      _Menu(
        'Appearance',
        Icons.color_lens_outlined,
        () => Navigator.push(
          context,
          StrivoRoute(builder: (_) => SettingsPage(store: store)),
        ),
      ),
      _Menu(
        'Help & Support',
        Icons.help_outline,
        () => Navigator.push(
          context,
          StrivoRoute(
            builder: (_) => const InfoPage(
              title: 'Bantuan & Dukungan',
              body:
                  'STRIVO adalah demo frontend. Untuk bantuan penggunaan, jelajahi menu dan pengaturan. Tidak ada layanan dukungan langsung pada versi ini.',
            ),
          ),
        ),
      ),
      _Menu(
        'Privacy Policy',
        Icons.privacy_tip_outlined,
        () => Navigator.push(
          context,
          StrivoRoute(
            builder: (_) => const InfoPage(
              title: 'Privasi',
              body:
                  'Data demo tersimpan pada perangkat ini. Tidak ada server atau pengiriman akun. Password tidak disimpan. Gunakan Reset Demo Data untuk menghapus aktivitas dan preferensi konten demo.',
            ),
          ),
        ),
      ),
      _Menu(
        'About STRIVO',
        Icons.info_outline,
        () => Navigator.push(
          context,
          StrivoRoute(
            builder: (_) => const InfoPage(
              title: 'Tentang STRIVO',
              body:
                  'STRIVO  -  Move. Grow. Thrive. Aplikasi pendamping kebiasaan aktivitas sehat. Semua program pada versi ini adalah konten demonstrasi.',
            ),
          ),
        ),
      ),
      _Menu('Logout', Icons.logout, () async {
        if (await confirm(
          context,
          'Keluar dari akun?',
          'Kamu dapat masuk kembali ke akun simulasi.',
        )) {
          store.logout();
        }
      }),
    ],
  );
}

class _Menu extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  const _Menu(this.title, this.icon, this.onTap);
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Icon(icon, color: S.orange),
    title: Text(title),
    trailing: const Icon(Icons.chevron_right),
    onTap: onTap,
  );
}

class SettingsPage extends StatefulWidget {
  final StrivoStore store;
  const SettingsPage({super.key, required this.store});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late final name = TextEditingController(text: widget.store.name);
  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'Pengaturan',
    children: [
      TextField(
        controller: name,
        decoration: const InputDecoration(labelText: 'Nama tampilan'),
      ),
      const SizedBox(height: 12),
      ElevatedButton(
        onPressed: () {
          if (name.text.trim().isEmpty) {
            toast(context, 'Nama tidak boleh kosong');
            return;
          }
          widget.store.name = name.text.trim();
          widget.store.save();
          toast(context, 'Nama disimpan');
        },
        child: const Text('Simpan Nama'),
      ),
      const SectionTitle('Preferensi'),
      DropdownButtonFormField<String>(
        initialValue: widget.store.experience,
        decoration: const InputDecoration(labelText: 'Pengalaman'),
        items: [
          'Beginner',
          'Intermediate',
        ].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
        onChanged: (v) {
          widget.store.experience = v!;
          widget.store.save();
        },
      ),
      const SizedBox(height: 10),
      DropdownButtonFormField<String>(
        initialValue: widget.store.preference,
        decoration: const InputDecoration(labelText: 'Aktivitas'),
        items: [
          'Home Workout',
          'Mobility',
          'Cardio',
          'General Fitness',
        ].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
        onChanged: (v) {
          widget.store.preference = v!;
          widget.store.save();
        },
      ),
      const SizedBox(height: 10),
      DropdownButtonFormField<String>(
        initialValue: widget.store.goal,
        decoration: const InputDecoration(labelText: 'Tujuan'),
        items: [
          'Stay Active',
          'Improve Mobility',
          'Improve Strength',
          'Build Healthy Habits',
        ].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
        onChanged: (v) {
          widget.store.goal = v!;
          widget.store.save();
        },
      ),
      const SizedBox(height: 10),
      DropdownButtonFormField<String>(
        initialValue: widget.store.equipment,
        decoration: const InputDecoration(labelText: 'Peralatan'),
        items: [
          'No Equipment',
          'Basic Equipment',
        ].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
        onChanged: (v) {
          widget.store.equipment = v!;
          widget.store.save();
        },
      ),
      const SectionTitle('Aplikasi'),
      SwitchListTile(
        title: const Text('Notifikasi simulasi'),
        value: widget.store.notificationsOn,
        onChanged: (v) {
          widget.store.notificationsOn = v;
          widget.store.save();
        },
      ),
      SwitchListTile(
        title: const Text('Efek suara'),
        subtitle: const Text('Preferensi demo; suara belum tersedia.'),
        value: widget.store.soundOn,
        onChanged: (v) {
          widget.store.soundOn = v;
          widget.store.save();
        },
      ),
      SwitchListTile(
        title: const Text('Kurangi animasi'),
        value: widget.store.reducedMotion,
        onChanged: (v) {
          widget.store.reducedMotion = v;
          widget.store.save();
        },
      ),
      const SizedBox(height: 16),
      OutlinedButton(
        onPressed: () async {
          if (await confirm(
            context,
            'Hapus data demo?',
            'Riwayat, rencana, bookmark, dan pencapaian akan dihapus.',
          )) {
            await widget.store.resetDemo();
            if (context.mounted) toast(context, 'Data demo direset');
          }
        },
        child: const Text('Reset Demo Data'),
      ),
      const SizedBox(height: 8),
      OutlinedButton(
        onPressed: () async {
          if (await confirm(
            context,
            'Keluar?',
            'Sesi simulasi akan berakhir.',
          )) {
            widget.store.logout();
          }
        },
        child: const Text('Logout'),
      ),
    ],
  );
}

class NotificationsPage extends StatelessWidget {
  final StrivoStore store;
  const NotificationsPage({super.key, required this.store});
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'Notifikasi',
    actions: [
      TextButton(
        onPressed: store.notices.isEmpty
            ? null
            : () {
                for (final n in store.notices) {
                  n['read'] = true;
                }
                store.save();
              },
        child: const Text('Baca semua'),
      ),
    ],
    children: [
      if (store.notices.isEmpty)
        const EmptyView(
          'Tidak ada notifikasi',
          'Informasi demo akan muncul di sini.',
        ),
      for (final n in [...store.notices])
        Dismissible(
          key: ValueKey(n['id']),
          direction: DismissDirection.endToStart,
          confirmDismiss: (_) => confirm(
            context,
            'Hapus notifikasi?',
            'Notifikasi ini akan dihapus dari daftar.',
          ),
          background: Container(
            alignment: Alignment.centerRight,
            color: S.orange,
            child: const Icon(Icons.delete_outline),
          ),
          onDismissed: (_) {
            store.notices.removeWhere((x) => x['id'] == n['id']);
            store.save();
          },
          child: ListTile(
            leading: Icon(
              n['read'] == true
                  ? Icons.notifications_none
                  : Icons.notifications_active_outlined,
              color: S.orange,
            ),
            title: Text(
              n['title'] as String,
              style: TextStyle(
                fontWeight: n['read'] == true
                    ? FontWeight.normal
                    : FontWeight.bold,
              ),
            ),
            subtitle: Text(n['body'] as String),
            onTap: () {
              n['read'] = true;
              store.save();
              showDialog(
                context: context,
                builder: (c) => AlertDialog(
                  title: Text(n['title'] as String),
                  content: Text(n['body'] as String),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(c),
                      child: const Text('Tutup'),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
    ],
  );
}

class ChallengesPage extends StatelessWidget {
  final StrivoStore store;
  const ChallengesPage({super.key, required this.store});
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'Tantangan Sehat',
    children: [
      const Text(
        'Semua tantangan bersifat opsional. Kamu bebas memilih hari istirahat.',
      ),
      const SizedBox(height: 15),
      for (final c in Catalog.challenges)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: ChallengeCard(store: store, challenge: c),
        ),
    ],
  );
}

class SavedPage extends StatelessWidget {
  final StrivoStore store;
  const SavedPage({super.key, required this.store});
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'Konten Tersimpan',
    children: [
      if (store.bookmarks.isEmpty)
        const EmptyView(
          'Belum ada konten',
          'Simpan gerakan atau artikel dari Explore.',
        ),
      for (final id in store.bookmarks)
        ListTile(
          title: Text(
            id.startsWith('e')
                ? Catalog.exercise(id).name
                : Catalog.articles.firstWhere((a) => a.id == id).title,
          ),
          onTap: () => Navigator.push(
            context,
            StrivoRoute(
              builder: (_) => id.startsWith('e')
                  ? ExerciseDetail(store: store, exercise: Catalog.exercise(id))
                  : ArticleDetail(
                      store: store,
                      article: Catalog.articles.firstWhere((a) => a.id == id),
                    ),
            ),
          ),
        ),
    ],
  );
}

class HistoryPage extends StatelessWidget {
  final StrivoStore store;
  const HistoryPage({super.key, required this.store});
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'Riwayat Aktivitas',
    children: [
      if (store.history.isEmpty)
        const EmptyView(
          'Belum ada riwayat',
          'Aktivitas yang kamu simpan akan muncul di sini.',
        ),
      for (final h in store.history)
        ListTile(
          title: Text(h['title'] as String),
          subtitle: Text(dateLabel(DateTime.parse(h['date'] as String))),
          trailing: Text('${h['seconds']} dtk'),
        ),
    ],
  );
}

class InfoPage extends StatelessWidget {
  final String title, body;
  const InfoPage({super.key, required this.title, required this.body});
  @override
  Widget build(BuildContext context) => PageFrame(
    title: title,
    children: [
      const ObjectArt(Icons.info_outline),
      const SizedBox(height: 20),
      Text(body, style: const TextStyle(height: 1.6)),
    ],
  );
}
