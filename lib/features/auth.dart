import 'package:flutter/material.dart';
import '../core/store.dart';
import '../core/theme.dart';
import '../shared/widgets.dart';

class OnboardingPage extends StatefulWidget {
  final StrivoStore store;
  const OnboardingPage({super.key, required this.store});
  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final controller = PageController();
  int index = 0;
  static const slides = [
    (
      'Train Smarter',
      'Temukan aktivitas yang sesuai kemampuanmu.',
      Icons.fitness_center_outlined,
    ),
    (
      'Track Your Progress',
      'Pantau perkembangan kebugaranmu.',
      Icons.show_chart_outlined,
    ),
    (
      'Build Healthy Habits',
      'Bangun rutinitas olahraga dan istirahat yang seimbang.',
      Icons.spa_outlined,
    ),
  ];
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: widget.store.finishOnboarding,
                child: const Text('Lewati'),
              ),
            ),
            Expanded(
              child: PageView(
                controller: controller,
                onPageChanged: (v) => setState(() => index = v),
                children: [
                  for (final slide in slides)
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AthleticIllustration(slide.$3),
                        const SizedBox(height: 36),
                        Text(
                          slide.$1,
                          style: Theme.of(context).textTheme.displaySmall,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(slide.$2, textAlign: TextAlign.center),
                      ],
                    ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < 3; i++)
                  Container(
                    margin: const EdgeInsets.all(4),
                    width: i == index ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == index ? S.orange : S.soft,
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (index == 2) {
                    widget.store.finishOnboarding();
                  } else {
                    controller.nextPage(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOut,
                    );
                  }
                },
                child: Text(index == 2 ? 'Mulai' : 'Lanjut'),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class AuthPage extends StatefulWidget {
  final StrivoStore store;
  const AuthPage({super.key, required this.store});
  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final form = GlobalKey<FormState>();
  final name = TextEditingController(),
      email = TextEditingController(),
      password = TextEditingController(),
      confirmPassword = TextEditingController();
  String mode = 'login';
  bool obscure = true,
      agreement = false,
      remember = true,
      busy = false,
      sent = false;
  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    confirmPassword.dispose();
    super.dispose();
  }

  String? validEmail(String? v) =>
      RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(v?.trim() ?? '')
      ? null
      : 'Masukkan alamat email yang valid';
  Future<void> submit() async {
    if (!(form.currentState?.validate() ?? false)) return;
    if (mode == 'register' && !agreement) {
      toast(context, 'Setujui ketentuan demo untuk melanjutkan');
      return;
    }
    setState(() => busy = true);
    await Future.delayed(const Duration(milliseconds: 450));
    if (!mounted) return;
    if (mode == 'forgot') {
      setState(() {
        busy = false;
        sent = true;
      });
      return;
    }
    if (mode == 'login' &&
        email.text.trim() != 'demo@strivo.app' &&
        email.text.trim() != widget.store.email) {
      setState(() => busy = false);
      toast(
        context,
        'Akun demo tidak ditemukan. Gunakan demo@strivo.app atau daftar.',
      );
      return;
    }
    if (mode == 'register') {
      await widget.store.register(name.text.trim(), email.text.trim());
    } else {
      if (email.text.trim() == 'demo@strivo.app') {
        widget.store.name = 'Pengguna Demo';
        widget.store.setupDone = true;
        widget.store.unlocked.add('starter');
        await widget.store.enableDemo();
      }
      await widget.store.login(email.text.trim(), remember: remember);
    }
    if (mounted) setState(() => busy = false);
  }

  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'STRIVO',
    children: [
      const SizedBox(height: 20),
      const Icon(Icons.bolt_rounded, size: 56, color: S.orange),
      const SizedBox(height: 12),
      Text(
        mode == 'register'
            ? 'Buat akun demo'
            : mode == 'forgot'
            ? 'Atur ulang akses'
            : 'Selamat datang kembali',
        style: Theme.of(context).textTheme.headlineMedium,
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 8),
      Text(
        mode == 'login'
            ? 'Masuk untuk melanjutkan perjalanan aktifmu.'
            : 'Semua proses pada tahap ini adalah simulasi lokal.',
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 28),
      Form(
        key: form,
        child: Column(
          children: [
            if (mode == 'register') ...[
              TextFormField(
                controller: name,
                decoration: const InputDecoration(labelText: 'Nama lengkap'),
                validator: (v) =>
                    (v?.trim().isEmpty ?? true) ? 'Nama wajib diisi' : null,
              ),
              const SizedBox(height: 12),
            ],
            TextFormField(
              controller: email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email'),
              validator: validEmail,
            ),
            if (mode != 'forgot') ...[
              const SizedBox(height: 12),
              TextFormField(
                controller: password,
                obscureText: obscure,
                decoration: InputDecoration(
                  labelText: 'Password',
                  suffixIcon: IconButton(
                    tooltip: obscure
                        ? 'Tampilkan password'
                        : 'Sembunyikan password',
                    icon: Icon(
                      obscure
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                    onPressed: () => setState(() => obscure = !obscure),
                  ),
                ),
                validator: (v) =>
                    (v?.length ?? 0) < 6 ? 'Minimal 6 karakter' : null,
              ),
            ],
            if (mode == 'register') ...[
              const SizedBox(height: 12),
              TextFormField(
                controller: confirmPassword,
                obscureText: obscure,
                decoration: const InputDecoration(
                  labelText: 'Konfirmasi password',
                ),
                validator: (v) =>
                    v != password.text ? 'Password tidak cocok' : null,
              ),
              CheckboxListTile(
                value: agreement,
                onChanged: (v) => setState(() => agreement = v ?? false),
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Saya memahami akun ini hanya simulasi lokal.',
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ],
            if (mode == 'login')
              Row(
                children: [
                  Expanded(
                    child: CheckboxListTile(
                      value: remember,
                      onChanged: (v) => setState(() => remember = v ?? true),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      title: const Text(
                        'Ingat saya',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => setState(() {
                      mode = 'forgot';
                      sent = false;
                    }),
                    child: const Text('Lupa password?'),
                  ),
                ],
              ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: busy ? null : submit,
                child: busy
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        mode == 'register'
                            ? 'Buat Akun'
                            : mode == 'forgot'
                            ? 'Simulasikan Reset'
                            : 'Masuk',
                      ),
              ),
            ),
          ],
        ),
      ),
      if (busy)
        const Padding(
          padding: EdgeInsets.only(top: 16),
          child: SkeletonLoading(),
        ),
      if (sent)
        const Padding(
          padding: EdgeInsets.only(top: 16),
          child: Surface(
            color: S.soft,
            child: Text(
              'Simulasi berhasil. Email reset belum benar-benar dikirim karena backend belum terintegrasi.',
            ),
          ),
        ),
      const SizedBox(height: 14),
      Center(
        child: TextButton(
          onPressed: () => setState(() {
            mode = mode == 'login' ? 'register' : 'login';
            sent = false;
            form.currentState?.reset();
          }),
          child: Text(
            mode == 'login' ? 'Belum punya akun? Daftar' : 'Kembali ke Login',
          ),
        ),
      ),
      if (mode == 'login')
        const Center(
          child: Text(
            'Demo: demo@strivo.app • password bebas minimal 6 karakter',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: S.graphite),
          ),
        ),
    ],
  );
}

class SetupPage extends StatefulWidget {
  final StrivoStore store;
  const SetupPage({super.key, required this.store});
  @override
  State<SetupPage> createState() => _SetupPageState();
}

class _SetupPageState extends State<SetupPage> {
  int step = 0;
  static const titles = [
    'Pengalaman olahraga',
    'Aktivitas favorit',
    'Tujuan kebugaran',
    'Peralatan tersedia',
  ];
  static const options = [
    ['Beginner', 'Intermediate'],
    ['Home Workout', 'Mobility', 'Cardio', 'General Fitness'],
    [
      'Stay Active',
      'Improve Mobility',
      'Improve Strength',
      'Build Healthy Habits',
    ],
    ['No Equipment', 'Basic Equipment'],
  ];
  late List<String> values = [
    widget.store.experience,
    widget.store.preference,
    widget.store.goal,
    widget.store.equipment,
  ];
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'Personal Setup',
    children: [
      LinearProgressIndicator(
        value: (step + 1) / 4,
        color: S.orange,
        backgroundColor: S.soft,
      ),
      const SizedBox(height: 30),
      Text(titles[step], style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 8),
      const Text('Pilih yang paling sesuai. Kamu bisa mengubahnya nanti.'),
      const SizedBox(height: 24),
      for (final value in options[step])
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: ChoiceChip(
            label: Text(value),
            selected: values[step] == value,
            onSelected: (_) => setState(() => values[step] = value),
            selectedColor: S.orange,
            backgroundColor: S.white,
          ),
        ),
      const SizedBox(height: 28),
      Row(
        children: [
          if (step > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => step--),
                child: const Text('Kembali'),
              ),
            ),
          if (step > 0) const SizedBox(width: 10),
          Expanded(
            child: ElevatedButton(
              onPressed: () async {
                if (step < 3) {
                  setState(() => step++);
                  return;
                }
                widget.store.experience = values[0];
                widget.store.preference = values[1];
                widget.store.goal = values[2];
                widget.store.equipment = values[3];
                await widget.store.finishSetup();
              },
              child: Text(step == 3 ? 'Selesai' : 'Lanjut'),
            ),
          ),
        ],
      ),
    ],
  );
}
