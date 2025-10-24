import 'package:flutter/material.dart';

// Represents info about an artist, playlist, song, or album.
class About {
  // The title displayed on the card (e.g. playlist name or album title)
  final String cardTitle;

  // The type of content this represents: "playlist", "artist", "song", or "album"
  final String metaType;

  // The cover image URL or path
  final String cover;

  // The artist image URL or path (optional)
  final String? artistImage;

  // The artist’s name (optional)
  final String? artistName;

  // Constructor
  About({
    required this.cardTitle,
    required this.metaType,
    required this.cover,
    this.artistImage,
    this.artistName,
  });

  // Factory method for creating an About object from JSON data
  factory About.fromJson(Map<String, dynamic> json) {
    return About(
      cardTitle: json['cardTitle'] ?? '',
      metaType: json['metaType'] ?? '',
      cover: json['cover'] ?? '',
      artistImage: json['artistImage'],
      artistName: json['artistName'],
    );
  }

  // Converts the About object back to JSON
  Map<String, dynamic> toJson() {
    return {
      'cardTitle': cardTitle,
      'metaType': metaType,
      'cover': cover,
      'artistImage': artistImage,
      'artistName': artistName,
    };
  }
}

// Example usage inside a widget
Widget buildCoverImage(String imageUrl, {double size = 120}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(16), // your corner radius
      child: Image.network(
        imageUrl,
        width: size, // force width
        height: size, // force height to match — always square
        fit: BoxFit.cover, // keeps it proportional, fills the box
        errorBuilder: (context, error, stackTrace) => Container(
          width: size,
          height: size,
          color: Colors.grey[300],
          child: const Icon(Icons.broken_image, size: 40),
        ),
      ),
    ),
  );
}

class MetaPanel extends StatelessWidget {
  final About about;
  final double size;

  const MetaPanel({Key? key, required this.about, required this.size})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align(
              alignment: Alignment.topLeft,
              child: Text(about.cardTitle, textAlign: TextAlign.left),
            )),
        buildCoverImage(about.cover, size: size)
      ],
    );
  }
}
