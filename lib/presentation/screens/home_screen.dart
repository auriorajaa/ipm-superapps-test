import 'package:flutter/material.dart';
import 'package:testing_project/core/local_storage/shared_prefs_helper.dart';
import 'package:testing_project/data/models/user_model.dart';
import 'package:testing_project/presentation/widgets/home/home_header.dart';
import 'package:testing_project/presentation/widgets/home/profile_card.dart';
import 'package:testing_project/presentation/widgets/home/menu_item.dart';
import 'package:testing_project/presentation/widgets/home/notification_section.dart';

class HomeScreen extends StatelessWidget {
  final UserModel user;

  const HomeScreen({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 380;
    final headerHeight = screenHeight * 0.25;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
      child: Stack(
        children: [
          const Positioned(top: 0, left: 0, right: 0, child: HomeHeader()),
          Positioned(
            top: headerHeight - 20,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(isMobile ? 12 : 20, isMobile ? 16 : 24, isMobile ? 12 : 20, 0),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/images/ipm_logo.png',
                          width: isMobile ? 44 : 54,
                          height: isMobile ? 44 : 54,
                        ),
                        SizedBox(width: isMobile ? 6 : 8),
                        Text(
                          'IPM SuperApps',
                          style: TextStyle(
                            fontSize: isMobile ? 14 : 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: IconButton(
                            icon: Icon(
                              Icons.notifications_outlined,
                              color: Colors.white,
                              size: isMobile ? 20 : 24,
                            ),
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: headerHeight * 0.10),
                  ProfileCard(
                    userName: user.email.split('@')[0],
                    division: 'Grup Pengembangan Inovasi & Digitalisasi Data, Departemen Inovasi & Digitalisasi Data',
                  ),
                  SizedBox(height: isMobile ? 26 : 30),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: isMobile ? 5 : 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: MenuItem(
                            iconWidget: Image.asset(
                              'assets/images/profile_ps_pt.png',
                              fit: BoxFit.cover,
                            ),
                            label: 'Profil PS & PT',
                            onTap: () {},
                          ),
                        ),
                        SizedBox(width: isMobile ? 6 : 12),
                        Expanded(
                          child: MenuItem(
                            iconWidget: Image.asset(
                              'assets/images/daftar_pm_n_ico.png',
                            ),
                            label: 'Daftar PM & ICO',
                            onTap: () {},
                          ),
                        ),
                        SizedBox(width: isMobile ? 6 : 12),
                        Expanded(
                          child: MenuItem(
                            iconWidget: Image.asset(
                              'assets/images/chatbot.png',
                            ),
                            label: 'Chatbot',
                            onTap: () {},
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: isMobile ? 22 : 28),
                  Column(
                    children: [
                      const NotificationSection(),
                      SizedBox(height: isMobile ? 12 : 20),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 20),
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            await SharedPrefsHelper.removeToken();
                            if (context.mounted) {
                              Navigator.of(context).pushReplacementNamed('/login');
                            }
                          },
                          icon: const Icon(Icons.logout),
                          label: const Text('Logout'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF036067),
                            side: const BorderSide(color: Color(0xFF036067)),
                            padding: EdgeInsets.symmetric(
                              horizontal: isMobile ? 24 : 32,
                              vertical: isMobile ? 10 : 12,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: isMobile ? 12 : 20),
                    ],
                  ),
                ],
              ),

          ),
        ],
      ),
      ),
    );
  }
}
