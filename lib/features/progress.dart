import 'package:flutter/material.dart';
import '../core/store.dart';
import '../core/theme.dart';
import '../shared/widgets.dart';

class ProgressPage extends StatefulWidget {
  final StrivoStore store;
  const ProgressPage({super.key, required this.store});
  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  bool monthly = false;
  String filter = 'Semua';
  @override
  Widget build(BuildContext context) {
    final days = monthly ? 30 : 7;
    final records = widget.store.history
        .where(
          (e) =>
              filter == 'Semua' ||
              (filter == 'Selesai'
                  ? e['finished'] == true
                  : e['finished'] == false),
        )
        .toList();
    return PageFrame(
      title: 'Progress',
      children: [
        Surface(
          color: S.dark,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Perjalananmu',
                style: TextStyle(
                  color: S.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 20,
                runSpacing: 8,
                children: [
                  _Metric('${widget.store.history.length}', 'Sesi'),
                  _Metric('${widget.store.activeDays}', 'Hari aktif'),
                  _Metric('${widget.store.restDays}', 'Hari istirahat'),
                  _Metric('${widget.store.unlocked.length}', 'Pencapaian'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: false, label: Text('Mingguan')),
            ButtonSegment(value: true, label: Text('Bulanan')),
          ],
          selected: {monthly},
          onSelectionChanged: (v) => setState(() => monthly = v.first),
        ),
        const SectionTitle('Distribusi Aktivitas'),
        _ActivityChart(store: widget.store, days: days, monthly: monthly),
        SectionTitle(
          'Kalender Aktivitas',
          onTap: () => Navigator.push(
            context,
            StrivoRoute(builder: (_) => CalendarPage(store: widget.store)),
          ),
        ),
        Surface(
          child: Column(
            children: [
              const Text(
                'Rencanakan hari aktif dan istirahat sesuai kebutuhan.',
              ),
              TextButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  StrivoRoute(
                    builder: (_) => CalendarPage(store: widget.store),
                  ),
                ),
                icon: const Icon(Icons.calendar_month_outlined),
                label: const Text('Buka kalender'),
              ),
            ],
          ),
        ),
        const SectionTitle('Riwayat'),
        DropdownButton<String>(
          value: filter,
          items: [
            'Semua',
            'Selesai',
            'Diakhiri',
          ].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
          onChanged: (v) => setState(() => filter = v!),
        ),
        if (records.isEmpty)
          const EmptyView(
            'Belum ada aktivitas',
            'Selesaikan atau akhiri sesi, lalu simpan ringkasannya.',
          ),
        for (final e in records)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(e['title'] as String),
            subtitle: Text(dateLabel(DateTime.parse(e['date'] as String))),
            trailing: Text(e['finished'] == true ? 'Selesai' : 'Diakhiri'),
            onTap: () => showDialog(
              context: context,
              builder: (c) => AlertDialog(
                title: Text(e['title'] as String),
                content: Text(
                  'Durasi: ${e['seconds']} detik\nGerakan selesai: ${e['completed']}\nTanggal: ${dateLabel(DateTime.parse(e['date'] as String))}',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(c),
                    child: const Text('Tutup'),
                  ),
                ],
              ),
            ),
          ),
        SectionTitle(
          'Pencapaian',
          onTap: () => Navigator.push(
            context,
            StrivoRoute(builder: (_) => AchievementPage(store: widget.store)),
          ),
        ),
        const Text('Pencapaian mendukung partisipasi, belajar, dan istirahat.'),
      ],
    );
  }
}

class _Metric extends StatelessWidget {
  final String value, label;
  const _Metric(this.value, this.label);
  @override
  Widget build(BuildContext context) => SizedBox(
    width: 130,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: S.orange,
            fontSize: 26,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(label, style: const TextStyle(color: S.white)),
      ],
    ),
  );
}

