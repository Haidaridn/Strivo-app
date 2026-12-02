# PRODUCT REQUIREMENTS DOCUMENT (PRD)

# STRIVO — Fitness & Activity App

## 1. Project Overview

| Information          | Details                        |
| -------------------- | ------------------------------ |
| Application Name     | STRIVO                         |
| Application Category | Fitness, Sports & Wellness     |
| Platform             | Mobile Application             |
| Development Scope    | Frontend Development           |
| Target Audience      | Remaja laki-laki               |
| Design Concept       | Modern Athletic Minimalism     |
| Design Style         | Sporty, Modern, Clean, Premium |
| Suggested Framework  | Flutter                        |
| Document Version     | 1.0                            |
| Development Phase    | Minimum Viable Product (MVP)   |

## 2. Role & Objective

Bertindaklah sebagai Senior Frontend Developer, Mobile App Developer, UI/UX Designer, dan Product Designer profesional.

Tugas utama adalah merancang dan mengembangkan frontend aplikasi olahraga bernama **STRIVO** dengan kualitas visual yang modern, profesional, interaktif, responsif, dan konsisten.

Aplikasi harus memberikan pengalaman olahraga yang menyenangkan, mudah dipahami, serta membantu pengguna membangun kebiasaan olahraga yang sehat dan berkelanjutan.

Seluruh halaman harus memiliki identitas visual yang sama dan mengikuti design system yang telah ditentukan dalam PRD ini.

## 3. Product Vision

**STRIVO — Move. Grow. Thrive.**

STRIVO merupakan aplikasi fitness companion yang membantu remaja memulai aktivitas olahraga, mengikuti program latihan sesuai kemampuan, memantau perkembangan kebugaran, serta memahami pentingnya kesehatan, istirahat, dan konsistensi.

STRIVO tidak hanya berfungsi sebagai aplikasi panduan olahraga, tetapi juga sebagai platform pendukung perjalanan kebugaran pengguna.

### Product Goals

- Mempermudah pengguna memulai aktivitas olahraga.
- Menyediakan panduan dan program olahraga yang terstruktur.
- Membantu pengguna membangun kebiasaan olahraga sehat.
- Menampilkan perkembangan aktivitas secara informatif.
- Memberikan motivasi melalui gamification yang positif.
- Meningkatkan pemahaman mengenai kebugaran dan pemulihan.
- Memberikan pengalaman aplikasi yang modern dan menyenangkan.

## 4. Target Audience

Target utama STRIVO adalah remaja laki-laki yang:

- Baru memulai aktivitas olahraga.
- Ingin meningkatkan kebugaran dan kemampuan fisik.
- Membutuhkan panduan olahraga yang mudah dipahami.
- Ingin memiliki jadwal aktivitas yang lebih teratur.
- Ingin memantau perkembangan kemampuan dan kebiasaan olahraga.
- Tertarik menggunakan aplikasi olahraga modern dan interaktif.

Aplikasi harus menggunakan pendekatan yang ramah bagi pemula dan tidak mendorong perbandingan bentuk tubuh, olahraga berlebihan, maupun standar penampilan fisik tertentu.

## 5. Development Scope

### In Scope

- Frontend application.
- UI/UX implementation.
- Navigation and routing.
- Interactive components.
- Form validation.
- Mock data and dummy content.
- Local state management.
- Local data persistence.
- Animation and micro-interactions.
- Responsive mobile layout.
- Reusable UI components.
- Simulated authentication flow.

### Out of Scope

Untuk tahap pengembangan ini, tidak perlu mengimplementasikan:

- Backend server.
- Real authentication service.
- Cloud database.
- External API integration.
- Payment gateway.
- Subscription system.
- Smartwatch integration.
- AI personal trainer.
- Real-time communication.
- Social media system.

Struktur frontend harus tetap modular agar integrasi backend dapat dilakukan pada tahap pengembangan berikutnya.

## 6. Visual Identity & Design Concept

### 6.1 Design Concept

**Modern Athletic Minimalism**

Menggabungkan desain minimalis modern dengan identitas visual olahraga yang energik melalui kombinasi dark charcoal, sport orange, white, dan neutral gray.

Karakteristik desain:

- Clean and minimalist.
- Sporty and energetic.
- Modern and premium.
- Strong visual hierarchy.
- Rounded interface components.
- Balanced white space.
- High-contrast surfaces.
- Smooth and dynamic interactions.
- Friendly for beginners.

