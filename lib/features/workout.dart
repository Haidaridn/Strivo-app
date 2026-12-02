import 'dart:async';
import 'package:flutter/material.dart';
import '../core/store.dart';
import '../core/theme.dart';
import '../data/catalog.dart';
import '../shared/widgets.dart';

void openProgram(BuildContext context, StrivoStore store, Program program) =>
    Navigator.push(
      context,
      StrivoRoute(
        builder: (_) => WorkoutDetail(store: store, program: program),
      ),
    );

class WorkoutPage extends StatefulWidget {
  final StrivoStore store;
  const WorkoutPage({super.key, required this.store});
  @override
  State<WorkoutPage> createState() => _WorkoutPageState();
}

class _WorkoutPageState extends State<WorkoutPage> {
  final search = TextEditingController();
  String query = '', category = 'Semua', level = 'Semua', equipment = 'Semua';
  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = Catalog.programs
        .where(
          (p) =>
              (query.isEmpty ||
                  p.name.toLowerCase().contains(query.toLowerCase())) &&
              (category == 'Semua' || p.category == category) &&
              (level == 'Semua' || p.level == level) &&
              (equipment == 'Semua' || p.equipment == equipment),
        )
        .toList();
    return PageFrame(
      title: 'Workout',
      children: [
        TextField(
          controller: search,
          onChanged: (v) => setState(() => query = v),
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: 'Cari program',
          ),
        ),
        const SizedBox(height: 14),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final c in [
                'Semua',
                'General Fitness',
                'Strength Basics',
                'Cardio',
                'Mobility',
                'Stretching',
                'Warm Up',
                'Cool Down',
                'Recovery',
                'No Equipment',
              ])
                Padding(
                  padding: const EdgeInsets.only(right: 7),
                  child: ChoiceChip(
                    label: Text(c),
                    selected: category == c,
                    onSelected: (_) => setState(() => category = c),
                    selectedColor: S.orange,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                key: ValueKey('level-$level'),
                isExpanded: true,
                initialValue: level,
                decoration: const InputDecoration(labelText: 'Level'),
                items: ['Semua', 'Beginner', 'Intermediate']
                    .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                    .toList(),
                onChanged: (v) => setState(() => level = v!),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: DropdownButtonFormField<String>(
                key: ValueKey('equipment-$equipment'),
                isExpanded: true,
                initialValue: equipment,
                decoration: const InputDecoration(labelText: 'Alat'),
                items: ['Semua', 'Tanpa alat', 'Basic Equipment']
                    .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                    .toList(),
                onChanged: (v) => setState(() => equipment = v!),
              ),
            ),
          ],
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => setState(() {
              search.clear();
              query = '';
              category = 'Semua';
              level = 'Semua';
              equipment = 'Semua';
            }),
            child: const Text('Reset filter'),
          ),
        ),
        if (items.isNotEmpty) ...[
          const SectionTitle('Pilihan untukmu'),
          ProgramCard(
            items.first,
            onTap: () => openProgram(context, widget.store, items.first),
          ),
          const SectionTitle('Semua Program'),
          for (final p in items.skip(1))
            ProgramCard(p, onTap: () => openProgram(context, widget.store, p)),
        ] else
          const EmptyView(
            'Tidak ada hasil',
            'Coba kata kunci atau filter lain.',
          ),
      ],
    );
  }
}

