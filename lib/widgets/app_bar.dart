import 'package:flutter/material.dart';

// Tongpin AppBar for Desktop
class TongpinDesktopAppBar extends StatelessWidget {
  const TongpinDesktopAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.only(top: 15, bottom: 15),
      child: Row(
        children: [
          // Logo
          const Text(
            "Tongpin",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(width: 20),

          // Home Button
          IconButton(
            icon: const Icon(Icons.home, color: Colors.white),
            onPressed: () {},
            tooltip: "Home",
          ),

          const SizedBox(width: 20),

          // Search Bar
          Expanded(
            child: Container(
              height: 38,
              width: 300,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(20),
              ),
              child: const TextField(
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  icon: Icon(Icons.search, color: Colors.white70, size: 20),
                  hintText: "Search",
                  hintStyle: TextStyle(color: Colors.white54),
                  border: InputBorder.none,
                  isDense: true,
                ),
              ),
            ),
          ),

          const SizedBox(width: 20),

          // Profile Icon
          const CircleAvatar(
            radius: 18,
            backgroundColor: Colors.grey,
            child: Icon(Icons.notifications, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 20),

          const CircleAvatar(
            radius: 18,
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }
}

// Tongpin-like AppBar for Mobile
class TongpinMobileAppBar extends StatelessWidget {
  const TongpinMobileAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Menu Button
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.menu, color: Colors.white),
          ),

          // Tongpin Logo
          const Text(
            "Tongpin",
            style: TextStyle(
              color: Colors.green,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          // Profile Icon
          const CircleAvatar(
            radius: 16,
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, color: Colors.white, size: 18),
          ),
        ],
      ),
    );
  }
}
