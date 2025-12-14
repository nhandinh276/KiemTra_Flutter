// lib/features/bai7_saved_places/saved_places_page.dart
import 'package:flutter/material.dart';

class SavedPlacesPage extends StatelessWidget {
  const SavedPlacesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final places = [
      _SavedPlace(
        name: 'Bánh bột lọc',
        location: 'Huế, Việt Nam',
        imageAsset: 'assets/images/hue/banh_bot_loc.jpg',
      ),
      _SavedPlace(
        name: 'Bún bò Huế',
        location: 'Huế, Việt Nam',
        imageAsset: 'assets/images/hue/bun_bo_hue.jpg',
      ),
      _SavedPlace(
        name: 'Bánh hỏi nem lụi',
        location: 'Huế, Việt Nam',
        imageAsset: 'assets/images/hue/banh_hoi_nem_lui.jpg',
      ),
      _SavedPlace(
        name: 'Hến xúc bánh tráng',
        location: 'Huế, Việt Nam',
        imageAsset: 'assets/images/hue/hen_xuc_banh_trang.jpg',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Places'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome, Nhân',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Saved Places',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 16),

            // ô search
            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 0,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Grid hình ảnh các món
            Expanded(
              child: GridView.builder(
                itemCount: places.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 16 / 11,
                ),
                itemBuilder: (context, index) {
                  final p = places[index];
                  return _SavedPlaceCard(place: p);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SavedPlace {
  final String name;
  final String location;
  final String imageAsset;

  _SavedPlace({
    required this.name,
    required this.location,
    required this.imageAsset,
  });
}

class _SavedPlaceCard extends StatelessWidget {
  final _SavedPlace place;

  const _SavedPlaceCard({required this.place});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(place.imageAsset, fit: BoxFit.cover),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.05),
                  Colors.black.withOpacity(0.45),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  place.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  place.location,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
