import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          SizedBox.expand(
            child: Image.asset(
              'lib/assets/images/bbanner.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // Black overlay
          Container(
            color: const Color.fromARGB(255, 9, 2, 73).withOpacity(0.5),
          ),

          // Text content
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Folktales',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 68,
                      fontWeight: FontWeight.bold,
                      fontFamily: GoogleFonts.average().fontFamily,
                      shadows: [
                        const Shadow(
                          blurRadius: 5,
                          color: Colors.black87,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 28),
                  Text(
                    '''Folktales exist in every society because they entertain, educate,
and help preserve culture and language. Terai folklore, long 
held by the Tajpuriya communitie in this region, are reflections 
of their culture, values, and beliefs. The mythology, fascinating 
characters, and creatures in these folktales transcend the 
generations of people who passed on these stories. The tales, although 
translated in English, originally come from oral traditions, so the 
languages in the original folktales were/are musical and rhythmic. 
Much is lost in translation but we have tried to hold on to its essence 
as much as we could.''',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.w200,
                      fontFamily: GoogleFonts.roboto().fontFamily,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 30),
                  Text(
                    '''Adding content soon...''',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 21,
                      fontWeight: FontWeight.w200,
                      fontFamily: GoogleFonts.roboto().fontFamily,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