Hindari desain yang terlalu futuristik, cyberpunk, penuh efek neon, terlalu agresif, atau memiliki terlalu banyak elemen dekoratif.

### 6.2 Color Palette

Gunakan palet warna berikut secara konsisten pada seluruh aplikasi.

| Color Name    | HEX Code  | Usage                                                    |
| ------------- | --------- | -------------------------------------------------------- |
| Dark Charcoal | `#23282C` | Dark surface, primary text, dark cards, splash screen    |
| Sport Orange  | `#FE620F` | Primary button, accent, active state, progress indicator |
| Off White     | `#FAFAFA` | Main application background                              |
| Pure White    | `#FFFFFF` | Card surface, text on dark surfaces                      |
| Graphite Gray | `#4F5257` | Secondary text, secondary components                     |
| Soft Gray     | `#F1F1F1` | Secondary background, divider, inactive components       |

### Color Usage Guidelines

- Gunakan Off White sebagai background utama aplikasi.
- Gunakan Dark Charcoal untuk komponen yang membutuhkan penekanan visual.
- Gunakan Sport Orange sebagai warna identitas utama STRIVO.
- Hindari penggunaan warna oranye secara berlebihan.
- Gunakan Pure White untuk card pada halaman terang.
- Gunakan Graphite Gray untuk informasi sekunder pada permukaan terang.
- Pastikan teks memiliki kontras yang memadai.
- Gunakan Dark Charcoal sebagai warna teks pada tombol Sport Orange.
- Jangan menambahkan warna dekoratif baru di luar palet tanpa alasan yang jelas.

### 6.3 Typography

Gunakan **Plus Jakarta Sans** sebagai font utama aplikasi.

| Typography      | Font Size | Font Weight |
| --------------- | --------- | ----------- |
| Display Heading | 32 px     | 700–800     |
| Page Heading    | 24–28 px  | 700         |
| Section Heading | 18–20 px  | 600–700     |
| Card Title      | 16–18 px  | 600         |
| Body Text       | 14–16 px  | 400–500     |
| Button Text     | 14–16 px  | 600         |
| Caption         | 12 px     | 400–500     |
| Statistics      | 24–32 px  | 700–800     |

Ukuran harus adaptif terhadap pengaturan ukuran teks pengguna.

### 6.4 Iconography

Gunakan Lucide Icons atau icon library dengan karakteristik visual yang serupa.

Ketentuan:

- Gunakan outline icons secara konsisten.
- Stroke width sekitar 1.5–2 px.
- Gunakan filled icons hanya jika diperlukan sebagai active state.
- Ukuran ikon standar 20–24 px.
- Hindari mencampurkan berbagai gaya icon pack.

### 6.5 Visual Assets

**Dilarang menggunakan foto manusia pada seluruh bagian aplikasi.**

Larangan tersebut berlaku pada:

- Splash screen.
- Onboarding.
- Authentication.
- Home dashboard.
- Workout banner.
- Workout thumbnails.
- Exercise details.
- Educational content.
- Profile avatar.
- Achievement graphics.

Gunakan alternatif visual berikut:

- 3D sports equipment illustration.
- Minimalist stickman illustration.
- Abstract geometric shapes.
- Vector illustration.
- Fitness equipment icons.
- Line art illustration.
- Abstract motion graphics.

Contoh objek visual:

- Dumbbell.
- Kettlebell.
- Jump rope.
- Running shoes.
- Exercise mat.
- Stopwatch.
- Water bottle.

Ilustrasi harus memiliki gaya visual yang konsisten. Jangan menggunakan model manusia realistis atau ilustrasi yang menekankan bentuk tubuh ideal.

## 7. Application Design System

### 7.1 Spacing System

Gunakan sistem spacing berbasis kelipatan 4.

| Token | Value |
| ----- | ----- |
| XS    | 4 px  |
| SM    | 8 px  |
| MD    | 12 px |
| LG    | 16 px |
| XL    | 24 px |
| XXL   | 32 px |
| XXXL  | 48 px |

### 7.2 Border Radius

| Component            | Radius       |
| -------------------- | ------------ |
| Small Component      | 8 px         |
| Input Field          | 12–16 px     |
| Button               | 14–16 px     |
| Standard Card        | 16–20 px     |
| Large Card           | 24 px        |
| Modal / Bottom Sheet | 24–28 px     |
| Badge                | Full rounded |

