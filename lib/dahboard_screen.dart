import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:jawab_app/answer_screen.dart';
import 'package:jawab_app/ask_screen.dart';
import 'package:jawab_app/create_screen.dart';
import 'package:jawab_app/home_screen.dart';
import 'package:jawab_app/menu_drawer.dart';
import 'package:jawab_app/profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
    final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int selectedIndex = 0;
  

  final List<Widget> screens = const [
    HomeScreen(),
    AskScreen(),
    CreateScreen(),
    AnswerScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      
       drawer: const MenuDrawer(),
      appBar: _buildAppBar(
       
      ),
      
      

      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: screens[selectedIndex],
      ),

      bottomNavigationBar: NavigationBar(
        indicatorColor: const Color(0xFF000000).withOpacity(.2),
        selectedIndex: selectedIndex,
        onDestinationSelected: (i) {
          setState(() => selectedIndex = i);
        },
        destinations: [
          NavigationDestination(
            icon: SvgPicture.asset("assets/svg/house-heart.svg", height: 24),
      selectedIcon: SvgPicture.asset("assets/svg/house-heart.svg", height: 24),
            label: "Home",
          ),
           NavigationDestination(
           icon: SvgPicture.asset("assets/svg/message-circle-question-mark.svg", height: 24),
      selectedIcon: SvgPicture.asset("assets/svg/message-circle-question-mark.svg", height: 24),
            label: "Ask",
          ),
           NavigationDestination(
            icon: SvgPicture.asset("assets/svg/square-plus.svg", height: 24),
      selectedIcon: SvgPicture.asset("assets/svg/square-plus.svg", height: 24),
            label: "Create",
          ),
           NavigationDestination(
            icon: SvgPicture.asset("assets/svg/message-circle-reply.svg", height: 24),
      selectedIcon: SvgPicture.asset("assets/svg/message-circle-reply.svg", height: 24),
            label: "Answer",
          ),
         NavigationDestination(
          icon: SvgPicture.asset("assets/svg/circle-user.svg", height: 24),
      selectedIcon: SvgPicture.asset("assets/svg/circle-user.svg", height: 24),
            label: "Profile",
          ),
        ],
      ),
    );
  }
   AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xFF8054F5),
      centerTitle: true,
      elevation: 0,
      title: const Text(
        "Dashboard",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            _scaffoldKey.currentState?.openDrawer();
          },
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      );
  }
}