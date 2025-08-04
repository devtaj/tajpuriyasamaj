import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:tajpuriya_samaj/route/app_route.dart';
import 'package:url_launcher/url_launcher.dart'; // Add this import

// Import your FullScreenImage and HalfCircleClipper classes as needed.

class TabletHomescreenMessage extends StatefulWidget {
  const TabletHomescreenMessage({super.key});

  @override
  State<TabletHomescreenMessage> createState() => _TabletHomescreenMessageState();
}

class _TabletHomescreenMessageState extends State<TabletHomescreenMessage> {
  final Client client = Client()
    ..setEndpoint('https://fra.cloud.appwrite.io/v1')
    ..setProject('687a0f830016cd73dbfd'); // Replace with your Project ID

  late final Databases database;
  late final Storage storage;
  List<Document> blogPosts = [];
  bool isLoading = true;
  String? errorMessage;

  // Social media URLs (replace with actual URLs)
  final String facebookUrl = 'https://www.facebook.com/profile.php?id=61579012704235';
  final String twitterUrl = 'https://x.com/tajpuriyasamaj';
  final String youtubeUrl = 'https://www.youtube.com/';

  @override
  void initState() {
    super.initState();
    database = Databases(client);
    storage = Storage(client);
    _fetchBlogs();
  }

  Future<void> _fetchBlogs() async {
    try {
      final result = await database.listDocuments(
        databaseId: '687a157d0017023da2e5', // Replace
        collectionId: '687a158b0002790c259d', // Replace
        queries: [Query.orderDesc('createdAt')],
      );
      if (mounted) {
        setState(() {
          blogPosts = result.documents;
          isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoading = false;
          errorMessage = 'Failed to load blogs. Please try again.';
        });
        debugPrint('Blog fetch error: $e');
      }
    }
  }