class _ActivityChart extends StatelessWidget {
  final StrivoStore store;
  final int days;
  final bool monthly;
  const _ActivityChart({
    required this.store,
    required this.days,
    required this.monthly,
  });
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return Surface(
      child: SizedBox(
        height: 130,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (var i = days - 1; i >= 0; i--)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        height:
                            12.0 +
                            store.history.where((e) {
                                  final d = DateTime.tryParse(
                                    e['date'] as String,
                                  );
                                  final target = now.subtract(
                                    Duration(days: i),
                                  );
                                  return d?.year == target.year &&
                                      d?.month == target.month &&
                                      d?.day == target.day;
                                }).length *
                                28,
                        decoration: BoxDecoration(
                          color: S.orange,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      if (!monthly)
                        Text(
                          '${now.subtract(Duration(days: i)).day}',
                          style: const TextStyle(fontSize: 10),
                        ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class CalendarPage extends StatefulWidget {
  final StrivoStore store;
  const CalendarPage({super.key, required this.store});
  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  late DateTime month = DateTime(DateTime.now().year, DateTime.now().month);
  late DateTime selected = DateTime.now();
  bool sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
  Future<void> edit([Map<String, dynamic>? plan]) async {
    final controller = TextEditingController(
      text: plan?['title'] as String? ?? '',
    );
    bool rest = plan?['rest'] == true;
    final result = await showDialog<(String, bool)>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (c, setInner) => AlertDialog(
          title: Text(plan == null ? 'Tambah rencana' : 'Ubah rencana'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                decoration: const InputDecoration(labelText: 'Nama aktivitas'),
              ),
              CheckboxListTile(
                value: rest,
                onChanged: (v) => setInner(() => rest = v ?? false),
                title: const Text('Hari istirahat'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(c, (
                controller.text.trim().isEmpty
                    ? (rest ? 'Hari istirahat' : 'Aktivitas ringan')
                    : controller.text.trim(),
                rest,
              )),
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
    if (result != null) {
      await widget.store.addPlan(
        selected,
        result.$1,
        result.$2,
        plan?['id'] as String?,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final start = DateTime(month.year, month.month, 1);
    final days = DateTime(month.year, month.month + 1, 0).day;
    final offset = (start.weekday - 1) % 7;
    final dayPlans = widget.store.plans
        .where((e) => sameDay(DateTime.parse(e['date'] as String), selected))
        .toList();
    final dayHistory = widget.store.history
        .where((e) => sameDay(DateTime.parse(e['date'] as String), selected))
        .toList();
    return PageFrame(
      title: 'Kalender Aktivitas',
      children: [
        Row(
          children: [
            IconButton(
              tooltip: 'Bulan sebelumnya',
              onPressed: () =>
                  setState(() => month = DateTime(month.year, month.month - 1)),
              icon: const Icon(Icons.chevron_left),
            ),
            Expanded(
              child: Text(
                '${month.month}/${month.year}',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            IconButton(
              tooltip: 'Bulan berikutnya',
              onPressed: () =>
                  setState(() => month = DateTime(month.year, month.month + 1)),
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
        const SizedBox(height: 14),
        for (final row in List.generate(((days + offset) / 7).ceil(), (r) => r))
          Row(
            children: [
              for (var col = 0; col < 7; col++)
                Expanded(
                  child: Builder(
                    builder: (c) {
                      final day = row * 7 + col - offset + 1;
                      if (day < 1 || day > days) {
                        return const SizedBox(height: 54);
                      }
                      final date = DateTime(month.year, month.month, day);
                      final hasPlan = widget.store.plans.any(
                        (e) =>
                            sameDay(DateTime.parse(e['date'] as String), date),
                      );
                      final hasHistory = widget.store.history.any(
                        (e) =>
                            sameDay(DateTime.parse(e['date'] as String), date),
                      );
                      return InkWell(
                        onTap: () => setState(() => selected = date),
                        child: Container(
                          height: 54,
                          margin: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: sameDay(selected, date) ? S.orange : S.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('$day'),
                              if (hasPlan || hasHistory)
                                Icon(
                                  hasHistory
                                      ? Icons.check_circle
                                      : Icons.circle,
                                  size: 9,
                                  color: sameDay(selected, date)
                                      ? S.dark
                                      : S.orange,
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        const SizedBox(height: 20),
        Text(
          'Terpilih: ${dateLabel(selected)}',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SectionTitle('Rencana'),
        if (dayPlans.isEmpty)
          const EmptyView(
            'Belum ada rencana',
            'Tambahkan aktivitas atau hari istirahat.',
          ),
        for (final p in dayPlans)
          ListTile(
            leading: Icon(
              p['rest'] == true
                  ? Icons.spa_outlined
                  : Icons.fitness_center_outlined,
              color: S.orange,
            ),
            title: Text(p['title'] as String),
            subtitle: Text(
              p['rest'] == true ? 'Hari istirahat' : 'Aktivitas terencana',
            ),
            trailing: PopupMenuButton<String>(
              onSelected: (v) async {
                if (v == 'edit') {
                  edit(p);
                } else if (await confirm(
                  context,
                  'Hapus rencana?',
                  'Rencana ini akan dihapus dari kalender.',
                )) {
                  widget.store.deletePlan(p['id'] as String);
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'edit', child: Text('Ubah')),
                PopupMenuItem(value: 'delete', child: Text('Hapus')),
              ],
            ),
          ),
        const SectionTitle('Riwayat pada tanggal ini'),
        if (dayHistory.isEmpty) const Text('Belum ada aktivitas tersimpan.'),
        for (final h in dayHistory)
          ListTile(
            title: Text(h['title'] as String),
            subtitle: Text(
              '${h['seconds']} detik  -  ${h['finished'] == true ? 'Selesai' : 'Diakhiri'}',
            ),
          ),
        const SizedBox(height: 20),
        ElevatedButton.icon(
          onPressed: () => edit(),
          icon: const Icon(Icons.add),
          label: const Text('Tambah Aktivitas'),
        ),
      ],
    );
  }
}

class AchievementPage extends StatelessWidget {
  final StrivoStore store;
  const AchievementPage({super.key, required this.store});
  static const items = [
    ('first', 'First Step', 'Simpan aktivitas pertama'),
    ('explorer', 'Explorer', 'Jelajahi perpustakaan gerak'),
    ('balance', 'Healthy Balance', 'Catat aktivitas dan hari istirahat'),
    ('knowledge', 'Knowledge Seeker', 'Baca artikel edukasi'),
    ('planner', 'Planner', 'Buat jadwal aktivitas'),
    ('starter', 'STRIVO Starter', 'Selesaikan personal setup'),
  ];
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'Pencapaian',
    children: [
      const Text(
        'Pencapaian hadir sebagai pengingat positif, tanpa target yang menghukum.',
      ),
      const SizedBox(height: 18),
      LayoutBuilder(
        builder: (context, c) => Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final item in items)
              SizedBox(
                width: (c.maxWidth - 10) / 2,
                child: Surface(
                  color: store.unlocked.contains(item.$1) ? S.white : S.soft,
                  child: InkWell(
                    onTap: () => showDialog(
                      context: context,
                      builder: (c) => AlertDialog(
                        title: Text(item.$2),
                        content: Text(item.$3),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(c),
                            child: const Text('Tutup'),
                          ),
                        ],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          store.unlocked.contains(item.$1)
                              ? Icons.emoji_events_outlined
                              : Icons.lock_outline,
                          color: store.unlocked.contains(item.$1)
                              ? S.orange
                              : S.graphite,
                          size: 38,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          item.$2,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(item.$3, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    ],
  );
}
