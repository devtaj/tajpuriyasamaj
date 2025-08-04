import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';


// Import your screen widgets
import 'package:tajpuriya_samaj/device/Computer/computerEventScreen.dart';
import 'package:tajpuriya_samaj/device/Computer/computerMemberShipScreen.dart';
import 'package:tajpuriya_samaj/device/Computer/computerPostScren.dart';
import 'package:tajpuriya_samaj/device/Computer/homeScreenNav.dart';

class ComputerHomeScreen extends StatefulWidget {
  const ComputerHomeScreen({super.key});

  @override
  State<ComputerHomeScreen> createState() => _ComputerHomeScreenState();
}

class _ComputerHomeScreenState extends State<ComputerHomeScreen> {
  int selectedIndex = 0;

  final List<String> menuTitles = ['Home', 'Folktales', 'Blogs', 'Be a Member'];
  final List<IconData> menuIcons = [
    FontAwesomeIcons.home,
    FontAwesomeIcons.fileAlt,
    FontAwesomeIcons.calendar,
    FontAwesomeIcons.users,
  ];

  // Corresponding screens
  final List<Widget> screens = [
    const HomeScreenMessage(),
    const PostScreen(),
    const ComputerEventScreen(),
    const MemberShipScreen(),
  ];

  void onItemTap(int index) {
    if (!mounted) return;
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
   

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 110,
        backgroundColor: Colors.purple[50],
        leadingWidth: 300,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(
            'lib/assets/images/tajpuriyasamajlogo.png',
            fit: BoxFit.contain,
          ),
        ),
        actions: List.generate(menuTitles.length, (index) {
          final isSelected = selectedIndex == index;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: isSelected
                    ? Colors.white.withOpacity(0.4)
                    : Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ).copyWith(
                overlayColor: MaterialStateProperty.all(
                  Colors.purple.withOpacity(0.1),
                ),
              ),
              onPressed: () => onItemTap(index),
              child: Text(
                menuTitles[index],
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected
                      ? const Color.fromARGB(255, 93, 10, 107)
                      : const Color.fromARGB(255, 4, 44, 112),
                ),
                
                // style: GoogleFonts.poppins(
                //   fontSize: isTablet ? 18 : 14,
                //   fontWeight:
                //       isSelected ? FontWeight.bold : FontWeight.normal,
                //   color: isSelected
                //       ? const Color.fromARGB(255, 93, 10, 107)
                //       : const Color.fromARGB(255, 4, 44, 112),
                // ),
              ),

              // Uncomment below to show icons with text:
              /*
              child: Row(
                children: [
                  Icon(menuIcons[index],
                      size: 16,
                      color: isSelected
                          ? const Color.fromARGB(255, 93, 10, 107)
                          : const Color.fromARGB(255, 4, 44, 112)),
                  const SizedBox(width: 6),
                  Text(
                    menuTitles[index],
                    style: GoogleFonts.poppins(
                      fontSize: isTablet ? 18 : 14,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected
                          ? const Color.fromARGB(255, 93, 10, 107)
                          : const Color.fromARGB(255, 4, 44, 112),
                    ),
                  ),
                ],
              ),
              */
            ),
          );
        }),
      ),

      body: screens[selectedIndex],
    );
  }
}
