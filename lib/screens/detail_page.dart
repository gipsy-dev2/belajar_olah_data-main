import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:movie_app/models/movie_model.dart';

class DetailPage extends StatelessWidget {
  final int index;
  const DetailPage({super.key, required this.index});

  Future<void> _openUrl(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Tidak dapat membuka URL')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final movie = movieList[index];

    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  movie.imgUrl,
                  height: 320,
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => Container(
                    height: 320,
                    color: Colors.grey.shade200,
                    child: const Center(child: Icon(Icons.broken_image, size: 80)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text('${movie.title} (${movie.year})', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.movie),
                const SizedBox(width: 8),
                Text(movie.genre),
                const SizedBox(width: 16),
                const Icon(Icons.person),
                const SizedBox(width: 8),
                Expanded(child: Text(movie.director)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber),
                const SizedBox(width: 6),
                Text('${movie.rating}', style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),
            const Text('Casts', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: movie.casts.map((c) => Chip(label: Text(c), backgroundColor: Colors.amber.shade100)).toList(),
            ),
            const SizedBox(height: 12),
            const Text('Synopsis', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(movie.synopsis),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _openUrl(context, movie.movieUrl),
                icon: const Icon(Icons.open_in_new),
                label: const Text('Buka Referensi (Wikipedia)'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
