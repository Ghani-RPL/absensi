import 'package:flutter/material.dart';
import 'package:mysample/services/session_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // =========================
  // WARNA
  // =========================
  static const Color primaryColor = Color(0xFF1455B8);
  static const Color backgroundColor = Color(0xFF19181D);
  static const Color cardColor = Color(0xFF26252B);
  static const Color textPrimary = Color(0xFFF5F5F5);
  static const Color textSecondary = Color(0xFF9B98A3);

  String _username = '';

  // =========================
  // LOAD USER
  // =========================
  Future<void> loadUser() async {
    final user = await SessionService.getUsername();

    if (!mounted) return;

    setState(() {
      _username = user ?? 'User';
    });
  }

  // =========================
  // LOGOUT
  // =========================
  Future<void> logout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: cardColor,

          title: const Text(
            'Keluar dari akun?',
            style: TextStyle(
              color: textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),

          content: const Text(
            'Kamu harus login kembali untuk masuk ke akun ini.',
            style: TextStyle(
              color: textSecondary,
              fontSize: 13,
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Batal'),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                elevation: 0,
              ),

              child: const Text('Logout'),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    await SessionService.logout();

    if (!mounted) return;

    Navigator.pushReplacementNamed(
      context,
      '/login',
    );
  }

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      // =========================
      // APP BAR
      // =========================
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,

        title: const Text(
          'Profile',
          style: TextStyle(
            color: textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            onPressed: logout,
            icon: const Icon(
              Icons.logout,
              color: textPrimary,
            ),
          ),

          const SizedBox(width: 6),
        ],
      ),

      // =========================
      // BODY
      // =========================
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          16,
          8,
          16,
          24,
        ),

        child: Column(
          children: [
            // =========================
            // PROFILE HEADER
            // =========================
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(22),

                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.05),
                ),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),

              child: Column(
                children: [
                  // Avatar
                  Container(
                    width: 88,
                    height: 88,

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,

                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF2468D5),
                          Color(0xFF0D3880),
                        ],
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: primaryColor.withValues(alpha: 0.3),
                          blurRadius: 15,
                        ),
                      ],
                    ),

                    child: const Icon(
                      Icons.person_rounded,
                      color: Colors.white,
                      size: 45,
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Username
                  Text(
                    _username.isEmpty ? 'Memuat...' : _username,
                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      color: textPrimary,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    'Member',
                    style: TextStyle(
                      color: textSecondary,
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Edit profile
                  SizedBox(
                    width: 150,
                    height: 40,

                    child: OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Fitur edit profile belum tersedia',
                            ),
                          ),
                        );
                      },

                      icon: const Icon(
                        Icons.edit_outlined,
                        size: 17,
                      ),

                      label: const Text(
                        'Edit Profile',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF72A7FF),

                        side: const BorderSide(
                          color: primaryColor,
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(11),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // =========================
            // MENU AKUN
            // =========================
            _sectionTitle('Akun'),

            const SizedBox(height: 10),

            _menuItem(
              icon: Icons.person_outline,
              title: 'Informasi Akun',
              subtitle: 'Kelola informasi akun kamu',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Halaman informasi akun belum tersedia',
                    ),
                  ),
                );
              },
            ),

            _menuItem(
              icon: Icons.location_on_outlined,
              title: 'Alamat',
              subtitle: 'Atur alamat pengiriman',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Halaman alamat belum tersedia',
                    ),
                  ),
                );
              },
            ),

            _menuItem(
              icon: Icons.lock_outline,
              title: 'Keamanan',
              subtitle: 'Password dan keamanan akun',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Halaman keamanan belum tersedia',
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 18),

            // =========================
            // MENU LAINNYA
            // =========================
            _sectionTitle('Lainnya'),

            const SizedBox(height: 10),

            _menuItem(
              icon: Icons.notifications_none_outlined,
              title: 'Notifikasi',
              subtitle: 'Atur pemberitahuan aplikasi',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Pengaturan notifikasi belum tersedia',
                    ),
                  ),
                );
              },
            ),

            _menuItem(
              icon: Icons.help_outline,
              title: 'Bantuan',
              subtitle: 'Pusat bantuan dan pertanyaan',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Halaman bantuan belum tersedia',
                    ),
                  ),
                );
              },
            ),

            _menuItem(
              icon: Icons.info_outline,
              title: 'Tentang Aplikasi',
              subtitle: 'Informasi aplikasi',
              onTap: () {
                showAboutDialog(
                  context: context,

                  applicationName: 'MySample',
                  applicationVersion: '1.0.0',

                  applicationIcon: const Icon(
                    Icons.shopping_bag_rounded,
                    color: primaryColor,
                    size: 35,
                  ),

                  applicationLegalese: 'Marketplace App',
                );
              },
            ),

            const SizedBox(height: 18),

            // =========================
            // LOGOUT BUTTON
            // =========================
            SizedBox(
              width: double.infinity,
              height: 48,

              child: OutlinedButton.icon(
                onPressed: logout,

                icon: const Icon(
                  Icons.logout,
                  size: 19,
                ),

                label: const Text(
                  'Logout',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.redAccent,

                  side: BorderSide(
                    color: Colors.redAccent.withValues(alpha: 0.5),
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================
  // SECTION TITLE
  // =========================
  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
          color: textPrimary,
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // =========================
  // MENU ITEM
  // =========================
  Widget _menuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),

      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),

        border: Border.all(
          color: Colors.white.withValues(alpha: 0.04),
        ),
      ),

      child: Material(
        color: Colors.transparent,

        child: InkWell(
          onTap: onTap,

          borderRadius: BorderRadius.circular(16),

          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 13,
            ),

            child: Row(
              children: [
                // Icon
                Container(
                  width: 42,
                  height: 42,

                  decoration: BoxDecoration(
                    color: primaryColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: Icon(
                    icon,
                    color: const Color(0xFF72A7FF),
                    size: 21,
                  ),
                ),

                const SizedBox(width: 12),

                // Text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,

                        style: const TextStyle(
                          color: textPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        subtitle,

                        style: const TextStyle(
                          color: textSecondary,
                          fontSize: 10.5,
                        ),
                      ),
                    ],
                  ),
                ),

                const Icon(
                  Icons.chevron_right_rounded,
                  color: textSecondary,
                  size: 21,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}