import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class VideoPlayerScreen extends StatefulWidget {
  final String videoUrl;

  const VideoPlayerScreen({super.key, required this.videoUrl});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();

    // ১. ভিডিও লিঙ্কটি এমবেড ফরম্যাটে রূপান্তর করা
    String finalUrl = _convertToEmbedUrl(widget.videoUrl);

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (String url) {
            debugPrint('Page finished loading: $url');
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint('WebView Error: ${error.description}');
          },
        ),
      )
      ..setBackgroundColor(const Color(0x00000000))
      ..loadRequest(Uri.parse(finalUrl));
  }

  // ২. ইউটিউব লিঙ্ক কনভার্ট করার জন্য এই ফাংশনটি যোগ করুন
  String _convertToEmbedUrl(String url) {
    if (url.contains("youtube.com/watch?v=")) {
      // https://www.youtube.com/watch?v=ID -> https://www.youtube.com/embed/ID
      return url.replaceFirst("watch?v=", "embed/");
    } else if (url.contains("youtu.be/")) {
      // https://youtu.be/ID -> https://www.youtube.com/embed/ID
      return url.replaceFirst("youtu.be/", "www.youtube.com/embed/");
    }
    return url; // যদি অলরেডি এমবেড লিঙ্ক হয়
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Recipe Video")),
      body: WebViewWidget(controller: controller),
    );
  }
}