### 7.3 Reusable Components

Buat komponen yang dapat digunakan kembali di berbagai halaman.

- Primary Button.
- Secondary Button.
- Outline Button.
- Icon Button.
- Text Input Field.
- Password Input Field.
- Search Bar.
- Category Chip.
- Filter Chip.
- Workout Card.
- Exercise Card.
- Statistic Card.
- Achievement Card.
- Progress Bar.
- Circular Progress Indicator.
- Activity Chart.
- Calendar Component.
- Bottom Navigation Bar.
- Custom App Bar.
- Bottom Sheet.
- Confirmation Dialog.
- Snackbar.
- Skeleton Loading.
- Empty State.
- Error State.

Gunakan central design tokens atau theme configuration. Hindari hardcoding warna, typography, radius, dan spacing secara berulang pada setiap halaman.

## 8. Application Navigation

Gunakan Bottom Navigation Bar dengan lima menu utama.

| Menu     | Icon       | Function                        |
| -------- | ---------- | ------------------------------- |
| Home     | House      | Dashboard utama                 |
| Workout  | Dumbbell   | Program dan sesi olahraga       |
| Explore  | Compass    | Exercise library dan edukasi    |
| Progress | Chart      | Statistik dan riwayat aktivitas |
| Profile  | User Round | Profil dan pengaturan           |

### Navigation Requirements

- Active state menggunakan Sport Orange.
- Inactive state menggunakan Graphite Gray.
- Gunakan ikon dan label pada setiap menu.
- Pertahankan state halaman ketika berpindah tab.
- Bottom navigation hanya ditampilkan pada halaman utama.
- Sembunyikan bottom navigation pada authentication dan active workout session.
- Gunakan smooth transition ketika berpindah halaman.

## 9. Application User Flow

### First-Time User

Launch Application → Animated Splash Screen → Onboarding → Login / Register → Personal Setup → Home Dashboard.

### Returning User — Not Authenticated

Launch Application → Animated Splash Screen → Login → Home Dashboard.

### Returning User — Authenticated

Launch Application → Animated Splash Screen → Authentication Check → Home Dashboard.

### Workout Flow

Home / Workout → Select Program → Workout Detail → Session Preparation → Active Workout → Session Summary → Progress.

### Explore Flow

Explore → Select Category → Search / Filter → Exercise Detail atau Article Detail.

## 10. Functional Requirements

### FR-01 — Animated Splash Screen

Splash screen merupakan halaman pertama yang wajib ditampilkan ketika aplikasi dibuka.

#### UI Components

- STRIVO logo.
- Application name.
- Tagline: Move. Grow. Thrive.
- Animated loading indicator.
- Minimalist geometric elements.

#### Design

- Background: `#23282C`.
- Logo accent: `#FE620F`.
- Main text: `#FFFFFF`.
- Loading track: `#4F5257`.

#### Animation

- Logo fade-in.
- Smooth scale animation.
- Animated logo reveal.
- Loading indicator animation.
- Smooth transition menuju halaman berikutnya.

Gunakan durasi animasi sekitar 1,5–2 detik tanpa memperlambat proses masuk aplikasi secara tidak perlu.

Splash screen wajib ditampilkan sebelum halaman login.

### FR-02 — Onboarding Screen

Onboarding memperkenalkan manfaat utama STRIVO kepada pengguna baru.

#### Onboarding Content

| Slide | Title                | Description                                            |
| ----- | -------------------- | ------------------------------------------------------ |
| 1     | Train Smarter        | Temukan aktivitas yang sesuai kemampuanmu.             |
| 2     | Track Your Progress  | Pantau perkembangan kebugaranmu.                       |
| 3     | Build Healthy Habits | Bangun rutinitas olahraga dan istirahat yang seimbang. |

#### UI Components

- 3D object illustration.
- Heading and description.
- Page indicator.
- Skip button.
- Next button.
- Get Started button.

#### Functional Requirements

- Mendukung horizontal swipe.
- Onboarding hanya ditampilkan pada penggunaan pertama.
- Pengguna dapat melewati onboarding.
- Status onboarding disimpan secara lokal.

### FR-03 — Login Screen

#### UI Components

- STRIVO logo.
- Welcome heading.
- Email input.
- Password input.
- Show/hide password.
- Remember me.
- Forgot Password.
- Login button.
- Register navigation.

#### Functional Requirements

