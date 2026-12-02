import 'package:flutter/material.dart';

class Exercise {
  final String id, name, category, equipment, description, safety;
  final int seconds;
  const Exercise(
    this.id,
    this.name,
    this.category,
    this.equipment,
    this.description,
    this.safety,
    this.seconds,
  );
}

class Program {
  final String id, name, category, level, equipment, description;
  final IconData icon;
  final List<String> exerciseIds;
  const Program(
    this.id,
    this.name,
    this.category,
    this.level,
    this.equipment,
    this.description,
    this.icon,
    this.exerciseIds,
  );
}

class Article {
  final String id, title, category, body;
  const Article(this.id, this.title, this.category, this.body);
}

class Challenge {
  final String id, title, description;
  const Challenge(this.id, this.title, this.description);
}

abstract interface class ContentRepository {
  List<Exercise> get exercises;
  List<Program> get programs;
  List<Article> get articles;
  List<Challenge> get challenges;
  Exercise exercise(String id);
}

class MockContentRepository implements ContentRepository {
  const MockContentRepository();
  @override
  List<Exercise> get exercises => Catalog._exercises;
  @override
  List<Program> get programs => Catalog._programs;
  @override
  List<Article> get articles => Catalog._articles;
  @override
  List<Challenge> get challenges => Catalog._challenges;
  @override
  Exercise exercise(String id) => exercises.firstWhere((e) => e.id == id);
}

abstract final class Catalog {
  static ContentRepository repository = const MockContentRepository();
  static List<Exercise> get exercises => repository.exercises;
  static List<Program> get programs => repository.programs;
  static List<Article> get articles => repository.articles;
  static List<Challenge> get challenges => repository.challenges;
  static Exercise exercise(String id) => repository.exercise(id);

