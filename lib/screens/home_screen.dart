import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'conexion_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _launchURL() async {
    final Uri url = Uri.parse('https://www.imss.gob.mx/cita-medica');

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw 'No se pudo abrir $url';
    }
  }

  void _iniciarExploracion(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ConexionScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDECEC),

      appBar: AppBar(
        title: const Text('INNOVAPP'),
        backgroundColor: const Color(0xFFD81B60),
        centerTitle: true,
        elevation: 0,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ================= INSTRUCCIÓN CLARA =================
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.pink.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.pink.shade200),
                ),
                child: Text(
                  'Toca el botón para iniciar tu autoexploración',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.pink.shade800,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // ================= BOTÓN PRINCIPAL (CLARÍSIMO) =================
              Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(22),
                  onTap: () => _iniciarExploracion(context),

                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 20),

                    decoration: BoxDecoration(
                      color: const Color(0xFFD81B60),
                      borderRadius: BorderRadius.circular(22),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.pink.shade300.withOpacity(0.6),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Column(
                      children: const [
                        Icon(
                          Icons.health_and_safety,
                          size: 60,
                          color: Colors.white,
                        ),

                        SizedBox(height: 10),

                        Text(
                          'INICIAR AUTOEXPLORACIÓN',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),

                        SizedBox(height: 6),

                        Text(
                          'Pulsa aquí para comenzar',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // ================= BOTÓN SECUNDARIO =================
              ElevatedButton.icon(
                onPressed: _launchURL,
                icon: const Icon(Icons.calendar_today_outlined),
                label: const Text('Agendar cita al seguro'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink.shade300,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 20,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),

              const SizedBox(height: 35),

              Text(
                'La detección temprana salva vidas',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.pink.shade700,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
