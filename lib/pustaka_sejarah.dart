import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:muharramapps/tentang_kami.dart';
import 'package:muharramapps/imbas_qr.dart';
import 'package:muharramapps/kalendar.dart';
import 'package:muharramapps/kompas_kiblat.dart';
import 'package:muharramapps/warna_aplikasi.dart';

// --- MODEL: Bahagian Audio (Hadis / Niat) ---
class AudioSection {
  final String label; // cth: "Hadis", "Niat Puasa Tasu'a"
  final String arabic;
  final String translation;
  final String? reference; // cth: "HR Bukhari, No. Hadis 3397"
  final String audioAsset; // cth: "audio/ms5.m4a"

  AudioSection({
    required this.label,
    required this.arabic,
    required this.translation,
    this.reference,
    required this.audioAsset,
  });
}

// --- MODEL: Artikel ---
class HistoryArticle {
  final String id;
  final String page; // muka surat ebook, cth: "ms5"
  final String title;
  final String category;
  final String excerpt;
  final String content;
  final List<AudioSection> sections;

  HistoryArticle({
    required this.id,
    required this.page,
    required this.title,
    required this.category,
    required this.excerpt,
    required this.content,
    this.sections = const [],
  });
}

// --- DATA dari Muharram E-Book (MADAD) — turutan: ms5, ms6, ms7, ms9, ms11, ms12, ms16 ---
final List<HistoryArticle> mockArticles = [
  // 1) ms5 no3
  HistoryArticle(
    id: '1',
    page: 'ms5',
    title: 'Diampunkan Dosa Setahun Yang Lalu',
    category: 'Fadhilat Asyura',
    excerpt:
        'Antara fadhilat puasa hari Asyura ialah penghapusan dosa setahun yang lalu.',
    content:
        'Rasulullah SAW tiba di Madinah dan mendapati golongan Yahudi turut berpuasa pada hari Asyura. Hari ini adalah hari mulia kerana padanya Allah SWT menyelamatkan Nabi Musa AS dan menenggelamkan Firaun bersama kaumnya. Sebagai tanda kesyukuran, Nabi Musa berpuasa, dan Rasulullah SAW bersabda bahawa Baginda lebih berhak ke atas Nabi Musa lalu turut berpuasa serta memerintahkan umatnya berpuasa pada hari tersebut.',
    sections: [
      AudioSection(
        label: 'Hadis',
        arabic:
            'أَحْتَسِبُ عَلَى اللهِ أَنْ يُكَفِّرَ السَّنَةَ الَّتِي قَبْلَهُ',
        translation:
            'Aku berharap ke atas Allah agar ia dapat mengampunkan dosa setahun yang berlalu.',
        reference: 'HR Muslim, No. Hadis 1162',
        audioAsset: 'audio/ms5.m4a',
      ),
    ],
  ),

  // 2) ms6 no4
  HistoryArticle(
    id: '2',
    page: 'ms6',
    title: 'Hari Yang Dicari Fadhilatnya',
    category: 'Fadhilat Asyura',
    excerpt:
        'Ibn Abbas r.a menceritakan keistimewaan Rasulullah SAW mengejar fadhilat hari Asyura.',
    content:
        'Kata Ibn Abbas r.a apabila ditanyakan mengenai puasa Asyura, beliau berkata bahawa Rasulullah SAW amat mengambil berat untuk berpuasa pada hari Asyura kerana padanya terdapat fadhilat yang besar berbanding hari-hari yang lain.',
    sections: [
      AudioSection(
        label: 'Hadis',
        arabic:
            'مَا رَأَيْتُ النَّبِيَّ صَلَّى اللهُ عَلَيْهِ وَسَلَّمَ يَتَحَرَّى صِيَامَ يَوْمٍ فَضَّلَهُ عَلَى غَيْرِهِ إِلاَّ هَذَا الْيَوْمَ يَوْمَ عَاشُورَاءَ',
        translation:
            'Aku tidak pernah melihat Rasulullah SAW mengejar satu hari yang fadhilatnya lebih berbanding hari-hari yang lain melainkan hari ini iaitu hari Asyura.',
        reference: 'HR Bukhari, No. Hadis 2006',
        audioAsset: 'audio/ms6.m4a',
      ),
    ],
  ),

  // 3) ms7 no5
  HistoryArticle(
    id: '3',
    page: 'ms7',
    title: 'Hari Asyura — Bahtera Nabi Nuh a.s. Berlabuh',
    category: 'Kisah Para Nabi',
    excerpt:
        'Kisah keselamatan pengikut Nabi Nuh setelah bahtera berlabuh pada hari Asyura.',
    content:
        'Diceritakan bahawa Nabi Nuh AS ketika kapalnya berlabuh setelah menghadapi badai pada hari Asyura, lalu Baginda memerintahkan kepada pengikutnya: "Himpunkanlah sesiapa di antara kalian yang memiliki lebihan makanan." Kemudian mereka datang membawanya — ada yang membawa segenggam kacang al-Baqila, ada yang membawa segenggam kacang Adas, dan beras serta biji tepung. Lalu Baginda bersabda: "Masaklah kesemuanya," sesungguhnya kalian sudah mendapat kebahagiaan dan kesejahteraan.',
    sections: [
      AudioSection(
        label: 'Kisah Hari Asyura',
        arabic:
            'وَحُكِيَ أَنَّ نُوحًا عَلَيْهِ الصَّلَاةُ وَالسَّلَامُ لَمَّا اسْتَقَرَّتْ بِهِ السَّفِينَةُ يَوْمَ عَاشُورَاءَ قَالَ لِمَنْ مَعَهُ اجْمَعُوا مَا بَقِيَ مَعَكُمْ مِنَ الزَّادِ فَقَالَ طَبِّخُوهُ فَقَدْ هَنِئْتُمْ بِالسَّلَامَةِ',
        translation:
            'Diceritakan bahawa Nabi Nuh AS ketika bahteranya berlabuh pada hari Asyura, Baginda memerintahkan pengikutnya mengumpulkan sisa makanan untuk dimasak bersama sebagai jamuan kesyukuran atas keselamatan mereka.',
        reference: 'Kisah dinukilkan oleh ulama',
        audioAsset: 'audio/ms7.m4a',
      ),
    ],
  ),

  // 4) ms9 no6
  HistoryArticle(
    id: '4',
    page: 'ms9',
    title: 'Hijrah Rasulullah Dari Mekah Ke Madinah',
    category: 'Sirah',
    excerpt:
        'Peristiwa penghijrahan Baginda yang menjadi titik tolak takwim Hijrah.',
    content:
        'Setelah tenang, mereka meneruskan perjalanan sehingga sampai ke Madinah. Penduduk Madinah menyambut Baginda dengan penuh kegembiraan. Baginda membina beberapa masjid di Madinah serta melakukan pembaharuan iaitu wujudnya kalendar hijrah, piagam Madinah, dan Islam semakin berkembang di serata dunia dan Rasulullah membentuk negara Islam Madinah yang adil.',
    sections: [
      AudioSection(
        label: 'Hadis',
        arabic:
            'بُعِثَ رَسُولُ اللهِ صَلَّى اللهُ عَلَيْهِ وَسَلَّمَ لِأَرْبَعِينَ سَنَةً فَمَكَثَ بِمَكَّةَ ثَلَاثَ عَشْرَةَ سَنَةً يُوحَى إِلَيْهِ ثُمَّ أُمِرَ بِالْهِجْرَةِ فَهَاجَرَ عَشْرَ سِنِينَ وَمَاتَ وَهُوَ ابْنُ ثَلَاثٍ وَسِتِّينَ',
        translation:
            'Nabi SAW dilantik menjadi rasul pada usia 40 tahun dan baginda tinggal di Makkah selama 13 tahun (dalam menyampaikan dakwahnya). Kemudian baginda menerima wahyu daripada Allah SWT dan diperintahkan agar berhijrah. Maka baginda SAW berhijrah dan menetap di sana selama 10 tahun lalu wafat ketika berusia 63 tahun.',
        reference: 'HR Bukhari, No. Hadis 3902',
        audioAsset: 'audio/ms9.m4a',
      ),
    ],
  ),

  // 5) ms11 no1
  HistoryArticle(
    id: '5',
    page: 'ms11',
    title: 'Puasa Sunat Asyura Diampun Dosa Setahun Yang Lalu',
    category: 'Keistimewaan Asyura',
    excerpt:
        'Keistimewaan pertama hari Asyura — penghapusan dosa setahun yang lalu.',
    content:
        'Perkataan "Asyura" berasal daripada perkataan bahasa Arab "asyara" yang bermaksud sepuluh. Hari Asyura adalah hari kesepuluh dalam bulan Muharram. Hari Asyura merupakan salah satu hari yang penuh keberkatan dan mempunyai keistimewaan yang tinggi nilai dalam Islam. Antara keistimewaannya ialah puasa sunat yang dapat menghapuskan dosa setahun yang lalu.',
    sections: [
      AudioSection(
        label: 'Hadis',
        arabic:
            'وَصِيَامُ يَوْمِ عَاشُورَاءَ أَحْتَسِبُ عَلَى اللهِ أَنْ يُكَفِّرَ السَّنَةَ الَّتِي قَبْلَهُ',
        translation:
            'Dan berpuasa pada hari Asyura sesungguhnya aku mengharapkan kepada Allah agar ia dapat menghapuskan dosa-dosa setahun yang sebelumnya.',
        reference: 'HR Muslim, No. Hadis 1162',
        audioAsset: 'audio/ms11.m4a',
      ),
    ],
  ),

  // 6) ms12
  HistoryArticle(
    id: '6',
    page: 'ms12',
    title: 'Mengapa Disunatkan Puasa Hari Asyura',
    category: 'Amalan & Fadhilat',
    excerpt:
        'Puasa Asyura ialah amalan sunat yang digalakkan dan mempunyai kelebihan yang cukup besar.',
    content:
        'Antara sebab disunatkan berpuasa pada hari Asyura ialah kerana berlakunya banyak peristiwa besar dalam sejarah Islam pada hari tersebut, antaranya: Allah menerima taubat Nabi Adam AS, Nabi Musa diselamatkan daripada kezaliman Firaun, bahtera Nabi Nuh berlabuh di bukit Juudiy, dan peristiwa Karbala. Puasa Asyura dilaksanakan pada 10 Muharram dan tergolong dalam amalan puasa sunat yang sangat digalakkan dalam Islam.',
    sections: [
      AudioSection(
        label: 'Hadis',
        arabic:
            'مَا عَلِمْتُ أَنَّ رَسُولَ اللهِ صَلَّى اللهُ عَلَيْهِ وَسَلَّمَ صَامَ يَوْمًا يَطْلُبُ فَضْلَهُ عَلَى الْأَيَّامِ إِلَّا هَذَا الْيَوْمَ وَلَا شَهْرًا إِلَّا هَذَا الشَّهْرَ',
        translation:
            'Aku tidak ketahui bahawa Rasulullah SAW berpuasa pada satu hari dan mencari-cari kelebihan yang ada padanya daripada hari-hari yang lain melainkan hari ini (hari Asyura) dan tidak juga pada satu bulan melainkan bulan ini (Ramadan).',
        reference: 'HR Muslim, No. Hadis 1132',
        audioAsset: 'audio/ms12.m4a',
      ),
    ],
  ),

  // 7) ms16 — dua niat
  HistoryArticle(
    id: '7',
    page: 'ms16',
    title: 'Niat Puasa Muharram (Tasu\'a & Asyura)',
    category: 'Niat & Amalan',
    excerpt:
        'Lafaz niat puasa sunat Tasu\'a (9 Muharram) dan Asyura (10 Muharram).',
    content:
        'Umat Islam digalakkan berpuasa pada hari Tasu\'a (9 Muharram) dan Asyura (10 Muharram). Berikut adalah lafaz niat bagi kedua-dua puasa sunat tersebut. Dengarkan audio bacaan bagi memudahkan sebutan yang betul.',
    sections: [
      AudioSection(
        label: 'Niat Puasa Hari Tasu\'a (9 Muharram)',
        arabic: 'نَوَيْتُ صَوْمَ تَاسُعَاء سُنَّةَ اللهِ تَعَالَى',
        translation: 'Sahaja aku puasa sunat Tasu\'a kerana Allah Taala.',
        audioAsset: 'audio/ms16_tasua.m4a',
      ),
      AudioSection(
        label: 'Niat Puasa Hari Asyura (10 Muharram)',
        arabic: 'نَوَيْتُ صَوْمَ عَاشُورَاء سُنَّةَ اللهِ تَعَالَى',
        translation:
            'Sahaja aku puasa sunat hari Asyura esok hari kerana Allah Taala.',
        audioAsset: 'audio/ms16_asyura.m4a',
      ),
    ],
  ),
];

