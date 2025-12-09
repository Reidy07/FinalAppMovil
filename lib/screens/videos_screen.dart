// lib/screens/videos_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'package:url_launcher/url_launcher.dart';

class VideosScreen extends StatefulWidget {
  @override
  _VideosScreenState createState() => _VideosScreenState();
}

class _VideosScreenState extends State<VideosScreen> {
  late Future<List<dynamic>> _future;

  @override
  void initState() {
    super.initState();
    _future = ApiService.fetchVideos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Videos Educativos')),
      body: FutureBuilder<List<dynamic>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final videos = snap.data ?? [];
          if (videos.isEmpty) return Center(child: Text('No hay videos'));
          return ListView.builder(
            itemCount: videos.length,
            itemBuilder: (context, i) {
              final v = videos[i];
              final title = v['titulo'] ?? v['title'] ?? 'Video';
              final url = v['url'] ?? v['link'] ?? '';
              return Card(
                margin: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                child: ListTile(
                  title: Text(title),
                  subtitle: Text(url),
                  trailing: Icon(Icons.play_arrow),
                  onTap: () async {
                    if (url.isNotEmpty && await canLaunchUrl(Uri.parse(url))) {
                      await launchUrl(Uri.parse(url));
                    }
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
