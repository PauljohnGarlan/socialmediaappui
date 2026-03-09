import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFFC00),
              Color(0xFFFFA500),
              Color(0xFFFF69B4),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // HEADER
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "FlowChatSnap",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Row(
                      children: const [
                        Icon(Icons.favorite_border, color: Colors.white),
                        SizedBox(width: 16),
                        Icon(Icons.person_outline, color: Colors.white),
                      ],
                    ),
                  ],
                ),
              ),

              // FEED
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: 8,
                  itemBuilder: (context, index) {
                    final user = users[index % users.length];

                    return ThreadsPostCard(
                      profileImage: user['profileImage']!,
                      username: user['username']!,
                      name: user['name']!,
                      timeAgo: "${index + 1}h",
                      content: _getPostContent(index),
                      image: postImages[index % postImages.length],
                      likes: 100 + index * 25,
                      replies: 20 + index * 8,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        onPressed: () {},
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }

  String _getPostContent(int index) {
    List<String> posts = [
      "Just launched my new app! 🚀 #FlutterDev",
      "Ang ganda ng weather today! ☀️",
      "Working on something exciting! ✨",
      "Coffee is life ☕️",
      "Weekend vibes! 🎉",
      "New tutorial coming soon! 📱",
      "Team Flutter all the way! 💙",
      "Code, code, code! 👨‍💻",
    ];

    return posts[index % posts.length];
  }
}

// POST IMAGES
final List<String> postImages = [
  "https://picsum.photos/600/400?1",
  "https://picsum.photos/600/400?2",
  "https://picsum.photos/600/400?3",
  "https://picsum.photos/600/400?4",
  "https://picsum.photos/600/400?5",
  "https://picsum.photos/600/400?6",
  "https://picsum.photos/600/400?7",
  "https://picsum.photos/600/400?8",
];

// USERS
final List<Map<String, String>> users = [
  {
    'name': 'John Carlo Tenizo Garlan',
    'username': 'johncarlo_dev',
    'profileImage': 'https://i.pravatar.cc/150?img=1',
  },
  {
    'name': 'Maria Santos Reyes',
    'username': 'maria_designer',
    'profileImage': 'https://i.pravatar.cc/150?img=2',
  },
  {
    'name': 'Jose Miguel Cruz',
    'username': 'jose_miguel',
    'profileImage': 'https://i.pravatar.cc/150?img=3',
  },
  {
    'name': 'Anna Marie Villanueva',
    'username': 'anna_codes',
    'profileImage': 'https://i.pravatar.cc/150?img=4',
  },
  {
    'name': 'Juan Dela Cruz',
    'username': 'juandelacruz',
    'profileImage': 'https://i.pravatar.cc/150?img=5',
  },
  {
    'name': 'Sofia Garcia Lopez',
    'username': 'sofia_creative',
    'profileImage': 'https://i.pravatar.cc/150?img=6',
  },
  {
    'name': 'Miguel Angelo Fernandez',
    'username': 'miggy_dev',
    'profileImage': 'https://i.pravatar.cc/150?img=7',
  },
  {
    'name': 'Isabella Marie Tan',
    'username': 'bella_arts',
    'profileImage': 'https://i.pravatar.cc/150?img=8',
  },
];

// POST CARD
class ThreadsPostCard extends StatelessWidget {
  final String profileImage;
  final String username;
  final String name;
  final String timeAgo;
  final String content;
  final String image;
  final int likes;
  final int replies;

  const ThreadsPostCard({
    super.key,
    required this.profileImage,
    required this.username,
    required this.name,
    required this.timeAgo,
    required this.content,
    required this.image,
    required this.likes,
    required this.replies,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            color: Colors.black.withOpacity(0.08),
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 24,
            backgroundImage: NetworkImage(profileImage),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // USER INFO
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "@$username · $timeAgo",
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.more_horiz, color: Colors.grey[600]),
                  ],
                ),

                const SizedBox(height: 8),

                // POST TEXT
                Text(
                  content,
                  style: const TextStyle(fontSize: 15),
                ),

                const SizedBox(height: 10),

                // POST IMAGE (FIXED)
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Image.network(
                      image,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // ACTION BUTTONS
                Row(
                  children: [
                    _buildActionButton(
                      icon: Icons.favorite_border,
                      label: likes.toString(),
                      color: Colors.red,
                    ),
                    const SizedBox(width: 20),
                    _buildActionButton(
                      icon: Icons.chat_bubble_outline,
                      label: replies.toString(),
                      color: Colors.grey[700]!,
                    ),
                    const SizedBox(width: 20),
                    _buildActionButton(
                      icon: Icons.repeat,
                      label: "",
                      color: Colors.grey[700]!,
                    ),
                    const SizedBox(width: 20),
                    _buildActionButton(
                      icon: Icons.share_outlined,
                      label: "",
                      color: Colors.grey[700]!,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        if (label.isNotEmpty) ...[
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
          ),
        ]
      ],
    );
  }
}