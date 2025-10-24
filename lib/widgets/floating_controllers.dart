import 'package:flutter/material.dart';

class PlayerControllers extends StatefulWidget {
  const PlayerControllers({super.key});

  @override
  State<PlayerControllers> createState() => _PlayerControllersState();
}

class _PlayerControllersState extends State<PlayerControllers> {
  bool isPlaying = true; // initial state: playing
  double currentPosition = 12; // seconds
  double maxPosition = 166; // ~2:46
  double volume = 0.6;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // ==== Left: Song Info ====
          Row(
            children: [
              // Album cover
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  image: const DecorationImage(
                    image: NetworkImage(
                      "https://i.scdn.co/image/ab67616d00001e02181a3ed399d5ad55f224a3c5", // demo art
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Song title + artist
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "same nights",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  Text(
                    "Pardyalone",
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(width: 8),
              const Icon(Icons.add_circle_outline,
                  color: Colors.white70, size: 18),
            ],
          ),

          // ==== Center: Player Controls ====
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Control buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.shuffle, color: Colors.white70),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon:
                          const Icon(Icons.skip_previous, color: Colors.white),
                      onPressed: () {},
                    ),
                    // Play/Pause toggle
                    Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: Icon(
                          isPlaying ? Icons.pause : Icons.play_arrow,
                          color: Colors.black,
                        ),
                        onPressed: () {
                          setState(() {
                            isPlaying = !isPlaying; // toggle state
                          });
                        },
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.skip_next, color: Colors.white),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.speaker, color: Colors.white70),
                      onPressed: () {},
                    ),
                  ],
                ),

                // Progress bar
                Row(
                  children: [
                    Text(
                      formatTime(currentPosition.toInt()),
                      style:
                          const TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Expanded(
                      child: Slider(
                        value: currentPosition,
                        max: maxPosition,
                        onChanged: (v) {
                          setState(() {
                            currentPosition = v;
                          });
                        },
                        activeColor: Colors.white,
                        inactiveColor: Colors.white30,
                      ),
                    ),
                    Text(
                      formatTime(maxPosition.toInt()),
                      style:
                          const TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ==== Right: Volume + Fullscreen ====
          Row(
            children: [
              const Icon(Icons.volume_up, color: Colors.white70),
              SizedBox(
                width: 100,
                child: Slider(
                  value: volume,
                  onChanged: (v) {
                    setState(() {
                      volume = v;
                    });
                  },
                  activeColor: Colors.white,
                  inactiveColor: Colors.white30,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.fullscreen, color: Colors.white70),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Utility: format seconds into mm:ss
  String formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(1, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return "$minutes:$secs";
  }
}