- Email format validation.
- Required field validation.
- Loading state ketika tombol login ditekan.
- Simulated login menggunakan akun demo.
- Menampilkan pesan kesalahan apabila input tidak valid.
- Navigasi menuju Home Dashboard setelah login berhasil.

Jangan menyimpan password atau kredensial asli pengguna dalam local storage.

### FR-04 — Register Screen

#### UI Components

- Full name input.
- Email input.
- Password input.
- Confirm password input.
- Agreement checkbox.
- Create Account button.
- Login navigation.

#### Functional Requirements

- Required field validation.
- Email validation.
- Password confirmation validation.
- Simulated account registration.
- Navigasi menuju Personal Setup setelah registrasi berhasil.

Seluruh proses registrasi pada fase frontend merupakan simulasi dan tidak mengirim data ke server.

### FR-05 — Forgot Password Screen

#### UI Components

- Email input.
- Reset Password button.
- Success feedback.
- Back to Login button.

Gunakan simulasi reset password. Berikan informasi bahwa email reset belum benar-benar dikirim karena backend belum terintegrasi.

### FR-06 — Personal Setup

Halaman untuk menyesuaikan pengalaman aplikasi berdasarkan preferensi pengguna.

#### Setup Options

| Question               | Options                                                               |
| ---------------------- | --------------------------------------------------------------------- |
| Fitness Experience     | Beginner, Intermediate                                                |
| Activity Preference    | Home Workout, Mobility, Cardio, General Fitness                       |
| Fitness Goal           | Stay Active, Improve Mobility, Improve Strength, Build Healthy Habits |
| Equipment Availability | No Equipment, Basic Equipment                                         |

#### Functional Requirements

- Single atau multiple selection sesuai jenis pertanyaan.
- Setup progress indicator.
- Back and Continue button.
- Simpan preferensi secara lokal.
- Gunakan preferensi untuk menyesuaikan rekomendasi mock program.

Tidak perlu meminta berat badan, ukuran tubuh, foto tubuh, atau target tinggi badan.

### FR-07 — Home Dashboard

Home merupakan halaman utama aplikasi yang memberikan ringkasan aktivitas pengguna.

#### Page Sections

**A. Header**

- Greeting pengguna.
- Current date.
- Notification button.
- Avatar berbentuk inisial atau ikon.

**B. Weekly Activity Overview**

- Dark charcoal card.
- Orange activity chart.
- Weekly activity summary.
- Completed sessions.
- Weekly activity distribution.

**C. Today's Activity**

- Recommended workout atau recovery activity.
- Program title.
- Difficulty level.
- Equipment information.
- View Session button.

**D. Quick Statistics**

- Completed workouts.
- Active days.
- Rest days.
- Achievements.

**E. Quick Actions**

- Explore Workout.
- Exercise Library.
- Activity Calendar.

**F. Recommended Programs**

- Horizontal scrollable workout cards.
- Program category.
- Object illustration.
- Difficulty label.
- View Details action.

**G. Daily Wellness Tips**

- Informasi singkat mengenai olahraga, tidur, hidrasi, dan pemulihan.

Dashboard harus menggunakan kombinasi light background, dark statistic card, dan orange accent seperti referensi desain.

### FR-08 — Workout Screen

Halaman untuk menemukan program olahraga.

#### UI Components

- Page heading.
- Search bar.
- Category chips.
- Difficulty filter.
- Equipment filter.
- Featured workout card.
- Workout program list.

#### Workout Categories

- General Fitness.
- Strength Basics.
- Cardio.
- Mobility.
- Stretching.
- Warm Up.
- Cool Down.
- Recovery.
- No Equipment.

#### Functional Requirements

- Search workout berdasarkan nama.
- Filter berdasarkan kategori.
- Filter berdasarkan tingkat kemampuan.
- Filter berdasarkan peralatan.
- Reset filter.
- Empty state ketika hasil tidak ditemukan.
- Navigasi menuju Workout Detail.

### FR-09 — Workout Detail Screen

#### UI Components

- Custom back button.
- Sports equipment illustration.
- Program title.
- Program description.
- Difficulty badge.
- Estimated duration.
- Required equipment.
- Safety information.
- Exercise list.
- Start Workout button.

#### Exercise List Components

- Exercise name.
- Minimalist illustration.
- Exercise description.
- Estimated duration.
- Exercise order.

Pengguna harus dapat melihat isi program sebelum memulai sesi.