class WorkoutDetail extends StatelessWidget {
  final StrivoStore store;
  final Program program;
  const WorkoutDetail({super.key, required this.store, required this.program});
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'Detail Program',
    children: [
      ObjectArt(program.icon),
      const SizedBox(height: 20),
      Text(program.name, style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 8),
      Text(program.description),
      const SizedBox(height: 14),
      Wrap(
        spacing: 8,
        children: [
          Chip(label: Text(program.level)),
          Chip(
            label: Text(
              '${(program.exerciseIds.fold<int>(0, (a, id) => a + Catalog.exercise(id).seconds) + 59) ~/ 60} menit',
            ),
          ),
          Chip(label: Text(program.equipment)),
        ],
      ),
      const SizedBox(height: 12),
      const DemoLabel(),
      const SectionTitle('Gerakan'),
      for (var i = 0; i < program.exerciseIds.length; i++)
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: CircleAvatar(
            backgroundColor: S.soft,
            foregroundColor: S.orange,
            child: Text('${i + 1}'),
          ),
          title: Text(Catalog.exercise(program.exerciseIds[i]).name),
          subtitle: Text(
            '${Catalog.exercise(program.exerciseIds[i]).description}  -  ${Catalog.exercise(program.exerciseIds[i]).seconds} dtk',
          ),
        ),
      const SectionTitle('Sebelum mulai'),
      const Text(
        'Pastikan ruang aman. Pilih tempo nyaman, ambil jeda kapan saja, dan hentikan sesi bila tidak nyaman.',
      ),
      const SizedBox(height: 20),
      ElevatedButton(
        onPressed: () => Navigator.push(
          context,
          StrivoRoute(
            builder: (_) => SessionPage(store: store, program: program),
          ),
        ),
        child: const Text('Lihat Persiapan & Mulai'),
      ),
    ],
  );
}

class SessionPage extends StatefulWidget {
  final StrivoStore store;
  final Program program;
  const SessionPage({super.key, required this.store, required this.program});
  @override
  State<SessionPage> createState() => _SessionPageState();
}

class _SessionPageState extends State<SessionPage> {
  Timer? ticker;
  bool started = false, running = false, resting = false, ending = false;
  int index = 0,
      elapsed = 0,
      exerciseSeconds = 0,
      restLeft = 30,
      restTotal = 30;
  final Set<int> completedIndices = {};
  late final String sessionId = DateTime.now().microsecondsSinceEpoch
      .toString();
  void tick() {
    if (!mounted || !running) return;
    setState(() {
      if (resting) {
        if (restLeft > 0) {
          restLeft--;
          elapsed++;
        }
        if (restLeft == 0) {
          stopTicker();
        }
      } else {
        final limit = Catalog.exercise(
          widget.program.exerciseIds[index],
        ).seconds;
        if (exerciseSeconds < limit) {
          exerciseSeconds++;
          elapsed++;
        }
        if (exerciseSeconds == limit) {
          stopTicker();
        }
      }
    });
  }

  void startTicker() {
    if (resting && restLeft == 0) return;
    if (!resting &&
        exerciseSeconds >=
            Catalog.exercise(widget.program.exerciseIds[index]).seconds) {
      return;
    }
    ticker?.cancel();
    ticker = Timer.periodic(const Duration(seconds: 1), (_) => tick());
    running = true;
  }

  void stopTicker() {
    ticker?.cancel();
    ticker = null;
    running = false;
  }

  void next({bool skipped = false}) {
    stopTicker();
    if (!skipped) completedIndices.add(index);
    if (index < widget.program.exerciseIds.length - 1) {
      setState(() {
        index++;
        exerciseSeconds = 0;
        resting = true;
        restLeft = 30;
        restTotal = 30;
        startTicker();
      });
    } else {
      finish(true);
    }
  }

  void finish(bool finished) {
    stopTicker();
    Navigator.pushReplacement(
      context,
      StrivoRoute(
        builder: (_) => SessionSummary(
          store: widget.store,
          program: widget.program,
          sessionId: sessionId,
          seconds: elapsed,
          completed: completedIndices.length,
          finished: finished,
        ),
      ),
    );
  }

  Future<void> end() async {
    if (ending) return;
    ending = true;
    final wasRunning = running;
    setState(stopTicker);
    final shouldEnd = await confirm(
      context,
      'Akhiri sesi?',
      'Kamu bisa berhenti kapan saja tanpa penalti.',
    );
    if (!mounted) return;
    ending = false;
    if (shouldEnd) {
      finish(false);
    } else if (wasRunning) {
      setState(startTicker);
    }
  }

