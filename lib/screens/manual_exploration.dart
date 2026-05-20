import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter/services.dart';

class ManualExplorationScreen extends StatefulWidget {
  const ManualExplorationScreen({super.key});

  @override
  State<ManualExplorationScreen> createState() =>
      _ManualExplorationScreenState();
}

class _ManualExplorationScreenState extends State<ManualExplorationScreen> {
  late VideoPlayerController controller;

  bool isFullscreen = false;

  @override
  void initState() {
    super.initState();

    controller = VideoPlayerController.asset(
        'assets/videos/autoexploracion.mp4',
      )
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    controller.dispose();

    // REGRESAR ORIENTACIÓN NORMAL
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    super.dispose();
  }

  void togglePlayPause() {
    setState(() {
      controller.value.isPlaying ? controller.pause() : controller.play();
    });
  }

  // FULLSCREEN

  void toggleFullscreen() async {
    if (!isFullscreen) {
      // OCULTAR BARRAS
      await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

      // HORIZONTAL
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    } else {
      // RESTAURAR
      await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);
    }

    setState(() {
      isFullscreen = !isFullscreen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFE6EC),

      appBar:
          isFullscreen
              ? null
              : AppBar(
                title: const Text('Tutorial de Autoexploración'),

                backgroundColor: Colors.pink[300],

                centerTitle: true,
              ),

      // REEMPLAZA TU BODY ACTUAL POR ESTE
      body:
          controller.value.isInitialized
              ? SingleChildScrollView(
                child: Column(
                  children: [
                    // VIDEO
                    GestureDetector(
                      onTap: togglePlayPause,

                      child: Stack(
                        alignment: Alignment.center,

                        children: [
                          AspectRatio(
                            aspectRatio: controller.value.aspectRatio,

                            child: VideoPlayer(controller),
                          ),

                          // PLAY
                          AnimatedOpacity(
                            opacity: controller.value.isPlaying ? 0 : 1,

                            duration: const Duration(milliseconds: 300),

                            child: Container(
                              padding: const EdgeInsets.all(18),

                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.4),

                                shape: BoxShape.circle,
                              ),

                              child: const Icon(
                                Icons.play_arrow,
                                color: Colors.white,
                                size: 55,
                              ),
                            ),
                          ),

                          // FULLSCREEN
                          Positioned(
                            top: 20,
                            right: 20,

                            child: IconButton(
                              onPressed: toggleFullscreen,

                              icon: Icon(
                                isFullscreen
                                    ? Icons.fullscreen_exit
                                    : Icons.fullscreen,

                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                          ),

                          // PROGRESS BAR
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,

                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),

                              color: Colors.black.withOpacity(0.4),

                              child: VideoProgressIndicator(
                                controller,

                                allowScrubbing: true,

                                colors: VideoProgressColors(
                                  playedColor: Colors.pink,
                                  bufferedColor: Colors.white54,
                                  backgroundColor: Colors.grey,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // SOLO MOSTRAR TIPS SI NO ESTÁ EN FULLSCREEN
                    if (!isFullscreen) ...[
                      const SizedBox(height: 30),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              'Consejos importantes',

                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.pink.shade700,
                              ),
                            ),

                            const SizedBox(height: 20),

                            buildTipCard(
                              Icons.calendar_month,
                              'Realiza una autoexploración una vez al mes.',
                            ),

                            buildTipCard(
                              Icons.access_time,
                              'El mejor momento es entre 7 y 10 días después del periodo menstrual.',
                            ),

                            buildTipCard(
                              Icons.favorite,
                              'Conoce la forma y textura habitual de tus senos para identificar cambios.',
                            ),

                            buildTipCard(
                              Icons.warning_amber,
                              'Consulta a un médico si detectas bultos, secreciones o cambios persistentes.',
                            ),

                            buildTipCard(
                              Icons.shower,
                              'La exploración durante la ducha facilita detectar irregularidades.',
                            ),

                            const SizedBox(height: 40),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              )
              : const Center(child: CircularProgressIndicator()),
    );
  }
}

Widget buildTipCard(IconData icon, String text) {
  return Container(
    margin: const EdgeInsets.only(bottom: 15),

    padding: const EdgeInsets.all(18),

    decoration: BoxDecoration(
      color: Colors.white,

      borderRadius: BorderRadius.circular(22),

      boxShadow: [
        BoxShadow(
          color: Colors.pink.shade100,
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),

    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Container(
          padding: const EdgeInsets.all(10),

          decoration: BoxDecoration(
            color: Colors.pink.shade100,
            shape: BoxShape.circle,
          ),

          child: Icon(icon, color: Colors.pink),
        ),

        const SizedBox(width: 15),

        Expanded(
          child: Text(text, style: const TextStyle(fontSize: 15, height: 1.4)),
        ),
      ],
    ),
  );
}
