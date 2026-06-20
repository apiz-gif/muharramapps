import 'package:flutter/material.dart';
import 'package:muharramapps/warna_aplikasi.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Tentang Kami'),
        backgroundColor: AppColors.primaryDark,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderCard(),
            const SizedBox(height: 24),
            _buildSection(
              context,
              title: 'Tujuan Kami',
              icon: Icons.rocket_launch_rounded,
              content:
                  'Mentransformasikan pembelajaran sejarah Muharram daripada teks tradisional kepada pengalaman interaktif.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context,
              title: 'Misi Kami',
              icon: Icons.track_changes_rounded,
              content:
                  'Menyampaikan ilmu sejarah Islam melalui teknologi AR dalam persekitaran yang bersih dan bebas iklan.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context,
              title: 'Harapan Kami',
              icon: Icons.volunteer_activism_rounded,
              content:
                  'Menginspirasikan pengguna untuk menghayati semangat hijrah dan memperkasakan nilai ketakwaan dalam diri.',
            ),
            const SizedBox(height: 16),
            _buildSection(
              context,
              title: 'Matlamat Kami',
              icon: Icons.emoji_events_rounded,
              content:
                  'Menjadi aplikasi AR sejarah Islam terunggul yang menggabungkan kesahihan fakta dengan inovasi teknologi.',
            ),
            const SizedBox(height: 32),
            // Bahagian Footer
            Center(
              child: Text(
                'Muharram AR Experience © ${DateTime.now().year}',
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  // Kad untuk Rujukan (Reference) dengan warna tema berbeza
  Widget _buildHeaderCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryDark, AppColors.primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Logo MADAD (gantian kepada ikon buku).
          // Jika fail logo belum ada, paparkan ikon buku sebagai sandaran.
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Image.asset(
              'assets/images/madad_logo.png',
              width: 80,
              height: 80,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.menu_book_rounded,
                color: AppColors.accent,
                size: 52,
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Rujukan Utama Kami',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '"Kandungan yang diadaptasi daripada Ebook Muharram oleh MADAD (Murtadha Dakwah Centre)"',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14,
              height: 1.5,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  // Kad untuk Tujuan, Misi, Harapan dan Matlamat
  Widget _buildSection(BuildContext context, {required String title, required IconData icon, required String content}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppColors.primaryDark, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.primaryDark,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            content,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 15,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}