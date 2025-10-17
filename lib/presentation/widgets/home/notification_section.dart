import 'package:flutter/material.dart';
import 'package:testing_project/presentation/widgets/home/notification_card.dart';

class NotificationSection extends StatelessWidget {
  const NotificationSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = MediaQuery.of(context).size.width < 380;
        final titleFontSize = isMobile ? 16.0 : 18.0;
        final horizontalPadding = isMobile ? 16.0 : 24.0;
        final cardPadding = isMobile ? 12.0 : 20.0;
        final cardSpacing = isMobile ? 12.0 : 18.0;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Text(
                'Notifikasi',
                style: TextStyle(
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            SizedBox(height: isMobile ? 8 : 12),
            Stack(
              children: [
                Positioned.fill(
                  child: Opacity(
                    opacity: 1.00,
                    child: Image.asset(
                      'assets/images/artboard.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: cardPadding),
                  child: Column(
                    children: [
                      const NotificationCard(
                        date: 'Senin, 29 September 2025',
                        headline: '2 hari lagi menuju pengisian EKB Februari',
                        description:
                        'Pengisian EKB periode Februari akan berakhir dalam 2 hari. Mohon segera melakukan pengisian untuk memastikan kelengkapan dan ketepatan data.',
                        imageUrl: 'https://manajemen.uma.ac.id/wp-content/uploads/2021/02/BI_UMA-578x385.jpg',
                      ),
                      SizedBox(height: cardSpacing),
                      const NotificationCard(
                        date: 'Senin, 29 September 2025',
                        headline: '2 hari lagi menuju pengisian EKB Februari',
                        description:
                        'Pengisian EKB periode Februari akan berakhir dalam 2 hari. Mohon segera melakukan pengisian untuk memastikan kelengkapan dan ketepatan data.',
                        imageUrl: 'https://manajemen.uma.ac.id/wp-content/uploads/2021/02/BI_UMA-578x385.jpg',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}