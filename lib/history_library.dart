import 'package:flutter/material.dart';
import 'package:muharramapps/about_us.dart';
import 'package:muharramapps/qrscanner.dart';
import 'package:muharramapps/calendar_page.dart';

// --- DATA MODEL ---
class HistoryArticle {
  final String id;
  final String title;
  final String category;
  final String excerpt;
  final String content;

  HistoryArticle({
    required this.id,
    required this.title,
    required this.category,
    required this.excerpt,
    required this.content,
  });
}

// Data mock dari MADAD E-Book (Sebagai rujukan adaptasi)
final List<HistoryArticle> mockArticles = [
  HistoryArticle(
    id: '1',
    title: 'Permulaan Hijrah Rasulullah',
    category: 'Sejarah Islam',
    excerpt: 'Perpindahan Rasulullah SAW dari Makkah ke Madinah yang menjadi titik awal takwim Hijrah.',
    content: 'Rasulullah SAW berhijrah setelah 13 tahun berdakwah di Makkah akibat penindasan Quraisy. Allah memberikan wahyu untuk berhijrah, dan Baginda ditemani Abu Bakar bersembunyi di Gua Thur sebelum sampai ke Madinah.',
  ),
  HistoryArticle(
    id: '2',
    title: 'Kemenangan Nabi Musa a.s.',
    category: 'Kisah Para Nabi',
    excerpt: 'Allah menyelamatkan Nabi Musa dan menenggelamkan Firaun pada 10 Muharram.',
    content: 'Hari Asyura adalah hari agung di mana Nabi Musa dan Bani Israel diselamatkan daripada kezaliman Firaun. Sebagai tanda syukur, Nabi Musa berpuasa, dan amalan ini diteruskan oleh Rasulullah SAW.',
  ),
  HistoryArticle(
    id: '3',
    title: 'Bahtera Nabi Nuh a.s. Berlabuh',
    category: 'Kisah Para Nabi',
    excerpt: 'Kisah keselamatan pengikut Nabi Nuh setelah badai besar berakhir di Bukit Juudiy.',
    content: 'Setelah kapal berlabuh pada hari Asyura, Nabi Nuh memerintahkan pengikutnya mengumpulkan sisa makanan yang ada untuk dimasak bersama sebagai jamuan kesyukuran atas keselamatan mereka.',
  ),
  HistoryArticle(
    id: '4',
    title: 'Kepentingan Hari Asyura',
    category: 'Amalan & Fadhilat',
    excerpt: 'Hari ke-10 Muharram yang penuh keberkatan dan pengampunan dosa.',
    content: 'Perkataan \'Asyura\' bermaksud sepuluh. Antara kelebihannya adalah puasa sunat Asyura yang dapat menghapuskan dosa setahun yang lalu.',
  ),
  HistoryArticle(
    id: '5',
    title: 'Peristiwa Hijrah Nabi Muhammad SAW',
    category: 'Sirah',
    excerpt: 'Kisah penghijrahan baginda dari Makkah ke Madinah yang menjadi titik tolak kalendar Hijrah.',
    content:
        'Penghijrahan Nabi Muhammad SAW dari Makkah ke Madinah merupakan salah satu peristiwa paling penting dalam sejarah Islam. Ia bukan sahaja menyelamatkan umat Islam daripada penindasan, tetapi juga membawa kepada pembentukan negara Islam pertama di Madinah.\n\nPeristiwa ini melambangkan pengorbanan, strategi, dan ketaatan yang mutlak kepada perintah Allah SWT. Semangat hijrah ini perlu dihayati oleh setiap umat Islam untuk berhijrah dari keburukan kepada kebaikan dalam kehidupan seharian.',
  ),
  HistoryArticle(
    id: '6',
    title: 'Kelebihan & Fadhilat Bulan Muharram',
    category: 'Fadhilat',
    excerpt: 'Memahami keistimewaan dan amalan sunnah yang dianjurkan dalam bulan Muharram.',
    content:
        'Muharram adalah salah satu daripada empat bulan haram yang mulia dalam Islam. Pada bulan ini, umat Islam digalakkan untuk memperbanyakkan amalan soleh, termasuk berpuasa pada hari Asyura (10 Muharram).\n\nPuasa pada hari ini dikatakan dapat menghapuskan dosa setahun yang lalu. Selain itu, bulan ini juga mengajar kita tentang erti kesabaran dan perjuangan umat terdahulu.',
  ),
  HistoryArticle(
    id: '7',
    title: 'Puasa Hari Asyura',
    category: 'Amalan',
    excerpt: 'Sejarah dan hikmah di sebalik syariat puasa pada 10 Muharram.',
    content:
        'Hari Asyura yang jatuh pada 10 Muharram mempunyai nilai sejarah yang besar. Pada hari inilah Allah SWT menyelamatkan Nabi Musa AS dan Bani Israel daripada kekejaman Firaun. Sebagai tanda kesyukuran, Nabi Musa AS berpuasa pada hari tersebut.\n\nApabila Nabi Muhammad SAW berhijrah ke Madinah dan melihat orang Yahudi berpuasa pada hari Asyura, baginda bersabda bahawa umat Islam lebih berhak ke atas Nabi Musa AS, lalu baginda turut berpuasa dan menyuruh umatnya berpuasa pada hari tersebut berserta hari sebelumnya (Tasu\'a) untuk membezakan amalan dengan orang Yahudi.',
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
      backgroundColor: const Color(0xFFF7F4ED),
      appBar: AppBar(
        title: const Text('Pustaka Sejarah'),
        backgroundColor: const Color(0xFF12372A),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Tambah fungsi AR anda di sini
        },
        backgroundColor: const Color(0xFFF4B942), // Emas
        foregroundColor: const Color(0xFF12372A), // Emerald Green
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(Icons.view_in_ar_rounded, size: 32),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNavigationBar(context),
      
      body: Column(
        children: [
          // 1. Search Bar dengan Tema Emerald Gelap
          Container(
            color: const Color(0xFF12372A),
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 8),
            child: TextField(
              onChanged: _filterArticles,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Cari tajuk atau kategori...',
                hintStyle: const TextStyle(color: Colors.white70),
                prefixIcon: const Icon(Icons.search_rounded, color: Colors.white70),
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
          // 2. Senarai Artikel dengan Kad Gradient Putih -> Emerald Lembut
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
          colors: [Colors.white, Color(0xFFE6F4F1)], // Putih ke Emerald lembut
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
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4B942).withOpacity(0.2), // Emas cair
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    article.category,
                    style: const TextStyle(
                      color: Color(0xFF12372A),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // Hero Animation untuk transisi licin ke Reader View
                Hero(
                  tag: 'title_${article.id}',
                  child: Material(
                    color: Colors.transparent,
                    child: Text(
                      article.title,
                      style: const TextStyle(
                        color: Color(0xFF12372A),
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
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      color: Colors.white,
      elevation: 10,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: const Icon(Icons.home_rounded),
            color: Colors.grey.shade400,
            onPressed: () {
              Navigator.pop(context); // Kembali ke HomePage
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
          const SizedBox(width: 48), // Ruang untuk FloatingActionButton
          IconButton(
            icon: const Icon(Icons.menu_book_rounded),
            color: const Color(0xFF12372A), // Warna Aktif
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.format_list_bulleted),
            color: Colors.grey.shade400,
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const AboutUsPage()));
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
      backgroundColor: const Color(0xFFF7F4ED), // Latar mesra e-book
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: const Color(0xFF12372A),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              article.category.toUpperCase(),
              style: const TextStyle(
                color: Color(0xFF0F766E),
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            // Hero Animation Tag
            Hero(
              tag: 'title_${article.id}',
              child: Material(
                color: Colors.transparent,
                child: Text(
                  article.title,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF12372A),
                    height: 1.3,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Decorative Divider Islamik (Fallback jika tiada gambar disediakan)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(height: 1, width: 60, color: const Color(0xFFF4B942)),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Icon(Icons.star_border_purple500_rounded, color: Color(0xFFF4B942), size: 24),
                ),
                Container(height: 1, width: 60, color: const Color(0xFFF4B942)),
              ],
            ),
            const SizedBox(height: 24),
            // Tipografi Selesa Dibaca (line-height besar & Justify)
            Text(
              article.content,
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
                height: 1.8, 
              ),
            ),
            const SizedBox(height: 48),
            // Corak / Elemen Visual di Akhir Teks
            const Center(
              child: Icon(Icons.spa_rounded, color: Color(0xFF0F766E), size: 32),
            ),
            const SizedBox(height: 40),
            
            // 4. Bahagian Butang Interaktif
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
        // Placeholder Butang AR NPC
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              // TODO: Panggil AR NPC untuk menceritakan topik
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Memuatkan AR Pencerita (NPC)...')),
              );
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ScannerScreen(),
                ),
              );
            },
            icon: const Icon(Icons.view_in_ar_rounded),
            label: const Text('Buka AR NPC (Pencerita)'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF4B942), // Emas
              foregroundColor: const Color(0xFF12372A), // Emerald
              padding: const EdgeInsets.symmetric(vertical: 16),
              textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Butang Kembali dan Seterusnya
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pop(context), // Back to Library
                icon: const Icon(Icons.arrow_back_rounded),
                label: const Text('Pustaka'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF12372A),
                  side: const BorderSide(color: Color(0xFF12372A)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Navigasi ke artikel saranan seterusnya ("Continue Reading")
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF12372A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Seterusnya'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
