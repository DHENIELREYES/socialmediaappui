import 'package:flutter/material.dart';

class MessengerScreen extends StatelessWidget {
  const MessengerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "peace-ssenger",
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
        actions: [
          _circleIconButton(Icons.camera_alt_rounded, isDark),
          _circleIconButton(Icons.edit_rounded, isDark),
          const SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          // --- SEARCH BAR ---
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: isDark ? Colors.white10 : Colors.grey[200],
                borderRadius: BorderRadius.circular(25),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: "Search",
                  border: InputBorder.none,
                  icon: Icon(Icons.search, color: Colors.grey),
                ),
              ),
            ),
          ),

          // --- STORIES / ACTIVE NOW ---
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: 10,
              itemBuilder: (context, index) {
                if (index == 0) return _buildAddStory(isDark);
                return _buildActiveUser(index);
              },
            ),
          ),

          // --- CHAT LIST ---
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: 15,
              itemBuilder: (context, index) => _buildChatTile(index, isDark),
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET HELPERS ---

  Widget _circleIconButton(IconData icon, bool isDark) {
    return Container(
      margin: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isDark ? Colors.white10 : Colors.grey[200],
      ),
      child: IconButton(
        icon: Icon(icon, size: 20, color: isDark ? Colors.white : Colors.black),
        onPressed: () {},
      ),
    );
  }

  Widget _buildAddStory(bool isDark) {
    return Column(
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: isDark ? Colors.white10 : Colors.grey[300],
              child: Icon(Icons.add, color: isDark ? Colors.white : Colors.black),
            ),
          ],
        ),
        const SizedBox(height: 5),
        const Text("Your Story", style: TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildActiveUser(int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage("https://i.pravatar.cc/150?u=$index"),
              ),
              Positioned(
                right: 2,
                bottom: 2,
                child: Container(
                  height: 15,
                  width: 15,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text("Friend $index", style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildChatTile(int index, bool isDark) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CircleAvatar(
        radius: 28,
        backgroundImage: NetworkImage("https://i.pravatar.cc/150?u=${index + 20}"),
      ),
      title: Text(
        "Friend ${index + 1}",
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
      ),
      subtitle: Row(
        children: [
          const Expanded(
            child: Text(
              "Sent a photo • 10:45 AM",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 14),
            ),
          ),
          if (index % 3 == 0) // Mock "unread" indicator
            Container(
              height: 12,
              width: 12,
              decoration: const BoxDecoration(color: Color(0xFF1877F2), shape: BoxShape.circle),
            ),
        ],
      ),
      onTap: () {},
    );
  }
}