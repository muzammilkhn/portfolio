import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/services.dart';

class ImageLoader {
  static final Map<String, ui.Image> _imageCache = {};

  static final List<Map<String, String>> _iconData = [
    {'path': 'assets/icons/android.png', 'name': 'Android'},
    {'path': 'assets/icons/azure.png', 'name': 'Azure'},
    {'path': 'assets/icons/bitbucket.png', 'name': 'Bitbucket'},
    {'path': 'assets/icons/confluence.png', 'name': 'Confluence'},
    {'path': 'assets/icons/cursor.png', 'name': 'Cursor AI'},
    {'path': 'assets/icons/database.png', 'name': 'Database'},
    {'path': 'assets/icons/deepseek.png', 'name': 'DeepSeek'},
    {'path': 'assets/icons/discord.png', 'name': 'Discord'},
    {'path': 'assets/icons/firebase.png', 'name': 'Firebase'},
    {'path': 'assets/icons/gemini.png', 'name': 'Gemini AI'},
    {'path': 'assets/icons/github.png', 'name': 'GitHub'},
    {'path': 'assets/icons/graphql.png', 'name': 'GraphQL'},
    {'path': 'assets/icons/html.png', 'name': 'HTML'},
    {'path': 'assets/icons/ios.png', 'name': 'iOS'},
    {'path': 'assets/icons/jira.png', 'name': 'Jira'},
    {'path': 'assets/icons/openai.png', 'name': 'OpenAI'},
    {'path': 'assets/icons/reddit.png', 'name': 'Reddit'},
    {'path': 'assets/icons/restapi.png', 'name': 'REST API'},
    {'path': 'assets/icons/stackoverflow.png', 'name': 'Stack Overflow'},
    {'path': 'assets/icons/vertexai.png', 'name': 'Vertex AI'},
  ];

  static Future<void> preloadImages(List<String> imagePaths) async {
    for (String path in imagePaths) {
      if (!_imageCache.containsKey(path)) {
        try {
          final ByteData data = await rootBundle.load(path);
          final Uint8List bytes = data.buffer.asUint8List();
          final ui.Codec codec = await ui.instantiateImageCodec(bytes);
          final ui.FrameInfo frameInfo = await codec.getNextFrame();
          _imageCache[path] = frameInfo.image;
        } catch (e) {
          print('Error loading image $path: $e');
        }
      }
    }
  }

  static Map<String, ui.Image> get imageCache => _imageCache;

  static Map<String, String> getRandomIconData() {
    final random = Random();
    return _iconData[random.nextInt(_iconData.length)];
  }

  static List<String> get availableImagePaths =>
      _iconData.map((data) => data['path']!).toList();
}
