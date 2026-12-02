import 'package:flutter/material.dart';
import '../core/store.dart';
import '../core/theme.dart';
import '../data/catalog.dart';
import '../shared/widgets.dart';

class ExplorePage extends StatefulWidget {
  final StrivoStore store;
  const ExplorePage({super.key, required this.store});
  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  String query = '', category = 'Semua';
  @override
  Widget build(BuildContext context) {
    final ex = Catalog.exercises
        .where(
          (e) =>
              (category == 'Semua' || e.category == category) &&
              e.name.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
    return PageFrame(
      title: 'Explore',
      children: [
        TextField(
          onChanged: (v) => setState(() => query = v),
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: 'Cari gerakan',
          ),
        ),
        const SectionTitle('Kategori'),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final c in [
                'Semua',
                'Cardio',
                'Mobility',
                'Stretching',
                'Strength Basics',
                'Recovery',
                'Warm Up',
                'Cool Down',
              ])
                Padding(
                  padding: const EdgeInsets.only(right: 8),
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
        const SectionTitle('Perpustakaan Gerak'),
        if (ex.isEmpty)
          const EmptyView(
            'Gerakan tidak ditemukan',
            'Coba kategori atau nama lain.',
          ),
        for (final e in ex)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(
              Icons.accessibility_new_outlined,
              color: S.orange,
            ),
            title: Text(e.name),
            subtitle: Text(e.category),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              widget.store.markExplored();
              Navigator.push(
                context,
                StrivoRoute(
                  builder: (_) =>
                      ExerciseDetail(store: widget.store, exercise: e),
                ),
              );
            },
          ),
        const SectionTitle('Artikel Pilihan'),
        for (final a in Catalog.articles)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.menu_book_outlined, color: S.orange),
            title: Text(a.title),
            subtitle: Text('${a.category}  -  2 menit baca'),
            onTap: () => Navigator.push(
              context,
              StrivoRoute(
                builder: (_) => ArticleDetail(store: widget.store, article: a),
              ),
            ),
          ),
        const SectionTitle('Konten Tersimpan'),
        if (widget.store.bookmarks.isEmpty)
          const EmptyView(
            'Belum ada bookmark',
            'Simpan gerakan atau artikel yang ingin dibaca lagi.',
          ),
        for (final id in widget.store.bookmarks)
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
                    ? ExerciseDetail(
                        store: widget.store,
                        exercise: Catalog.exercise(id),
                      )
                    : ArticleDetail(
                        store: widget.store,
                        article: Catalog.articles.firstWhere((a) => a.id == id),
                      ),
              ),
            ),
          ),
      ],
    );
  }
}

class ExerciseDetail extends StatelessWidget {
  final StrivoStore store;
  final Exercise exercise;
  const ExerciseDetail({
    super.key,
    required this.store,
    required this.exercise,
  });
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'Detail Gerakan',
    actions: [
      IconButton(
        tooltip: 'Simpan gerakan',
        onPressed: () => store.toggleBookmark(exercise.id),
        icon: Icon(
          store.bookmarks.contains(exercise.id)
              ? Icons.bookmark
              : Icons.bookmark_border,
        ),
      ),
    ],
    children: [
      const ObjectArt(Icons.accessibility_new_outlined),
      const SizedBox(height: 20),
      Text(exercise.name, style: Theme.of(context).textTheme.headlineMedium),
      Wrap(
        spacing: 8,
        children: [
          Chip(label: Text(exercise.category)),
          const Chip(label: Text('Beginner')),
          Chip(label: Text(exercise.equipment)),
        ],
      ),
      const SectionTitle('Cara bergerak'),
      Text(exercise.description),
      const SectionTitle('Keamanan'),
      Text(exercise.safety),
      const SizedBox(height: 20),
      const DemoLabel(),
    ],
  );
}

class ArticleDetail extends StatefulWidget {
  final StrivoStore store;
  final Article article;
  const ArticleDetail({super.key, required this.store, required this.article});
  @override
  State<ArticleDetail> createState() => _ArticleDetailState();
}

class _ArticleDetailState extends State<ArticleDetail> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.store.markRead();
    });
  }

  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'Artikel',
    actions: [
      IconButton(
        tooltip: 'Simpan artikel',
        onPressed: () => widget.store.toggleBookmark(widget.article.id),
        icon: Icon(
          widget.store.bookmarks.contains(widget.article.id)
              ? Icons.bookmark
              : Icons.bookmark_border,
        ),
      ),
    ],
    children: [
      const ObjectArt(Icons.menu_book_outlined),
      const SizedBox(height: 22),
      Text(
        widget.article.title,
        style: Theme.of(context).textTheme.headlineMedium,
      ),
      const SizedBox(height: 8),
      Text('${widget.article.category}  -  2 menit baca'),
      const SizedBox(height: 24),
      Text(
        widget.article.body,
        style: const TextStyle(fontSize: 16, height: 1.6, color: S.dark),
      ),
    ],
  );
}