Seluruh contoh program pada tahap mock data harus diberi label sebagai konten demonstrasi. Program olahraga untuk remaja perlu ditinjau sebelum digunakan sebagai panduan nyata.

### FR-10 — Active Workout Session

Halaman interaktif untuk mengikuti sesi aktivitas.

#### UI Components

- Current exercise name.
- Exercise illustration.
- Session progress indicator.
- Exercise timer.
- Exercise instruction.
- Pause button.
- Resume button.
- Next button.
- Previous button.
- Skip button.
- End Session button.

#### Functional Requirements

- Timer dapat dimulai, dijeda, dan dilanjutkan.
- Pengguna dapat melewati gerakan.
- Progress indicator mengikuti urutan aktivitas.
- Pengguna dapat memilih istirahat kapan saja.
- Timer tidak memaksa pengguna menyelesaikan aktivitas.
- Confirmation dialog sebelum mengakhiri sesi.
- Menampilkan recovery screen jika diperlukan.
- Navigasi menuju Workout Summary.

Gunakan Dark Charcoal sebagai background utama dan Sport Orange untuk kontrol aktif.

Tidak boleh memberikan penalti apabila pengguna berhenti, melewati gerakan, atau memilih beristirahat.

### FR-11 — Recovery Screen

Halaman istirahat yang muncul di antara aktivitas atau saat dipilih pengguna.

#### UI Components

- Recovery heading.
- Circular countdown.
- Breathing-inspired animation.
- Rest duration control.
- Continue when ready button.
- End Session option.

Pengguna dapat menambah waktu istirahat atau mengakhiri sesi sesuai kebutuhan.

### FR-12 — Workout Summary Screen

Halaman ringkasan setelah pengguna menyelesaikan atau mengakhiri sesi.

#### UI Components

- Completion illustration.
- Session title.
- Completed activities.
- Session duration.
- Personal feedback.
- Achievement notification jika tersedia.
- Save Activity button.
- Back to Home button.

#### Functional Requirements

- Ringkasan dihasilkan berdasarkan sesi pengguna.
- Aktivitas dapat disimpan ke riwayat lokal.
- Statistik dashboard diperbarui.
- Data tidak boleh tersimpan dua kali.
- Gunakan feedback positif tanpa memberikan tekanan terhadap pengguna.

### FR-13 — Explore Screen

Explore menyediakan exercise library dan konten edukasi.

#### Page Sections

- Search bar.
- Exercise categories.
- Exercise library.
- Recommended articles.
- Health and wellness tips.
- Saved content.

#### Education Categories

- Exercise Basics.
- Healthy Habits.
- Balanced Nutrition.
- Hydration.
- Sleep & Recovery.
- Exercise Safety.

Konten nutrisi berfokus pada kebutuhan energi yang cukup dan pola makan seimbang, bukan pembatasan kalori atau target penurunan berat badan.

### FR-14 — Exercise Detail Screen

#### UI Components

- Exercise title.
- Stickman atau vector illustration.
- Exercise category.
- Difficulty level.
- Equipment information.
- Description.
- Movement overview.
- Safety information.
- Bookmark button.

#### Functional Requirements

- Menampilkan informasi berdasarkan exercise yang dipilih.
- Pengguna dapat menyimpan exercise sebagai bookmark.
- Mendukung navigasi kembali.
- Bookmark disimpan secara lokal.

### FR-15 — Article Detail Screen

#### UI Components

- Article title.
- Abstract atau object illustration.
- Category label.
- Estimated reading time.
- Article content.
- Bookmark button.

Konten harus informatif, mudah dipahami, dan tidak menggunakan foto manusia.

### FR-16 — Progress Screen

Halaman untuk menampilkan riwayat dan perkembangan aktivitas pengguna.

#### Page Sections

**A. Activity Overview**

- Total completed sessions.
- Active days.
- Rest days.
- Total achievements.

**B. Activity Chart**

- Weekly activity chart.
- Monthly activity chart.
- Activity distribution.

**C. Activity Calendar**

- Completed workout.
- Planned activity.
- Recovery day.
- Rest day.

**D. Workout History**

- Activity name.
- Activity date.
- Session duration.
- Completion status.

**E. Achievement Collection**

- Unlocked achievements.
- Locked achievements.
- Achievement description.

#### Functional Requirements

