import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:video_player/video_player.dart';

@RoutePage()
class SpeechToSignPage extends StatefulWidget {
  const SpeechToSignPage({super.key});

  @override
  State<SpeechToSignPage> createState() => _SpeechToSignPageState();
}

class _SpeechToSignPageState extends State<SpeechToSignPage> {
  late stt.SpeechToText _speech;
  bool _available = false;
  bool _listening = false;

  String _lastWords = '';
  List<String> _words = []; // words to show
  Timer? _carouselTimer;

  final PageController _pageController = PageController();

  // Map words -> video asset paths
  final Map<String, String> videoAssets = {
    'abduct': 'assets/signs_videos/abduct.mp4',
    'abide_by': 'assets/signs_videos/abide_by.mp4',
    'accept': 'assets/signs_videos/accept.mp4',
    'accompany': 'assets/signs_videos/accompany.mp4',
    'accomplish': 'assets/signs_videos/accomplish.mp4',
    'acquire': 'assets/signs_videos/acquire.mp4',
  };

  final String fallbackVideo = 'assets/signs_videos/no_sign.mp4';

  // video controllers list
  List<VideoPlayerController> _controllers = [];

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
    _initSpeech();
  }

  @override
  void dispose() {
    _carouselTimer?.cancel();
    for (var controller in _controllers) {
      controller.dispose();
    }
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _initSpeech() async {
    final available = await _speech.initialize(
      onStatus: (_) {},
      onError: (_) {},
    );
    setState(() => _available = available);
  }

  /// Initialize video controllers for list of words
  Future<void> _loadVideosForWords(List<String> words) async {
    // dispose old controllers
    for (var c in _controllers) {
      c.dispose();
    }

    _controllers = [];

    for (var word in words) {
      final videoPath = videoAssets[word] ?? fallbackVideo;

      final controller = VideoPlayerController.asset(videoPath);
      await controller.initialize();
      controller.setLooping(true);
      _controllers.add(controller);
    }

    setState(() {});

    // start playing first video
    if (_controllers.isNotEmpty) {
      _controllers[0].play();
    }
  }

  /// Auto-switch between videos every 2 seconds
  void _startCarouselTimer() {
    _carouselTimer?.cancel();

    if (_controllers.isEmpty) return;

    int page = 0;

    _pageController.jumpToPage(0);

    _carouselTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      // stop old video
      _controllers[page].pause();

      page++;
      if (page >= _controllers.length) page = 0;

      // play next video
      _controllers[page].play();

      _pageController.animateToPage(
        page,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  void _startListening() async {
    if (!_available) {
      await _initSpeech();
      if (!_available) return;
    }

    setState(() {
      _listening = true;
      _lastWords = "Listening...";
    });

    await _speech.listen(
      onResult: (result) async {
        final recognized = result.recognizedWords;
        setState(() => _lastWords = recognized);

        final cleanedWords = recognized
            .toLowerCase()
            .replaceAll(RegExp(r'[^\w\s]'), ' ')
            .split(RegExp(r'\s+'))
            .where((w) => w.isNotEmpty)
            .toList();

        if (cleanedWords.isEmpty) return;

        _words = cleanedWords;

        await _loadVideosForWords(_words);

        _startCarouselTimer();
      },
    );
  }

  void _stopListening() {
    _speech.stop();
    setState(() => _listening = false);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF0B0B0D) : const Color(0xFFF8F8F8);
    final card = isDark ? const Color(0xFF1B1B1D) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black87;
    final subText = isDark ? Colors.white70 : Colors.black54;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        title: const Text("Speech → GSL"),
        backgroundColor: bg,
        foregroundColor: textColor,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 8),

          /// Recognized speech display
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: card,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Recognized Speech",
                    style: TextStyle(color: subText, fontSize: 14),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _lastWords.isEmpty ? "Say something..." : _lastWords,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 18),

          /// VIDEO CAROUSEL
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: card,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: _controllers.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.pan_tool_alt, size: 64, color: subText),
                            const SizedBox(height: 8),
                            Text(
                              "No signs to display",
                              style: TextStyle(color: subText),
                            ),
                          ],
                        ),
                      )
                    : PageView.builder(
                        controller: _pageController,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _controllers.length,
                        itemBuilder: (context, index) {
                          final controller = _controllers[index];

                          return Column(
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: AspectRatio(
                                    aspectRatio: controller.value.aspectRatio,
                                    child: VideoPlayer(controller),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                _words[index],
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          /// Listen / Stop + Clear
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// Clear
                ElevatedButton.icon(
                  onPressed: () {
                    _carouselTimer?.cancel();
                    for (var c in _controllers) c.pause();
                    setState(() {
                      _words = [];
                      _lastWords = '';
                      _controllers = [];
                    });
                  },
                  icon: const Icon(Icons.clear),
                  label: const Text("Clear"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade700,
                    minimumSize: const Size(120, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                /// Listen / Stop toggle
                GestureDetector(
                  onTap: () =>
                      _listening ? _stopListening() : _startListening(),
                  child: Container(
                    height: 64,
                    width: 140,
                    decoration: BoxDecoration(
                      color: _listening
                          ? Colors.redAccent
                          : const Color(0xFF0A84FF),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _listening ? Icons.mic_off : Icons.mic,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          _listening ? "Stop" : "Listen",
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
