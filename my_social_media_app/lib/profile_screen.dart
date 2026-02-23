import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final String username;
  const ProfileScreen({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF0F2F5),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // 1. COLLAPSING HEADER
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            elevation: 0,
            leading: _circleIconButton(Icons.arrow_back, () => Navigator.pop(context), isDark),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned.fill(
                    bottom: 80,
                    child: Image.asset(
                      "assets/images/playstore.png", // <--- PASTE YOUR COVER IMAGE PATH HERE
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: isDark ? const Color(0xFF121212) : const Color(0xFFF0F2F5),
                            width: 5
                        ),
                      ),
                      child: const CircleAvatar(
                        radius: 75,
                        // <--- PASTE YOUR PROFILE IMAGE PATH HERE
                        backgroundImage: AssetImage("assets/images/shesh.jpg"),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. USER DETAILS & ACTIONS
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  Text(username, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  const Text("Building the future of mobile 🚀", style: TextStyle(fontSize: 16, color: Colors.grey)),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(child: _actionButton(Icons.add_circle, "Add to Story", const Color(0xFF1877F2), Colors.white)),
                      const SizedBox(width: 10),
                      Expanded(child: _actionButton(Icons.edit, "Edit Profile", Colors.grey.withOpacity(0.2), isDark ? Colors.white : Colors.black)),
                    ],
                  ),
                  const Divider(height: 40),
                ],
              ),
            ),
          ),

          // 3. ABOUT SECTION
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoTile(Icons.work, "Software Engineer at ", "Meta", isDark),
                  _infoTile(Icons.school, "Studied Computer Science at ", "Stanford", isDark),
                  _infoTile(Icons.home, "Lives in ", "San Francisco, CA", isDark),
                  const SizedBox(height: 15),
                  _outlineButton("See your About info"),
                  const Divider(height: 40),
                ],
              ),
            ),
          ),

          // 4. PHOTO GRID (POSTS)
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              delegate: SliverChildBuilderDelegate(
                    (context, i) => ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    color: Colors.grey[300],
                    // You can replace this with Image.asset if you have specific post images
                    child: Image.asset("assets/post_placeholder.png", fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.image, color: Colors.grey);
                    }),
                  ),
                ),
                childCount: 6,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 50)),
        ],
      ),
    );
  }

  // --- UI COMPONENTS ---

  Widget _circleIconButton(IconData icon, VoidCallback onTap, bool isDark) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: isDark ? Colors.black45 : Colors.white70, shape: BoxShape.circle),
      child: IconButton(icon: Icon(icon, color: isDark ? Colors.white : Colors.black, size: 20), onPressed: onTap),
    );
  }

  Widget _actionButton(IconData icon, String label, Color bg, Color text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: text, size: 20),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: text, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _infoTile(IconData icon, String text, String boldText, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey, size: 24),
          const SizedBox(width: 15),
          RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 16, color: isDark ? Colors.white70 : Colors.black54),
              children: [
                TextSpan(text: text),
                TextSpan(text: boldText, style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _outlineButton(String label) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(color: Colors.grey.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
      child: Center(child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold))),
    );
  }
}