- Switch antara weekly dan monthly statistics.
- Filter workout history.
- Calendar date selection.
- Menampilkan detail aktivitas.
- Statistik diperbarui berdasarkan riwayat lokal.
- Menampilkan empty state bagi pengguna baru.

Progress difokuskan pada kemampuan, partisipasi, dan kebiasaan sehat. Jangan menggunakan body measurement tracker, body comparison, atau transformasi before-after.

### FR-17 — Activity Calendar

#### UI Components

- Monthly calendar.
- Month navigation.
- Selected date.
- Activity indicators.
- Planned workout list.
- Add Activity button.

#### Functional Requirements

- Memilih tanggal.
- Menambahkan rencana aktivitas.
- Mengubah jadwal aktivitas.
- Menghapus jadwal.
- Menampilkan rest day.
- Menampilkan activity history.
- Menyimpan perubahan secara lokal.

### FR-18 — Daily Wellness Challenge

Fitur tantangan ringan yang membantu membangun kebiasaan sehat.

#### Challenge Categories

- Mobility Break.
- Outdoor Activity.
- Hydration Habit.
- Recovery Day.
- Healthy Sleep Routine.
- Learn About Fitness.

#### Functional Requirements

- Menampilkan challenge card.
- Challenge detail.
- Mark as Completed.
- Optional participation.
- Completion feedback.

Hindari tantangan ekstrem, target latihan berlebihan, leaderboard bentuk tubuh, dan sistem streak yang menghukum pengguna saat beristirahat.

### FR-19 — Achievement Screen

Gunakan gamification sederhana dengan sistem pencapaian yang positif.

| Achievement      | Unlock Condition                      |
| ---------------- | ------------------------------------- |
| First Step       | Menyelesaikan aktivitas pertama       |
| Explorer         | Mengeksplorasi exercise library       |
| Healthy Balance  | Mencatat aktivitas dan hari istirahat |
| Knowledge Seeker | Membaca artikel edukasi               |
| Planner          | Membuat jadwal aktivitas              |
| STRIVO Starter   | Menyelesaikan personal setup          |

#### UI Components

- Achievement grid.
- Custom badge illustration.
- Locked state.
- Unlocked state.
- Achievement detail.
- Unlock animation.

Gunakan kombinasi orange, charcoal, dan neutral gray pada seluruh badge.

### FR-20 — Notification Screen

#### Notification Types

- Planned workout.
- Recovery reminder.
- Achievement unlocked.
- Educational tips.
- Application information.

#### Functional Requirements

- Read and unread states.
- Mark all as read.
- Delete notification.
- Empty state.
- Mock notification data.

Tidak perlu mengintegrasikan push notification service pada tahap frontend.

### FR-21 — Profile Screen

#### UI Components

- Avatar berbentuk inisial atau ikon.
- User name.
- User email.
- Fitness preference.
- Achievement preview.
- Settings menu.
- Logout button.

#### Profile Menu

- Edit Profile.
- Fitness Preferences.
- Activity History.
- Saved Content.
- Achievements.
- Notification Settings.
- Appearance.
- Help & Support.
- Privacy Policy.
- About STRIVO.
- Logout.

### FR-22 — Settings Screen

#### Functional Requirements

- Edit nama tampilan.
- Edit fitness preference.
- Toggle mock notification preferences.
- Toggle sound effects.
- Toggle reduced motion.
- Reset demo data.
- Logout confirmation.

Gunakan light interface dengan charcoal cards sebagai tema utama. Full dark mode tidak diwajibkan pada fase MVP.

## 11. Animation & Micro-Interactions

Gunakan konsep **Smooth Athletic Motion**.

| Component         | Animation                   |
| ----------------- | --------------------------- |
| Splash Screen     | Logo reveal, fade, scale    |
| Page Transition   | Smooth fade and slide       |
| Bottom Navigation | Animated active indicator   |
| Button            | Subtle scale feedback       |
| Workout Card      | Smooth interaction feedback |
| Progress Bar      | Animated progress fill      |
| Statistic Chart   | Smooth chart reveal         |
| Achievement       | Badge reveal                |
| Loading           | Skeleton shimmer            |
| Bottom Sheet      | Smooth slide-up             |
| Timer             | Circular progress animation |

### Animation Guidelines

- Gunakan durasi sekitar 150–350 ms untuk micro-interactions.
- Animasi harus mendukung fungsi dan pengalaman pengguna.
- Hindari animasi berlebihan.
- Hindari animasi yang menghambat navigasi.
- Hindari flashing effects.
- Hormati pengaturan reduced motion.
- Prioritaskan performa aplikasi.

