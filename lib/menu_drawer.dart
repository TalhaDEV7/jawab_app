import 'package:flutter/material.dart';

class MenuDrawer extends StatefulWidget {
  const MenuDrawer({super.key});

  @override
  State<MenuDrawer> createState() => _MenuDrawerState();
}

class _MenuDrawerState extends State<MenuDrawer> {
  bool expandCommunities = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.85,
      decoration: const BoxDecoration(
        color: Color(0xFF8054F5),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(0),
          bottomLeft: Radius.circular(43),
          topRight: Radius.circular(43),
          bottomRight: Radius.circular(0),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Close button
                  IconButton(
                    icon: const Icon(Icons.close, size: 30, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),

                  // Search button
                  IconButton(
                    icon: const Icon(Icons.search, size: 30, color: Colors.white),
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // Polls
            _menuItem(icon: Icons.poll_rounded, title: "Polls"),

            const SizedBox(height: 20),

            // Communities Expandable
            InkWell(
              onTap: () => setState(() => expandCommunities = !expandCommunities),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Row(
                  children: [
                    const Icon(Icons.groups, color: Colors.white, size: 28),
                    const SizedBox(width: 16),
                    const Text(
                      "Communities",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    const Spacer(),
                    Icon(
                      expandCommunities ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),

            if (expandCommunities) ...[
              const SizedBox(height: 5),
              _subItem("Family"),
              _subItem("Cars"),
              _subItem("Medicine"),
              _subItem("Business"),
              _subItem("Travel"),

              const SizedBox(height: 10),
              _menuItem(icon: Icons.add, title: "Add Community"),
            ],

            const SizedBox(height: 20),

            // Jawab Pro
            _menuItem(icon: Icons.star_border, title: "Jawab Pro"),

            const SizedBox(height: 20),

            // Support
            _menuItem(icon: Icons.info_outline, title: "Support"),

            const SizedBox(height: 20),

            // Privacy Policy
            _menuItem(icon: Icons.privacy_tip_outlined, title: "Privacy Policy"),

            const Spacer(),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Main Menu Item
  Widget _menuItem({required IconData icon, required String title}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 26),
          const SizedBox(width: 16),
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
        ],
      ),
    );
  }

  // Sub Communities Item
 Widget _subItem(String title) {
  return Padding(
    padding: const EdgeInsets.only(left: 60, top: 12, right: 20),
    child: Row(
      children: [
        // Circle Avatar
        CircleAvatar(
          radius: 16,
          backgroundColor: Colors.white.withOpacity(0.3), // empty circle style
          child: Icon(
            Icons.circle,
            color: Colors.white.withOpacity(0.0), // invisible inner icon to keep circle empty
            size: 1,
          ),
        ),

        const SizedBox(width: 12),

        // Community name
        Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 17),
        ),
      ],
    ),
  );
}
}