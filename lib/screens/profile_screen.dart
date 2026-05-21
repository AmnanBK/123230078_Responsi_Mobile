import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.deepPurple,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 16),

            // Username dari controller
            Obx(
              () => Text(
                authController.username.value,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Mobile Development Enthusiast',
                style: TextStyle(fontSize: 12),
              ),
            ),
            const SizedBox(height: 32),

            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildInfoRow(
                      Icons.person_outline,
                      'Username',
                      authController.username.value,
                    ),
                    const Divider(),
                    _buildInfoRow(
                      Icons.email_outlined,
                      'Email',
                      'mahasiswa@upnyk.ac.id',
                    ),
                    const Divider(),
                    _buildInfoRow(
                      Icons.school_outlined,
                      'Jurusan',
                      'Informatika',
                    ),
                    const Divider(),
                    _buildInfoRow(
                      Icons.code_outlined,
                      'Mata Kuliah',
                      'Praktikum Mobile',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              color: Colors.deepPurple.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.message_outlined, color: Colors.deepPurple),
                        SizedBox(width: 8),
                        Text(
                          'Kesan & Pesan',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '✨ Kesan:',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const Text(
                      'Praktikum mobile sangat seru dan menantang! Flutter ternyata powerful untuk membuat aplikasi cross-platform dengan satu kode saja. Belajar GetX membuat kode lebih terstruktur dan mudah dikelola.',
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '📝 Pesan:',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const Text(
                      'Terima kasih untuk bimbingannya selama praktikum. Materi yang diberikan sangat bermanfaat, terutama tentang state management dengan GetX. Semoga ilmu ini bisa saya aplikasikan di proyek nyata nanti! 🙏',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () => authController.logout(),
                icon: const Icon(Icons.logout),
                label: const Text('Logout', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.deepPurple),
          const SizedBox(width: 12),
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