## 12. Responsive Design Requirements

Aplikasi harus menggunakan pendekatan mobile-first.

| Screen Width   | Layout                   |
| -------------- | ------------------------ |
| 320–359 dp     | Compact mobile           |
| 360–399 dp     | Standard mobile          |
| 400–599 dp     | Large mobile             |
| 600 dp ke atas | Tablet / adaptive layout |

### Requirements

- Tidak terjadi horizontal overflow.
- Tidak terjadi text clipping.
- Gunakan flexible dan adaptive layout.
- Mendukung SafeArea.
- Keyboard tidak menutupi input aktif.
- Seluruh halaman yang memiliki konten panjang dapat di-scroll.
- Minimum interactive touch target sekitar 48 × 48 dp.
- Card dan grid menyesuaikan ukuran layar.
- Tampilan tetap dapat digunakan ketika ukuran teks diperbesar.

## 13. Frontend Architecture

Jika menggunakan Flutter, gunakan arsitektur modular berbasis fitur.

Suggested project structure:

```
lib/
├── main.dart
├── app/
│   ├── app.dart
│   └── router.dart
├── core/
│   ├── theme/
│   ├── constants/
│   ├── utils/
│   ├── services/
│   └── storage/
├── shared/
│   ├── widgets/
│   ├── animations/
│   └── models/
├── features/
│   ├── splash/
│   ├── onboarding/
│   ├── authentication/
│   ├── personal_setup/
│   ├── home/
│   ├── workout/
│   ├── explore/
│   ├── progress/
│   ├── calendar/
│   ├── challenge/
│   ├── achievement/
│   ├── notification/
│   └── profile/
└── data/
    ├── mock/
    ├── models/
    └── repositories/
```

### Technical Requirements

- Separate UI, application state, dan data layer.
- Gunakan reusable widgets.
- Gunakan centralized theme configuration.
- Gunakan centralized routing.
- Gunakan repository abstraction untuk mock data.
- Gunakan state management yang konsisten.
- Hindari duplikasi kode.
- Jangan menempatkan seluruh halaman dalam satu file.
- Persiapkan struktur agar mudah diintegrasikan dengan backend.

## 14. Mock Data Requirements

Siapkan dummy data yang saling terhubung, bukan sekadar placeholder visual.

| Data Type               | Minimum Quantity |
| ----------------------- | ---------------- |
| Workout Programs        | 10               |
| Exercise Items          | 20               |
| Educational Articles    | 8                |
| Achievements            | 6                |
| Wellness Challenges     | 6                |
| Sample Notifications    | 5                |
| Sample Activity History | 14 days          |
| User Profile            | 1 demo account   |

### Data Models

- UserProfile.
- FitnessPreference.
- WorkoutProgram.
- Exercise.
- WorkoutSession.
- ActivityRecord.
- ScheduledActivity.
- Achievement.
- Challenge.
- Notification.
- Article.
- UserSettings.

Dashboard, progress, activity history, dan achievements harus menggunakan sumber data lokal yang sama agar perubahan state tetap konsisten.

Sample Activity History hanya tersedia dalam demo mode. Riwayat pengguna baru harus dimulai dari kondisi kosong.

## 15. UI State Requirements

Setiap halaman yang relevan harus mendukung kondisi berikut:

- Initial State.
- Loading State.
- Success State.
- Empty State.
- Error State.
- Disabled State.
- Selected State.

Gunakan skeleton loading, snackbar, dialog, dan empty state illustration secara konsisten.

Jangan menggunakan tombol yang tidak berfungsi, navigasi yang tidak memiliki tujuan, atau halaman kosong tanpa penjelasan.

Jika fitur membutuhkan backend, tampilkan sebagai simulasi yang jelas.

## 16. Accessibility & Usability

- Gunakan kontras teks yang memadai.
- Jangan menggunakan warna sebagai satu-satunya indikator status.
- Berikan label pada icon-only buttons.
- Gunakan typography yang mudah dibaca.
- Mendukung screen reader pada komponen utama.
- Berikan feedback ketika pengguna melakukan interaksi.
- Tampilkan pesan validasi yang jelas.
- Gunakan confirmation dialog untuk tindakan destruktif.
- Pastikan pengguna dapat menjeda atau keluar dari sesi olahraga kapan saja.
- Gunakan bahasa yang positif, informatif, dan tidak menghakimi.