  // Function to launch URLs
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not launch $url')),
        );
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isTablet = size.width > 600;

    return SingleChildScrollView(
      child: Column(
        children: [
          Transform.translate(
            offset: const Offset(0, -30),
            child: ClipPath(
              clipper: RightCornerHalfCircleClipper(),
              child: Container(
                width: double.infinity,
                height: isTablet ? 250 : 180,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(255, 80, 31, 165),
                      Color.fromARGB(255, 93, 10, 107),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 40,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '🎉 Welcome to the Tajpuriya Samaj! 🎉',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.notoSans(
                          fontSize: isTablet ? 38 : 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          shadows: const [
                            Shadow(
                              blurRadius: 12,
                              color: Colors.black45,
                              offset: Offset(2, 2),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        '"Connecting Tajpuriya Hearts, Preserving Heritage."',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.notoSans(
                          fontSize: isTablet ? 22 : 16,
                          fontStyle: FontStyle.italic,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 60),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Image Section
                Expanded(
                  flex: 1,
                  child: Transform.translate(
                    offset: Offset(0, isTablet ? -200 : -80),
                    child: Transform.scale(
                      scale: isTablet ? 1.6 : 1.3,
                      alignment: Alignment.topLeft,
                      child: Image.asset(
                        'lib/assets/images/sima.png',
                        height: isTablet ? 380 : 250,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 65),

                /// Text Section
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Title
                        Text(
                          '"The Tajpuriya"',
                          style: GoogleFonts.notoSans(
                            fontSize: isTablet ? 40 : 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 30),

                        /// Paragraphs
                        Text(
                          'As we know Tajpuriya is not only the caste, but a Gem of multilingual, multi-ethnic Nepal. So we need to introduce it all over the world. First we need to introduce it in our home, then the society, the district, the nation and finally in the world.',
                          style: GoogleFonts.satisfy(
                            fontSize: isTablet ? 18 : 18,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                        const SizedBox(height: 20),

                        Text(
                          'So we all need to be together. I wish this site will be able to bring us together to develop our culture and introduce it all over the world.',
                          style: GoogleFonts.satisfy(
                            fontSize: isTablet ? 18 : 18,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                        const SizedBox(height: 20),

                        Text(
                          'You can share your knowledge in this Page and don\'t forget to share posts with your friends on other social media platform ☺️',
                          style: GoogleFonts.satisfy(
                            fontSize: isTablet ? 18 : 18,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: isTablet ? 60 : 40),
          Text(
            '''Written by Sima Tajpuriya,
Ashar 29, 2082''',
            style: GoogleFonts.notoSans(
              fontSize: isTablet ? 24 : 16,
              fontStyle: FontStyle.italic,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () => _launchUrl(facebookUrl),
                child: FaIcon(
                  FontAwesomeIcons.facebook,
                  color: Colors.black,
                  size: isTablet ? 30 : 15,
                ),
              ),
              const SizedBox(width: 30),
              GestureDetector(
                onTap: () => _launchUrl(twitterUrl),
                child: FaIcon(
                  FontAwesomeIcons.xTwitter,
                  color: Colors.black,
                  size: isTablet ? 30 : 15,
                ),
              ),
              const SizedBox(width: 30),
              GestureDetector(
                onTap: () => _launchUrl(youtubeUrl),
                child: FaIcon(
                  FontAwesomeIcons.youtube,
                  color: Colors.black,
                  size: isTablet ? 30 : 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(50.0),
                  child: Image.asset(
                    'lib/assets/images/simablackbg.jpg',
                    fit: BoxFit.contain,
                    width: isTablet ? size.width * 0.8 : double.infinity,
                  ),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.only(left: 50.0, right: 50.0),
                  child: Text(
                    "**Tajpuriya Cultural Dress**",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.notoSans(
                      fontSize: isTablet ? 38 : 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 50.0, right: 50.0),
                  child: Text.rich(
                    TextSpan(
                      style: GoogleFonts.notoSans(
                        fontSize: isTablet ? 24 : 14,
                        color: Colors.black87,
                        height: 1.6,
                      ),
                      children: [
                        const TextSpan(
                          text:
                              'Nepal is a beautiful country filled with diverse cultures and traditions. Among them, the Tajpuriya community has its own unique cultural dress that reflects its rich heritage and identity. Just like every caste or community has its own traditional attire based on culture, the Tajpuriya people also proudly wear their traditional dress with pride.\n\n',
                        ),
                        const TextSpan(
                          text: 'For Women: ',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const TextSpan(
                          text:
                              'Tajpuriya women wear a dress called Petani, which comes in various colors such as black, red, green, and brown. It is typically paired with a blouse and traditional jewelry like Matha, Churi, Sipitar, Sati ban, Sana, Jhumka (made of silver or gold), Satasarir har, Donoriya Bichha and Taka Har. They also wear Chandra Har, Kammar Badh and Bichhiya.\n\n',
                        ),
                        const TextSpan(
                          text:
                              'An interesting note is that Tajpuriya women do not wear nose pins',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const TextSpan(
                          text:
                              ', unlike other communities. A special item in their attire is the Gamchha, a traditional cloth available in many colors like red, yellow, white, and more.\n\n',
                        ),
                        const TextSpan(
                          text: 'For Men: ',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const TextSpan(
                          text:
                              'Tajpuriya men wear a Dhoti in white or other light colors. They also wear a Gamchha and a white vest, creating a simple yet dignified traditional look.\n\n',
                        ),
                        const TextSpan(
                          text: 'The Beauty of the Attire: ',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const TextSpan(
                          text:
                              'Tajpuriya boys and girls look incredibly beautiful in their cultural dress. There’s truly no need for many words — their appearance speaks for itself. Whether it\'s the charm of tradition or the elegance of the dress, the Tajpuriya look is something special and worth admiring. 😊✨',
                        ),
                      ],
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ),
                Text(
                  'Collections',
                  style: GoogleFonts.notoSans(
                    fontSize: isTablet ? 36 : 16,
                    fontWeight: FontWeight.w300,
                    color: Colors.black,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(50.0),
                  child: GridView.count(
                    crossAxisCount: isTablet ? 4 : 5,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    children: [
                      'lib/assets/images/tajpuriyasamaj.jpg',
                      'lib/assets/images/tajpuriyasamaj01.jpg',
                      'lib/assets/images/tajpuriyasamaj02.jpg',
                      'lib/assets/images/tajpuriyasamaj03.jpg',
                      'lib/assets/images/siruwa.jpg',
                      'lib/assets/images/tajpuriyasamaj04.jpg',
                      'lib/assets/images/sima.jpg',
                      'lib/assets/images/tajpuriyasamaj05.jpg',
                      'lib/assets/images/tajpuriyasamaj08.jpg',
                      'lib/assets/images/tajpuriyasamaj09.jpg',
                    ].map((imagePath) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    FullScreenImage(imagePath: imagePath),
                              ),
                            );
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.asset(
                              imagePath,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                Text(
                  'Some of the Images of Tajpuriya Cultural Dress',
                  style: GoogleFonts.notoSans(
                    fontSize: isTablet ? 26 : 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(50.0),
                  child: Card(
                    elevation: 20,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: CircleAvatar(
                              backgroundColor: const Color.fromARGB(
                                255,
                                230,
                                147,
                                117,
                              ),
                              radius: isTablet ? 40 : 30,
                              backgroundImage: const AssetImage(
                                'lib/assets/images/sima.png',
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Sima Tajpuriya',
                                  style: GoogleFonts.notoSans(
                                    fontSize: isTablet ? 26 : 14,
                                    fontWeight: FontWeight.bold,
                                    color: const Color.fromARGB(
                                      255,
                                      182,
                                      97,
                                      66,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'Sima Tajpuriya is a writer of this content and cultural enthusiast dedicated to promoting the rich heritage of the Tajpuriya community.',
                                  style: GoogleFonts.notoSans(
                                    fontSize: isTablet ? 14 : 12,
                                    color: Colors.grey,
                                  ),
                                  textAlign: TextAlign.justify,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Recent Blogs',
                style: GoogleFonts.notoSans(
                  fontSize: isTablet ? 36 : 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          SizedBox(
            height: isTablet ? 300 : 250,
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : errorMessage != null
                    ? Center(child: Text(errorMessage!))
                    : blogPosts.isEmpty
                        ? const Center(child: Text('No blogs found'))
                        : ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: blogPosts.length,
                            itemBuilder: (context, index) {
                              final blog = blogPosts[index];
                              final title = blog.data['title'] ?? 'No Title';
                              final content = blog.data['body'] ?? '';
                              final imgId = blog.data['coverImageId'] ?? '';

                              return Container(
                                width: isTablet ? 400 : 220,
                                margin: const EdgeInsets.symmetric(horizontal: 15),
                                child: Card(
                                  elevation: 15,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius: const BorderRadius.vertical(
                                          top: Radius.circular(15),
                                        ),
                                        child: imgId.isNotEmpty
                                            ? Image.network(
                                                'https://fra.cloud.appwrite.io/v1/storage/buckets/687a1566003182065964/files/$imgId/view?project=687a0f830016cd73dbfd',
                                                height: isTablet ? 200 : 120,
                                                width: double.infinity,
                                                fit: BoxFit.cover,
                                              )
                                            : Container(
                                                height: isTablet ? 200 : 120,
                                                width: double.infinity,
                                                color: Colors.grey[300],
                                                child: const Icon(
                                                  Icons.image,
                                                  size: 60,
                                                ),
                                              ),
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.all(12.0),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                title,
                                                style: GoogleFonts.notoSans(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: isTablet ? 22 : 14,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(height: 8),
                                              Expanded(
                                                child: Text(
                                                  content,
                                                  style: GoogleFonts.notoSans(
                                                    fontSize: isTablet ? 18 : 12,
                                                    color: Colors.black54,
                                                  ),
                                                  maxLines: 3,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
          ),
          const SizedBox(height: 100),
          Stack(
            children: [
              Image.asset(
                'lib/assets/images/bbanner.jpg',
                height: isTablet ? 300 : 100,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: isTablet ? 50 : 20),
                      Text(
                        'Let\'s Join to Our Tajpuriya Samaj to',
                        style: GoogleFonts.notoSans(
                          color: Colors.black,
                          fontSize: isTablet ? 26 : 24,
                          fontWeight: FontWeight.bold,
                          shadows: const [
                            Shadow(
                              blurRadius: 6,
                              color: Colors.black54,
                              offset: Offset(2, 2),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          'Get Our Updates',
                          style: GoogleFonts.notoSans(
                            color: Colors.black,
                            fontSize: isTablet ? 26 : 22,
                            fontWeight: FontWeight.bold,
                            shadows: const [
                              Shadow(
                                blurRadius: 6,
                                color: Colors.black54,
                                offset: Offset(2, 2),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(height: 20,),
                      Align(
                        alignment: Alignment.center,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 5, 38, 109),
                            padding: EdgeInsets.symmetric(
                              horizontal: isTablet ? 50 : 20,
                              vertical: isTablet ? 20 : 10,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(40),
                            ),
                          ),
                          onPressed: () {},
                          child: Text(
                            'Join Us!',
                            style: GoogleFonts.notoSans(
                              fontSize: isTablet ? 24 : 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          Image.asset(
            'lib/assets/images/tajpuriyasamajlogo.png',
            height: isTablet ? 250 : 100,
            width: isTablet ? 400 : 100,
            fit: BoxFit.contain,
          ),
          Text(
            'Indigenous Cultures of the Terai.',
            style: GoogleFonts.notoSans(
              fontSize: isTablet ? 24 : 14,
              fontWeight: FontWeight.bold,
              color: Colors.black26,
            ),
          ),
          Text(
            'Traditions, rituals, languages & philosophies',
            style: GoogleFonts.notoSans(
              fontSize: isTablet ? 24 : 14,
              fontWeight: FontWeight.bold,
              color: Colors.black26,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            '© 2023 devtajpuriya.com.np. All rights reserved.',
            style: GoogleFonts.notoSans(
              fontSize: isTablet ? 20 : 12,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                child:Text('About',
                style: GoogleFonts.notoSans(
                  fontSize: isTablet ? 24 : 14,
                  color: Colors.redAccent,
                ),),
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.aboutMeScreen);
                },
              ),
              const SizedBox(width: 30),
              TextButton(
                child: Text(
                  'Disclaimer',
                  style: GoogleFonts.notoSans(
                    fontSize: isTablet ? 24 : 14,
                    color: Colors.redAccent,
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.disclaimer);
                },
              ),
              const SizedBox(width: 30),
              TextButton(
                child: Text(
                  'Terms to Use',
                  style: GoogleFonts.notoSans(
                    fontSize: isTablet ? 24 : 14,
                    color: Colors.redAccent,
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.termsOfUse);
                },
              ),
            ],
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () => _launchUrl(facebookUrl),
                child: FaIcon(
                  FontAwesomeIcons.facebook,
                  color: Colors.black,
                  size: isTablet ? 30 : 15,
                ),
              ),
              const SizedBox(width: 30),
              GestureDetector(
                onTap: () => _launchUrl(twitterUrl),
                child: FaIcon(
                  FontAwesomeIcons.xTwitter,
                  color: Colors.black,
                  size: isTablet ? 30 : 15,
                ),
              ),
              const SizedBox(width: 20),
              GestureDetector(
                onTap: () => _launchUrl(youtubeUrl),
                child: FaIcon(
                  FontAwesomeIcons.youtube,
                  color: Colors.black,
                  size: isTablet ? 30 : 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 60),
        ],
      ),
    );
  }
}

class RightCornerHalfCircleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, 0);
    path.lineTo(size.width, 0);
    path.quadraticBezierTo(
      size.width - 60,
      size.height / 2,
      size.width,
      size.height,
    );
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class FullScreenImage extends StatelessWidget {
  final String imagePath;

  const FullScreenImage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: Center(child: InteractiveViewer(child: Image.asset(imagePath))),
    );
  }
}