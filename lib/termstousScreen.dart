import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:tajpuriya_samaj/device/Computer/computerEventScreen.dart';
import 'package:tajpuriya_samaj/device/Computer/computerMemberShipScreen.dart';
import 'package:tajpuriya_samaj/device/Computer/computerPostScren.dart';
import 'package:tajpuriya_samaj/device/Computer/home_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class TermsOfUseScreen extends StatelessWidget {
  const TermsOfUseScreen({super.key});

  // final List<String> menuTitles = const [
  //   'Home',
  //   'Folktales',
  //   'Blogs',
  //   'Be a Member'
  // ];

  final List<IconData> menuIcons = const [
    FontAwesomeIcons.home,
    FontAwesomeIcons.fileAlt,
    FontAwesomeIcons.calendar,
    FontAwesomeIcons.users,
  ];

  final List<Widget> screens = const [
    ComputerHomeScreen(),
    PostScreen(),
    ComputerEventScreen(),
    MemberShipScreen(),
  ];

  // void _navigateToScreen(BuildContext context, int index) {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(builder: (context) => screens[index]),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth < 900;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: isTablet ? kToolbarHeight : 110,
        backgroundColor: Colors.purple[50],
        leadingWidth: 200,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(
            'lib/assets/images/tajpuriyasamajlogo.png',
            fit: BoxFit.contain,
            
          ),
          
        ),
        
      ),
      body: ListView(
        padding: EdgeInsets.all(MediaQuery.of(context).size.width * 0.04),
        children: [
          Text(
            'Terms of Use – Tajpuriya Samaj',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
          ),
          const SizedBox(height: 8),
          // Text(
          //   'Effective Date: 7/29/2025',
          //   style: Theme.of(context).textTheme.bodySmall?.copyWith(
          //         fontStyle: FontStyle.italic,
          //         color: Theme.of(context).colorScheme.onSurfaceVariant,
          //       ),
          // ),
          const SizedBox(height: 16),
          const SectionTitle(title: '1. About Us'),
          const SectionBody(
            content: 'Tajpuriya Samaj is a cultural platform dedicated to:\n'
                '- Sharing blogs, stories, and folktales related to the Tajpuriya community.\n'
                '- Preserving and promoting Tajpuriya heritage.\n'
                '- Allowing users to become members to participate in community activities.',
          ),
          const SectionTitle(title: '2. User Responsibilities'),
          const SectionBody(
            content: 'By using our site, you agree to:\n'
                '- Provide accurate information when registering or becoming a member.\n'
                '- Use respectful language when commenting or submitting content.\n'
                '- Not copy, distribute, or republish our content without permission.\n'
                '- Refrain from engaging in harmful behavior, including harassment, spam, or posting illegal content.',
          ),
          const SectionTitle(title: '3. Content Ownership'),
          const SectionBody(
            content: 'All blog posts, folktales, and community content are either original or submitted by contributors with credit.\n'
                'You may share content with proper attribution (e.g., citing the author and linking to the original source), but you may not sell or reuse it for commercial purposes without our written consent.',
          ),
          const SectionTitle(title: '4. Membership Terms'),
          const SectionBody(
            content: 'Membership is free and open to individuals who respect our community values as outlined in our Community Guidelines.\n'
                'We may suspend or revoke membership if a user violates these guidelines or engages in harmful behavior.\n'
                'You may terminate your membership by contacting us at tajpuriyasamaj@gmail.com. Upon termination, your personal data will be handled per our Privacy Policy.',
          ),
          const SectionTitle(title: '5. User Submissions'),
          const SectionBody(
            content: 'Users may submit stories or blog posts for publication.\n'
                'We reserve the right to edit, reject, or remove any content that violates our guidelines or is not aligned with the platform’s purpose.\n'
                'Tajpuriya Samaj is not responsible for the accuracy, legality, or appropriateness of user-submitted content.',
          ),
          const SectionTitle(title: '6. Privacy'),
          const SectionBody(
            content: 'Your personal information (e.g., name, email) is used only for site features like membership or newsletters and will not be shared without your consent.\n'
                'We use cookies and analytics to improve user experience. See our Privacy Policy for more details.',
          ),
          const SectionTitle(title: '7. Changes to Terms'),
          const SectionBody(
            content: 'Tajpuriya Samaj may update these Terms at any time. We will notify users of significant changes via email or in-app notifications.\n'
                'We recommend reviewing this page regularly for updates.',
          ),
          const SectionTitle(title: '8. Limitation of Liability'),
          const SectionBody(
            content: 'Tajpuriya Samaj is not liable for any direct, indirect, or consequential damages arising from the use of this platform, except as required by law.',
          ),
          const SectionTitle(title: '9. Governing Law'),
          const SectionBody(
            content: 'These Terms are governed by the laws of Nepal. Any disputes arising from these Terms will be resolved in the courts of Kathmandu.',
          ),
          const SectionTitle(title: '10. Contact Us'),
          const SectionBody(
            content: 'If you have any questions about these Terms, please contact us at:\n',
          ),
          GestureDetector(
            onTap: () async {
              final Uri emailUri = Uri.parse('mailto:tajpuriyasamaj1@gmail.com');
              if (await canLaunchUrl(emailUri)) {
                await launchUrl(emailUri);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Could not open email client')),
                );
              }
            },
            child: Text(
              '📧 Email: tajpuriyasamaj1@gmail.com',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    decoration: TextDecoration.underline,
                  ),
            ),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () async {
              final Uri websiteUri = Uri.parse('https://devtajpuriya.com.np/');
              if (await canLaunchUrl(websiteUri)) {
                await launchUrl(websiteUri);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Could not open website')),
                );
              }
            },
            child: Text(
              '🌐 Website: www.devtajpuriya.com.np',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    decoration: TextDecoration.underline,
                  ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '✅ By using this site, you agree to these Terms of Use.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
}

class SectionBody extends StatelessWidget {
  final String content;
  const SectionBody({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        content,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              height: 1.5,
              color: Theme.of(context).colorScheme.onSurface,
            ),
      ),
    );
  }
}