## 17. Development Priority

### Phase 1 — Core Foundation

- Project structure.
- Design system.
- Reusable components.
- Animated splash screen.
- Onboarding.
- Authentication UI.
- Personal setup.
- Bottom navigation.

### Phase 2 — Core Features

- Home dashboard.
- Workout screen.
- Workout detail.
- Active workout session.
- Recovery screen.
- Workout summary.

### Phase 3 — Supporting Features

- Explore.
- Exercise library.
- Article detail.
- Progress tracker.
- Activity calendar.
- Activity history.

### Phase 4 — Engagement Features

- Daily wellness challenge.
- Achievements.
- Notifications.
- Saved content.
- Profile.
- Settings.

### Phase 5 — Final Refinement

- Animation improvement.
- Responsive testing.
- Accessibility testing.
- UI consistency review.
- Functional testing.
- Performance optimization.
- Bug fixing.

## 18. Acceptance Criteria

Frontend STRIVO dinyatakan selesai apabila:

- [ ] Seluruh halaman yang tercantum dalam PRD tersedia.
- [ ] Color palette diterapkan secara konsisten.
- [ ] Typography dan iconography konsisten.
- [ ] Tidak terdapat foto manusia di seluruh aplikasi.
- [ ] Animated splash screen tampil sebelum login.
- [ ] Onboarding berfungsi dengan benar.
- [ ] Authentication simulation berfungsi.
- [ ] Bottom navigation berfungsi.
- [ ] Search dan filter berfungsi.
- [ ] Workout timer dapat dijalankan, dijeda, dan dilanjutkan.
- [ ] Workout session dapat dihentikan kapan saja.
- [ ] Workout summary dapat disimpan.
- [ ] Progress tracker terhubung dengan activity history.
- [ ] Activity calendar dapat dikelola.
- [ ] Achievement system berfungsi.
- [ ] Bookmark dapat disimpan dan dihapus.
- [ ] Profile dan settings dapat digunakan.
- [ ] Local data persistence berfungsi.
- [ ] Tidak terdapat dead buttons.
- [ ] Tidak terdapat layout overflow.
- [ ] Aplikasi responsif pada berbagai ukuran layar.
- [ ] Loading, empty, dan error states tersedia.
- [ ] Animasi berjalan secara halus.
- [ ] Tidak ada kredensial asli yang disimpan.
- [ ] Struktur aplikasi siap untuk integrasi backend.

## 19. Strict Development Instructions

1. Jangan mengubah nama aplikasi STRIVO.
2. Jangan mengubah color palette yang telah ditetapkan.
3. Jangan menggunakan foto manusia dalam bentuk apa pun.
4. Jangan menghilangkan animated splash screen.
5. Jangan mengubah konsep Modern Athletic Minimalism.
6. Jangan menghilangkan fitur yang telah ditentukan tanpa persetujuan.
7. Jangan membuat backend pada tahap ini.
8. Jangan menggunakan desain template generik tanpa penyesuaian identitas STRIVO.
9. Jangan membuat seluruh halaman memiliki layout yang monoton.
10. Jangan menggunakan terlalu banyak warna, gradient, shadow, atau efek dekoratif.
11. Pastikan semua fitur frontend dapat didemonstrasikan.
12. Gunakan komponen reusable dan clean architecture.
13. Prioritaskan visual consistency, usability, accessibility, dan performance.
14. Jangan membuat fitur yang mendorong olahraga berlebihan atau ketidakpuasan terhadap tubuh.
15. Pastikan hasil akhir terlihat seperti aplikasi mobile profesional, bukan sekadar kumpulan halaman UI.

## 20. Expected Final Result

Hasil akhir pengembangan adalah frontend aplikasi STRIVO yang:

- Memiliki identitas visual yang kuat dan konsisten.
- Terlihat modern, sporty, clean, dan premium.
- Memiliki user flow yang jelas.
- Menyediakan fitur frontend yang interaktif.
- Memiliki animasi dan micro-interactions berkualitas.
- Responsif pada berbagai ukuran perangkat.
- Mudah digunakan oleh remaja.
- Dapat didemonstrasikan tanpa backend.
- Memiliki struktur kode yang modular dan maintainable.
- Siap dikembangkan menjadi aplikasi full-stack pada tahap berikutnya.

**STRIVO — Move. Grow. Thrive.**