  static const _exercises = <Exercise>[
    Exercise(
      'e1',
      'Jalan santai',
      'Cardio',
      'Tanpa alat',
      'Berjalan dengan kecepatan nyaman.',
      'Pilih tempat aman dan berhenti bila tidak nyaman.',
      60,
    ),
    Exercise(
      'e2',
      'Putar bahu',
      'Mobility',
      'Tanpa alat',
      'Putar bahu perlahan ke depan dan belakang.',
      'Gerakkan dalam rentang yang nyaman.',
      40,
    ),
    Exercise(
      'e3',
      'Peregangan betis',
      'Stretching',
      'Tanpa alat',
      'Regangkan betis dengan posisi stabil.',
      'Jangan memaksa rentang gerak.',
      40,
    ),
    Exercise(
      'e4',
      'Duduk berdiri',
      'Strength Basics',
      'Kursi',
      'Bangkit dari kursi lalu duduk kembali perlahan.',
      'Gunakan kursi yang stabil.',
      45,
    ),
    Exercise(
      'e5',
      'Langkah samping',
      'Cardio',
      'Tanpa alat',
      'Melangkah ke samping secara bergantian.',
      'Jaga ruang sekitar tetap lapang.',
      45,
    ),
    Exercise(
      'e6',
      'Putar pergelangan',
      'Warm Up',
      'Tanpa alat',
      'Putar pergelangan tangan dan kaki dengan lembut.',
      'Hentikan jika terasa nyeri.',
      35,
    ),
    Exercise(
      'e7',
      'Peregangan lengan',
      'Stretching',
      'Tanpa alat',
      'Rentangkan lengan secara nyaman.',
      'Hindari gerakan menyentak.',
      40,
    ),
    Exercise(
      'e8',
      'Napas tenang',
      'Recovery',
      'Tanpa alat',
      'Tarik dan hembuskan napas secara alami.',
      'Jangan menahan napas.',
      45,
    ),
    Exercise(
      'e9',
      'Langkah di tempat',
      'Cardio',
      'Tanpa alat',
      'Melangkah ringan di tempat.',
      'Sesuaikan tempo dengan kemampuan.',
      50,
    ),
    Exercise(
      'e10',
      'Mobilitas pinggul',
      'Mobility',
      'Tanpa alat',
      'Gerakkan pinggul perlahan dalam rentang nyaman.',
      'Gunakan tumpuan jika perlu.',
      40,
    ),
    Exercise(
      'e11',
      'Angkat tumit',
      'Strength Basics',
      'Tanpa alat',
      'Angkat tumit perlahan lalu turunkan.',
      'Berpegangan untuk keseimbangan.',
      40,
    ),
    Exercise(
      'e12',
      'Peregangan punggung',
      'Cool Down',
      'Tanpa alat',
      'Panjangkan punggung dengan gerakan lembut.',
      'Jangan memaksa posisi.',
      45,
    ),
    Exercise(
      'e13',
      'Langkah maju',
      'General Fitness',
      'Tanpa alat',
      'Ambil langkah pendek ke depan bergantian.',
      'Pastikan lantai tidak licin.',
      45,
    ),
    Exercise(
      'e14',
      'Mobilitas leher',
      'Mobility',
      'Tanpa alat',
      'Miringkan kepala perlahan ke samping.',
      'Jangan memutar leher berlebihan.',
      35,
    ),
    Exercise(
      'e15',
      'Peregangan paha',
      'Stretching',
      'Tanpa alat',
      'Regangkan paha dengan bantuan tumpuan.',
      'Jaga keseimbangan.',
      40,
    ),
    Exercise(
      'e16',
      'Dorong dinding',
      'Strength Basics',
      'Dinding',
      'Dorong dinding dengan posisi tubuh nyaman.',
      'Pilih permukaan yang kokoh.',
      45,
    ),
    Exercise(
      'e17',
      'Langkah ringan',
      'Warm Up',
      'Tanpa alat',
      'Mulai bergerak dengan langkah ringan.',
      'Awali perlahan.',
      40,
    ),
    Exercise(
      'e18',
      'Goyang tangan',
      'Cool Down',
      'Tanpa alat',
      'Lemaskan tangan setelah bergerak.',
      'Bergerak lembut.',
      35,
    ),
    Exercise(
      'e19',
      'Berdiri seimbang',
      'General Fitness',
      'Tanpa alat',
      'Berdiri stabil sambil memperhatikan keseimbangan.',
      'Dekatkan diri ke tumpuan.',
      40,
    ),
    Exercise(
      'e20',
      'Jeda sadar',
      'Recovery',
      'Tanpa alat',
      'Istirahat dan perhatikan kenyamanan tubuh.',
      'Lanjutkan hanya saat siap.',
      60,
    ),
  ];
  static const _programs = <Program>[
    Program(
      'p1',
      'Mulai Bergerak',
      'General Fitness',
      'Beginner',
      'Tanpa alat',
      'Sesi ringan untuk memulai kebiasaan bergerak.',
      Icons.directions_walk_outlined,
      ['e17', 'e1', 'e2', 'e8'],
    ),
    Program(
      'p2',
      'Kekuatan Dasar',
      'Strength Basics',
      'Beginner',
      'Basic Equipment',
      'Gerakan dasar dengan tempo nyaman.',
      Icons.fitness_center_outlined,
      ['e6', 'e4', 'e11', 'e16', 'e8'],
    ),
    Program(
      'p3',
      'Langkah Aktif',
      'Cardio',
      'Beginner',
      'Tanpa alat',
      'Aktivitas ringan untuk hari aktif.',
      Icons.directions_run_outlined,
      ['e17', 'e5', 'e9', 'e8'],
    ),
    Program(
      'p4',
      'Mobilitas Harian',
      'Mobility',
      'Beginner',
      'Tanpa alat',
      'Gerak lembut untuk fleksibilitas sehari-hari.',
      Icons.accessibility_new_outlined,
      ['e2', 'e10', 'e14', 'e20'],
    ),
    Program(
      'p5',
      'Regang Ringan',
      'Stretching',
      'Beginner',
      'Tanpa alat',
      'Peregangan nyaman tanpa tekanan.',
      Icons.self_improvement_outlined,
      ['e7', 'e3', 'e15', 'e8'],
    ),
    Program(
      'p6',
      'Pemanasan Singkat',
      'Warm Up',
      'Beginner',
      'Tanpa alat',
      'Persiapan ringan sebelum aktivitas.',
      Icons.wb_sunny_outlined,
      ['e6', 'e17', 'e13'],
    ),
    Program(
      'p7',
      'Pendinginan',
      'Cool Down',
      'Beginner',
      'Tanpa alat',
      'Akhiri aktivitas dengan lembut.',
      Icons.air_outlined,
      ['e18', 'e12', 'e8'],
    ),
    Program(
      'p8',
      'Hari Pulih',
      'Recovery',
      'Beginner',
      'Tanpa alat',
      'Waktu untuk berhenti sejenak dan beristirahat.',
      Icons.spa_outlined,
      ['e20', 'e8', 'e3'],
    ),
    Program(
      'p9',
      'Tanpa Alat',
      'No Equipment',
      'Intermediate',
      'Tanpa alat',
      'Rangkaian gerak dasar tanpa perlengkapan.',
      Icons.home_outlined,
      ['e17', 'e13', 'e11', 'e5', 'e8'],
    ),
    Program(
      'p10',
      'Gerak Seimbang',
      'General Fitness',
      'Intermediate',
      'Tanpa alat',
      'Variasi gerak ringan dan keseimbangan.',
      Icons.balance_outlined,
      ['e17', 'e19', 'e10', 'e12', 'e8'],
    ),
  ];
  static const _articles = <Article>[
    Article(
      'a1',
      'Mulai dari yang Nyaman',
      'Exercise Basics',
      'Aktivitas fisik bisa dimulai dari gerakan singkat yang terasa nyaman. Dengarkan tubuhmu, beri jeda, dan tingkatkan perlahan sesuai kebutuhan.',
    ),
    Article(
      'a2',
      'Rutinitas yang Fleksibel',
      'Healthy Habits',
      'Kebiasaan sehat terbentuk lewat pilihan kecil yang realistis. Hari istirahat juga bagian dari rutinitas yang baik.',
    ),
    Article(
      'a3',
      'Makan untuk Energi',
      'Balanced Nutrition',
      'Tubuh yang aktif membutuhkan energi yang cukup. Nikmati makanan beragam dan seimbang, serta minta saran tenaga kesehatan bila punya kebutuhan khusus.',
    ),
    Article(
      'a4',
      'Minum Secukupnya',
      'Hydration',
      'Sediakan air minum dan perhatikan rasa haus. Kebutuhan cairan bisa berbeda menurut cuaca dan aktivitas.',
    ),
    Article(
      'a5',
      'Tidur Mendukung Pemulihan',
      'Sleep & Recovery',
      'Tidur yang cukup memberi kesempatan tubuh dan pikiran untuk pulih. Buat jadwal istirahat yang cocok dengan keseharianmu.',
    ),
    Article(
      'a6',
      'Bergerak dengan Aman',
      'Exercise Safety',
      'Gunakan ruang yang aman, lakukan gerakan sesuai kemampuan, dan berhenti jika timbul nyeri atau pusing.',
    ),
    Article(
      'a7',
      'Jeda Adalah Pilihan Baik',
      'Sleep & Recovery',
      'Kamu boleh mengambil jeda kapan saja. Kemajuan tidak diukur dari memaksa diri setiap hari.',
    ),
    Article(
      'a8',
      'Kenali Gerakan Dasar',
      'Exercise Basics',
      'Mulai dengan memahami instruksi gerakan, lalu coba perlahan. Minta pendampingan bila gerakan terasa sulit.',
    ),
  ];
  static const _challenges = <Challenge>[
    Challenge(
      'c1',
      'Mobility Break',
      'Luangkan waktu untuk gerakan mobilitas yang nyaman.',
    ),
    Challenge(
      'c2',
      'Outdoor Activity',
      'Nikmati waktu singkat di luar ruang yang aman.',
    ),
    Challenge(
      'c3',
      'Hydration Habit',
      'Siapkan air minum untuk aktivitas harian.',
    ),
    Challenge('c4', 'Recovery Day', 'Pilih waktu istirahat yang cukup.'),
    Challenge(
      'c5',
      'Healthy Sleep Routine',
      'Rencanakan waktu tidur yang teratur.',
    ),
    Challenge(
      'c6',
      'Learn About Fitness',
      'Baca satu artikel edukasi singkat.',
    ),
  ];
}
