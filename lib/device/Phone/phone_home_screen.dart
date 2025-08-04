import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';


// Import your screen widgets


import 'package:tajpuriya_samaj/device/Computer/computerPostScren.dart';
import 'package:tajpuriya_samaj/device/Phone/phoneBlogScreen.dart';
import 'package:tajpuriya_samaj/device/Phone/phoneMembership.dart';
import 'package:tajpuriya_samaj/device/Phone/phone_homescreenNav.dart';


class PhoneHomeScreen extends StatefulWidget {
  const PhoneHomeScreen({super.key});

  @override
  State<PhoneHomeScreen> createState() => _PhoneHomeScreenState();
}

class _PhoneHomeScreenState extends State<PhoneHomeScreen> {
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
    const PhoneHomeScreenNav(),
    const PostScreen(),
    const PhoneBlogScreen(),
    const PhonetMemberShipScreen(),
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
      leadingWidth: 80,
      leading: Builder(
        builder: (context) => IconButton(
          icon: const Icon(Icons.menu, color: Color.fromARGB(255, 93, 10, 107)),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
      ),
      title: Center(
        child: Image.asset(
          'lib/assets/images/tajpuriyasamajlogo.png',
          height: 90,
        ),
      ),
      centerTitle: false,
      
    ),

   
    drawer: Drawer(
  child: Column(
    children: [
      DrawerHeader(
        decoration: BoxDecoration(
          color: Colors.purple[100],
        ),
        child: Center(
          child: Image.asset(
            'lib/assets/images/tajpuriyasamajlogo.png',
            height: 80,
          ),
        ),
      ),
      Expanded(
        child: ListView.builder(
          itemCount: menuTitles.length,
          itemBuilder: (context, index) {
            final isSelected = selectedIndex == index;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.purple.withOpacity(0.15)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                title: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 250),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected
                        ? const Color.fromARGB(255, 93, 10, 107)
                        : Colors.black87,
                  ),
                  child: Text(menuTitles[index]),
                ),
                onTap: () {
                  Navigator.pop(context);
                  onItemTap(index);
                },
              ),
            );
          },
        ),
      ),
    ],
  ),
),


    body: screens[selectedIndex],
  );
}

}