  @override
  void dispose() {
    ticker?.cancel();
    super.dispose();
  }

  Widget outlineAction(String label, VoidCallback? onPressed) => OutlinedButton(
    style: OutlinedButton.styleFrom(
      foregroundColor: S.white,
      disabledForegroundColor: S.graphite,
      side: const BorderSide(color: S.white),
      minimumSize: const Size(48, 52),
    ),
    onPressed: onPressed,
    child: Text(label, textAlign: TextAlign.center),
  );

  @override
  Widget build(BuildContext context) {
    final ex = Catalog.exercise(widget.program.exerciseIds[index]);
    return PopScope(
      canPop: !started,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && started) end();
      },
      child: Scaffold(
        backgroundColor: S.dark,
        appBar: AppBar(
          backgroundColor: S.dark,
          foregroundColor: S.white,
          title: Text(
            started
                ? (resting ? 'Waktu Istirahat' : 'Sesi Aktif')
                : 'Persiapan Sesi',
          ),
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: ListView(
                padding: const EdgeInsets.all(22),
                children: [
                  Text(
                    widget.program.name,
                    style: const TextStyle(
                      color: S.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    started
                        ? 'Gerakan ${index + 1} dari ${widget.program.exerciseIds.length}'
                        : 'Konten demonstrasi. Lakukan hanya jika terasa aman.',
                    style: const TextStyle(color: S.white),
                  ),
                  const SizedBox(height: 18),
                  LinearProgressIndicator(
                    value: index / widget.program.exerciseIds.length,
                    backgroundColor: S.graphite,
                    color: S.orange,
                  ),
                  const SizedBox(height: 28),
                  if (resting)
                    Center(
                      child: SizedBox(
                        width: 140,
                        height: 140,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox.expand(
                              child: CircularProgressIndicator(
                                value: (restLeft / restTotal).clamp(0, 1),
                                strokeWidth: 8,
                                color: S.orange,
                                backgroundColor: S.graphite,
                              ),
                            ),
                            AnimatedScale(
                              scale:
                                  widget.store.reducedMotion || restLeft.isEven
                                  ? 1
                                  : .88,
                              duration: const Duration(milliseconds: 900),
                              child: const Icon(
                                Icons.spa_outlined,
                                size: 54,
                                color: S.orange,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ObjectArt(widget.program.icon, dark: true),
                  const SizedBox(height: 25),
                  Text(
                    resting ? 'Beristirahat' : ex.name,
                    style: const TextStyle(
                      color: S.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    resting
                        ? 'Bernapas nyaman. Lanjut hanya saat siap.'
                        : ex.description,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: S.white),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    resting
                        ? '${restLeft}s'
                        : started
                        ? '${exerciseSeconds}s / ${ex.seconds}s'
                        : 'Siap saat kamu siap',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: S.orange,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  if (started && !resting)
                    Center(
                      child: SizedBox(
                        width: 70,
                        height: 70,
                        child: CircularProgressIndicator(
                          value: (exerciseSeconds / ex.seconds).clamp(0, 1),
                          strokeWidth: 7,
                          color: S.orange,
                          backgroundColor: S.graphite,
                        ),
                      ),
                    ),
                  if (started && !resting && exerciseSeconds >= ex.seconds)
                    const Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Text(
                        'Waktu gerakan selesai. Lanjut atau istirahat saat siap.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: S.white),
                      ),
                    ),
                  if (resting && restLeft == 0)
                    const Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Text(
                        'Waktu istirahat selesai. Kamu boleh lanjut saat siap.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: S.white),
                      ),
                    ),
                  const SizedBox(height: 22),
                  if (!started) ...[
                    const Text(
                      'Pastikan ruang bergerak aman. Tidak perlu memaksakan diri.',
                      style: TextStyle(color: S.white),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => setState(() {
                        started = true;
                        startTicker();
                      }),
                      child: const Text('Mulai Sesi'),
                    ),
                  ] else if (resting) ...[
                    Row(
                      children: [
                        Expanded(
                          child: outlineAction(
                            '+30 detik',
                            () => setState(() {
                              restLeft += 30;
                              restTotal += 30;
                              if (!running) startTicker();
                            }),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => setState(() {
                              resting = false;
                              startTicker();
                            }),
                            child: const Text('Lanjut saat siap'),
                          ),
                        ),
                      ],
                    ),
                  ] else ...[
                    ElevatedButton(
                      onPressed: exerciseSeconds >= ex.seconds
                          ? null
                          : () => setState(() {
                              if (running) {
                                stopTicker();
                              } else {
                                startTicker();
                              }
                            }),
                      child: Text(
                        exerciseSeconds >= ex.seconds
                            ? 'Timer selesai'
                            : running
                            ? 'Jeda'
                            : 'Lanjut',
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        if (index > 0) ...[
                          Expanded(
                            child: outlineAction(
                              'Sebelumnya',
                              () => setState(() {
                                stopTicker();
                                index--;
                                exerciseSeconds = 0;
                              }),
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        Expanded(
                          child: outlineAction(
                            'Lewati gerakan',
                            () => next(skipped: true),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () => next(),
                      child: Text(
                        index == widget.program.exerciseIds.length - 1
                            ? 'Selesaikan sesi'
                            : 'Selesai gerakan & lanjut',
                      ),
                    ),
                    const SizedBox(height: 10),
                    outlineAction(
                      'Istirahat kapan saja',
                      () => setState(() {
                        stopTicker();
                        resting = true;
                        restLeft = 30;
                        restTotal = 30;
                        startTicker();
                      }),
                    ),
                  ],
                  if (started) ...[
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: end,
                      child: const Text(
                        'Akhiri sesi',
                        style: TextStyle(color: S.white),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SessionSummary extends StatefulWidget {
  final StrivoStore store;
  final Program program;
  final String sessionId;
  final int seconds, completed;
  final bool finished;
  const SessionSummary({
    super.key,
    required this.store,
    required this.program,
    required this.sessionId,
    required this.seconds,
    required this.completed,
    required this.finished,
  });
  @override
  State<SessionSummary> createState() => _SessionSummaryState();
}

class _SessionSummaryState extends State<SessionSummary> {
  bool get saved =>
      widget.store.history.any((e) => e['id'] == widget.sessionId);
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'Ringkasan Sesi',
    children: [
      const ObjectArt(Icons.emoji_events_outlined),
      const SizedBox(height: 22),
      Text(
        widget.finished
            ? 'Bagus, sesi selesai!'
            : 'Terima kasih sudah bergerak',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
      const SizedBox(height: 8),
      const Text(
        'Setiap langkah berarti. Beristirahat juga bagian dari perjalanan sehat.',
      ),
      const SizedBox(height: 20),
      Surface(
        child: Column(
          children: [
            ListTile(
              title: const Text('Program'),
              trailing: Text(widget.program.name),
            ),
            ListTile(
              title: const Text('Gerakan diselesaikan'),
              trailing: Text('${widget.completed}'),
            ),
            ListTile(
              title: const Text('Durasi sesi'),
              trailing: Text(
                '${widget.seconds ~/ 60}m ${widget.seconds % 60}s',
              ),
            ),
            ListTile(
              title: const Text('Status'),
              trailing: Text(widget.finished ? 'Selesai' : 'Diakhiri'),
            ),
          ],
        ),
      ),
      const SizedBox(height: 20),
      ElevatedButton(
        onPressed: saved
            ? null
            : () async {
                await widget.store.record(
                  widget.sessionId,
                  widget.program.name,
                  widget.seconds,
                  widget.completed,
                  widget.finished,
                );
              },
        child: Text(saved ? 'Tersimpan' : 'Simpan Aktivitas'),
      ),
      const SizedBox(height: 8),
      OutlinedButton(
        onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
        child: const Text('Kembali ke Home'),
      ),
    ],
  );
}