// --- HALAMAN SENARAI (LIBRARY HOME) ---
class HistoryLibraryPage extends StatefulWidget {
  const HistoryLibraryPage({super.key});

  @override
  State<HistoryLibraryPage> createState() => _HistoryLibraryPageState();
}

class _HistoryLibraryPageState extends State<HistoryLibraryPage> {
  String searchQuery = '';
  List<HistoryArticle> filteredArticles = mockArticles;

  void _filterArticles(String query) {
    setState(() {
      searchQuery = query;
      filteredArticles = mockArticles
          .where((article) =>
              article.title.toLowerCase().contains(query.toLowerCase()) ||
              article.category.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Pustaka Sejarah'),
        backgroundColor: AppColors.primaryDark,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      bottomNavigationBar: _buildBottomNavigationBar(context),
      body: Column(
        children: [
          Container(
            color: AppColors.primaryDark,
            padding:
                const EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 8),
            child: TextField(
              onChanged: _filterArticles,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Cari tajuk atau kategori...',
                hintStyle: const TextStyle(color: Colors.white70),
                prefixIcon:
                    const Icon(Icons.search_rounded, color: Colors.white70),
                filled: true,
                fillColor: Colors.white.withOpacity(0.15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: filteredArticles.length,
              itemBuilder: (context, index) {
                final article = filteredArticles[index];
                return _buildArticleCard(context, article);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArticleCard(BuildContext context, HistoryArticle article) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Colors.white, AppColors.surfaceSoft],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ReaderViewPage(article: article),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        article.category,
                        style: const TextStyle(
                          color: AppColors.primaryDark,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Spacer(),
                    // Penanda ada audio bacaan
                    const Icon(Icons.headphones_rounded,
                        color: AppColors.primary, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      article.page,
                      style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Hero(
                  tag: 'title_${article.id}',
                  child: Material(
                    color: Colors.transparent,
                    child: Text(
                      article.title,
                      style: const TextStyle(
                        color: AppColors.primaryDark,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  article.excerpt,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return BottomAppBar(
      color: Colors.white,
      elevation: 10,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: const Icon(Icons.home_outlined),
            color: Colors.grey.shade400,
            onPressed: () {
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
          ),
          IconButton(
            icon: const Icon(Icons.calendar_month_rounded),
            color: Colors.grey.shade400,
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CalendarPage()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.explore_rounded),
            color: Colors.grey.shade400,
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const QiblaCompassPage()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.person_rounded),
            color: Colors.grey.shade400,
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const AboutUsPage()));
            },
          ),
        ],
      ),
    );
  }
}

// --- HALAMAN PEMBACA (READER VIEW) ---
class ReaderViewPage extends StatelessWidget {
  final HistoryArticle article;

  const ReaderViewPage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.primaryDark,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${article.category.toUpperCase()}  •  ${article.page}',
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            Hero(
              tag: 'title_${article.id}',
              child: Material(
                color: Colors.transparent,
                child: Text(
                  article.title,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryDark,
                    height: 1.3,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(height: 1, width: 60, color: AppColors.accent),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Icon(Icons.star_border_purple500_rounded,
                      color: AppColors.accent, size: 24),
                ),
                Container(height: 1, width: 60, color: AppColors.accent),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              article.content,
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
                height: 1.8,
              ),
            ),
            const SizedBox(height: 32),

            // Bahagian Audio (Hadis / Niat) dengan butang main
            ...article.sections.map((s) => Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: AudioSectionCard(section: s),
                )),

            const SizedBox(height: 16),
            const Center(
              child: Icon(Icons.spa_rounded, color: AppColors.primary, size: 32),
            ),
            const SizedBox(height: 32),
            _buildInteractiveButtons(context),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildInteractiveButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  // Ikat pengimbas dengan muka surat artikel ini —
                  // hanya QR muka surat ini (cth ms5) diterima.
                  builder: (context) =>
                      ScannerScreen(expectedPage: article.page),
                ),
              );
            },
            icon: const Icon(Icons.qr_code_scanner_rounded),
            label: Text('Imbas QR Video (${article.page})'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: AppColors.primaryDark,
              padding: const EdgeInsets.symmetric(vertical: 16),
              textStyle:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_rounded),
                label: const Text('Pustaka'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primaryDark,
                  side: const BorderSide(color: AppColors.primaryDark),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// --- WIDGET: Kad Audio dengan butang main/jeda ---
class AudioSectionCard extends StatefulWidget {
  final AudioSection section;
  const AudioSectionCard({super.key, required this.section});

  @override
  State<AudioSectionCard> createState() => _AudioSectionCardState();
}

class _AudioSectionCardState extends State<AudioSectionCard> {
  final AudioPlayer _player = AudioPlayer();
  PlayerState _state = PlayerState.stopped;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  @override
  void initState() {
    super.initState();
    _player.onPlayerStateChanged.listen((s) {
      if (mounted) setState(() => _state = s);
    });
    _player.onDurationChanged.listen((d) {
      if (mounted) setState(() => _duration = d);
    });
    _player.onPositionChanged.listen((p) {
      if (mounted) setState(() => _position = p);
    });
    _player.onPlayerComplete.listen((_) {
      if (mounted) {
        setState(() {
          _state = PlayerState.stopped;
          _position = Duration.zero;
        });
      }
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _toggle() async {
    if (_state == PlayerState.playing) {
      await _player.pause();
    } else {
      await _player.play(AssetSource(widget.section.audioAsset));
    }
  }

  String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.section;
    final isPlaying = _state == PlayerState.playing;
    final total = _duration.inMilliseconds == 0 ? 1 : _duration.inMilliseconds;
    final progress =
        (_position.inMilliseconds / total).clamp(0.0, 1.0).toDouble();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryDark, AppColors.primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  s.label,
                  style: const TextStyle(
                      color: AppColors.accent,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
              ),
              const Spacer(),
              if (s.reference != null)
                Flexible(
                  child: Text(
                    s.reference!,
                    textAlign: TextAlign.right,
                    style: const TextStyle(color: Colors.white54, fontSize: 11),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            s.arabic,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w600,
              height: 1.9,
              fontFamily: 'serif',
            ),
          ),
          const SizedBox(height: 12),
          const Divider(color: Colors.white24),
          const SizedBox(height: 8),
          Text(
            s.translation,
            textAlign: TextAlign.right,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontStyle: FontStyle.italic,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 16),
          // Pemain audio
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: _toggle,
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      color: AppColors.primaryDark,
                      size: 28,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Dengar Bacaan',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 4,
                          backgroundColor: Colors.white24,
                          valueColor: const AlwaysStoppedAnimation(
                              AppColors.accent),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  _duration == Duration.zero
                      ? '00:00'
                      : '${_fmt(_position)} / ${_fmt(_duration)}',
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
