import 'package:flutter/material.dart';
import 'messenger_transition_screen.dart';
import 'auth_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  final String username;
  final VoidCallback onThemeToggle;

  const HomeScreen({
    super.key,
    required this.username,
    required this.onThemeToggle,
  });

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      drawer: _buildBurgerMenu(context, isDark),
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF8F9FA),
      appBar: AppBar(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 3,
        backgroundColor: Theme.of(context).cardColor.withOpacity(0.9),
        title: const Text(
          "FaceLook",
          style: TextStyle(
            color: Color(0xFF1877F2),
            fontWeight: FontWeight.w900,
            fontSize: 32,
            letterSpacing: -1.5,
          ),
        ),
        actions: [
          _circleAction(Icons.search_rounded, () {}),
          _circleAction(Icons.bolt_rounded, () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MessengerTransitionScreen()),
            );
          }, hasNotification: true),
          const SizedBox(width: 12),
        ],
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          _buildCreatePost(context),
          _buildStories(context),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              "Recent Updates",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: isDark ? Colors.white70 : Colors.black87,
              ),
            ),
          ),
          ...List.generate(5, (index) => _buildPost(context, index)),
        ],
      ),
    );
  }

  // --- DRAWER & HEADER ---

  Widget _buildBurgerMenu(BuildContext context, bool isDark) {
    return Drawer(
      backgroundColor: isDark ? const Color(0xFF1A1A1A) : Colors.white,
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            onDetailsPressed: () {
              Navigator.push(context, MaterialPageRoute(
                  builder: (context) => ProfileScreen(username: username)
              ));
            },
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1877F2), Color(0xFF00C6FF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            accountName: Text(username,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            accountEmail: const Text("View Profile >"),
            currentAccountPicture: GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (context) => ProfileScreen(username: username)
              )),
              child: const CircleAvatar(
                backgroundColor: Colors.white,
                // Use AssetImage for local files
                backgroundImage: AssetImage("assets/images/shesh.jpg"),
              ),
            ),
          ),
          SwitchListTile(
            title: const Text("Dark Mode", style: TextStyle(fontWeight: FontWeight.w600)),
            secondary: Icon(isDark ? Icons.nightlight_round : Icons.wb_sunny_rounded),
            value: isDark,
            activeColor: const Color(0xFF1877F2),
            onChanged: (value) => onThemeToggle(),
          ),
          _drawerTile(Icons.grid_view_rounded, "Marketplace"),
          _drawerTile(Icons.history_rounded, "Memories"),
          _drawerTile(Icons.bookmark_rounded, "Saved"),
          const Spacer(),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout_rounded, color: Colors.redAccent),
            title: const Text("Sign Out",
                style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => AuthScreen(onThemeToggle: onThemeToggle)),
                    (route) => false,
              );
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _drawerTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      onTap: () {},
    );
  }

  // --- TOP ACTIONS ---

  Widget _circleAction(IconData icon, VoidCallback onTap, {bool hasNotification = false}) {
    return Stack(
      alignment: Alignment.center,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(8),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF1877F2).withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 26, color: const Color(0xFF1877F2)),
          ),
        ),
        if (hasNotification)
          Positioned(
            right: 6,
            top: 12,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(color: Colors.redAccent, shape: BoxShape.circle),
              child: const Text("2",
                  style: TextStyle(fontSize: 9, color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
      ],
    );
  }

  // --- POST CREATION UI ---

  Widget _buildCreatePost(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 15,
              offset: const Offset(0, 5)
          ),
        ],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundImage: AssetImage("assets/images/shesh.jpg"), // Point to your local file
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              "What's on your mind?",
              style: TextStyle(
                  color: isDark ? Colors.white54 : Colors.black45,
                  fontSize: 16
              ),
            ),
          ),
          Icon(Icons.photo_library_rounded, color: Colors.greenAccent[700]),
        ],
      ),
    );
  }

  // --- STORIES SECTION WITH NAMES ---

  Widget _buildStories(BuildContext context) {
    final List<String> storyNames = [
      "Your Story",
      "Alex Wayne",
      "Sarah Jenkins",
      "Mike Ross",
      "Jessica P.",
      "Harvey S."
    ];

    return SizedBox(
      height: 210,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: storyNames.length,
        itemBuilder: (context, i) {
          if (i == 0) return _buildAddStoryCard(context);
          return Container(
            width: 130,
            margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              image: DecorationImage(
                image: NetworkImage("https://picsum.photos/400/600?sig=$i"),
                fit: BoxFit.cover,
              ),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5)),
              ],
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.7),
                    Colors.transparent,
                    Colors.transparent,
                  ],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  stops: const [0.0, 0.35, 1.0],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFF1877F2), width: 2),
                      ),
                      child: CircleAvatar(
                        radius: 18,
                        backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=${i + 10}"),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    left: 12,
                    right: 12,
                    child: Text(
                      storyNames[i],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        shadows: [Shadow(color: Colors.black, blurRadius: 4)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAddStoryCard(BuildContext context) {
    return Container(
      width: 130,
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
                image: DecorationImage(
                    image: NetworkImage("https://i.pravatar.cc/150?img=3"),
                    fit: BoxFit.cover
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                const Center(child: Text("Create Story",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                Positioned(
                  top: -20,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        shape: BoxShape.circle
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: Color(0xFF1877F2), shape: BoxShape.circle),
                      child: const Icon(Icons.add, color: Colors.white, size: 20),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- POST FEED ---

  Widget _buildPost(BuildContext context, int i) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, 10)
          ),
        ],
      ),
      child: Column(
        children: [
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: const CircleAvatar(backgroundImage: AssetImage("assets/images/shesh.jpg")),
            title: Text(username, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text("Just now • 🌎", style: TextStyle(fontSize: 12)),
            trailing: const Icon(Icons.more_horiz_rounded),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                "https://picsum.photos/600/400?sig=${i + 50}",
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _postActionButton(Icons.favorite_outline_rounded, "Like", Colors.redAccent),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _postActionButton(IconData icon, String label, Color color) {
    return Row(
      children: [
        Icon(icon, size: 22, color: color.withOpacity(0.8)),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      ],
    );
  }
}