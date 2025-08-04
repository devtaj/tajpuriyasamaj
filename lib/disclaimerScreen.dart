import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:tajpuriya_samaj/device/Computer/computerEventScreen.dart';
import 'package:tajpuriya_samaj/device/Computer/computerMemberShipScreen.dart';
import 'package:tajpuriya_samaj/device/Computer/computerPostScren.dart';
import 'package:tajpuriya_samaj/device/Computer/home_screen.dart';

class DisclaimerScreen extends StatefulWidget {
  const DisclaimerScreen({super.key});

  @override
  State<DisclaimerScreen> createState() => _DisclaimerScreenState();
}

class _DisclaimerScreenState extends State<DisclaimerScreen> {
  final List<Widget> screens = const [
    ComputerHomeScreen(),
    PostScreen(),
    ComputerEventScreen(),
    MemberShipScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width < 900;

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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Disclaimer – Tajpuriya Samaj',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            // Text(
            //   'Effective Date: 7/29/2025',
            //   style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
            // ),
            SizedBox(height: 16),
            SectionTitle(title: '1. General Information'),
            SectionBody(
              content:
                  'All content provided on the Tajpuriya Samaj website is for informational, cultural, and community-building purposes only.\n'
                  'While we strive to ensure that all content is accurate and authentic, we make no guarantees regarding completeness or accuracy.',
            ),
            SectionTitle(title: '2. Community Content'),
            SectionBody(
              content:
                  'Many of the blogs, stories, and folktales published on our site are submitted by community members. These contributions reflect personal views or interpretations and do not necessarily represent the official stance of Tajpuriya Samaj.',
            ),
            SectionTitle(title: '3. No Professional Advice'),
            SectionBody(
              content:
                  'The content on this website does not constitute legal, medical, or professional advice of any kind. For specific concerns, please consult a qualified expert.',
            ),
            SectionTitle(title: '4. External Links'),
            SectionBody(
              content:
                  'Tajpuriya Samaj may include links to third-party websites for reference. We are not responsible for the content or practices of those websites.',
            ),
            SectionTitle(title: '5. Limitation of Liability'),
            SectionBody(
              content:
                  'We are not liable for any losses or damages arising from the use of our website, including reliance on information or disruption of service.',
            ),
            SectionTitle(title: '6. Contact Us'),
            SectionBody(
              content:
                  'If you have any questions about this disclaimer, feel free to contact us at:\n'
                  '📧 Email: tajpuriyasamaj@gmail.com\n'
                  '🌐 Website: www.tajpuriyasamaj.com',
            ),
            SizedBox(height: 16),
            Text(
              '✅ By using this site, you acknowledge and accept this disclaimer.',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 32),
          ],
        ),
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
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.teal,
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
    return Text(
      content,
      style: const TextStyle(fontSize: 15, height: 1.5),
    );
  }
}
