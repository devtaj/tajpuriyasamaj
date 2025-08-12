import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';


class Member {
  final String name;
  final String title;
  final String imagePath;
  final String description;
  final List<String> skills;
  final Map<String, String> socialLinks;

  Member({
    required this.name,
    required this.title,
    required this.imagePath,
    required this.description,
    required this.skills,
    required this.socialLinks,
  });
}

// ... [import statements remain unchanged]

class AboutMeScreen extends StatefulWidget {
  const AboutMeScreen({super.key});

  @override
  State<AboutMeScreen> createState() => _AboutMeScreenState();
}

class _AboutMeScreenState extends State<AboutMeScreen> {
  final List<Member> members = [
    Member(
      name: 'Dev Tajpuriya',
      title: 'Flutter App Developer',
      imagePath: 'lib/assets/images/devtajpuriya.jpg',
      description:
          '''Namaste, My name is Dev Tajpuriya, a passionate Flutter app developer from Shivasatakshi-6, Jhapa. With a background in Computer Science (+2), I specialize in building clean, responsive, and impactful mobile applications. Driven by my roots and love for community, I created this platform to bring unity among the Tajpuriya people and preserve the cultural identity that defines us. Through technology and storytelling, I aim to connect hearts, inspire younger generations.''',
      skills: [
        'Flutter',
        'Dart',
        'Firebase',
        'State Management',
        'Responsive Layout'
      ],
      socialLinks: {
        'github': 'https://github.com/devtaj',
        'linkedin': 'https://www.linkedin.com/in/dev-taj-a01863250/',
        'email': 'mailto:tajpuriyasamaj1@gmail.com',
        'website': 'https://devtajpuriya.com.np',
      },
    ),
    Member(
      name: 'Sima Tajpuriya',
      title: 'Student of Computer Engineering',
      imagePath: 'lib/assets/images/sima.jpg',
      description:
          '''
      My name is sima Tajpuriya from shivasatakshi 3 parabari jhapa. I am studying in grade 11 student of computer engineering. And my goal is to become a computer engineering, And biggest aim is to introduce Tajpuriya cast all over the village ,village to city, city to district, district to country and country to all over the world 🌎🙏🏻.
''',
      skills: [
        'Mentoring',
        'Community Engagement',
        'Problem Solving',
        'Cultural Awareness',
        'Content Creation'
      ],
      socialLinks: {
        'facebook': 'https://www.facebook.com/Tajpuriya.Girl.Nitiya',
        'email': 'mailto:simatajpuriya7@gmail.com ',
        'tiktok': 'https://www.tiktok.com/@sima_tajpuriya?lang=en',
      },
    ),
    Member(
      name: 'Renuka Tajpuriya',
      title: 'Student',
      imagePath: 'lib/assets/images/renuka.jpeg',
      description:
          'I am Renuka Tajpuriya, a student of B.Ed from Gaurigunj, Jhapa. I am passionate about learning and sharing knowledge with my community. My goal is to empower the younger generation of Tajpuriya people through education and cultural awareness.',
      skills: ['Decision Making', 'Content Creation', 'Social Worker', ],
      socialLinks: {
        'github': 'https://github.com/sumanyadav',
        'email': 'mailto:sumanyadav@example.com',
      },
    ),

    Member(
      name: 'Ram Tajpuriya',
      title: 'Social Worker',
      imagePath: 'lib/assets/images/ramdai.jpg',
      description:
          'Renuka specializes in robust and scalable backend systems. He ensures everything runs smoothly under the hood with secure and optimized APIs.',
      skills: ['Decision Making', 'Senior Arc Welder', 'Social Worker', ],
      socialLinks: {
        'github': 'https://github.com/sumanyadav',
        'email': 'mailto:sumanyadav@example.com',
      },
    ),
  ];

  void _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Widget buildMemberSection(Member member, bool isTablet) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: [
          isTablet
              ? Column(
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage(member.imagePath),
                    ),
                    const SizedBox(height: 26),
                    Text(
                      member.name,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      member.title,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      member.description,
                      style: const TextStyle(height: 1.6),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 10,
                      children: member.skills
                          .map((skill) => Chip(label: Text(skill)))
                          .toList(),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: buildSocialIcons(member.socialLinks),
                    ),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            member.description,
                            style:
                                const TextStyle(fontSize: 18, height: 1.6),
                            textAlign: TextAlign.justify,
                          ),
                          const SizedBox(height: 20),
                          Wrap(
                            spacing: 10,
                            children: member.skills
                                .map((skill) => Chip(label: Text(skill)))
                                .toList(),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: buildSocialIcons(member.socialLinks),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 30),
                    Column(
                      children: [
                        Container(
                          width: 180,
                          height: 180,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              image: AssetImage(member.imagePath),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          member.name,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.deepPurple,
                              ),
                        ),
                        Text(
                          member.title,
                          style: const TextStyle(
                            color: Colors.black54,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
        ],
      ),
    );
  }

  List<Widget> buildSocialIcons(Map<String, String> links) {
    final iconMap = {
      'github': FontAwesomeIcons.github,
      'linkedin': FontAwesomeIcons.linkedin,
      'email': FontAwesomeIcons.envelope,
      'website': FontAwesomeIcons.globe,
      'facebook': FontAwesomeIcons.facebook,
      'tiktok': FontAwesomeIcons.tiktok,
    };

    return links.entries
        .map((entry) => IconButton(
              icon: FaIcon(iconMap[entry.key] ?? FontAwesomeIcons.link),
              onPressed: () => _launchUrl(entry.value),
            ))
        .toList();
  }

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
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Meet Our Team',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
            ),
            const SizedBox(height: 10),

            // Display members with divider between them
            for (int i = 0; i < members.length; i++) ...[
              buildMemberSection(members[i], isTablet),
              if (i != members.length - 1)
                const Divider(
                  thickness: 1.5,
                  color: Colors.deepPurple,
                  height: 40,
                ),
            ],
          ],
        ),
      ),
    );
  }
}
