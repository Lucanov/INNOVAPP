import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class AjustesPrincipalScreen extends StatefulWidget {
  const AjustesPrincipalScreen({super.key});

  @override
  State<AjustesPrincipalScreen> createState() => _AjustesPrincipalScreenState();
}

class _AjustesPrincipalScreenState extends State<AjustesPrincipalScreen> {
  final database = FirebaseDatabase.instance.ref();

  Map<dynamic, dynamic>? usuario;

  bool cargando = true;

  @override
  void initState() {
    super.initState();

    cargarUsuario();
  }

  Future<void> cargarUsuario() async {
    try {
      final snapshot = await database.child('usuarios').get();

      if (snapshot.exists) {
        final data = snapshot.value as Map<dynamic, dynamic>;

        // TOMAR EL PRIMER USUARIO

        final primerUsuario = data.values.first;

        setState(() {
          usuario = primerUsuario;
          cargando = false;
        });
      } else {
        setState(() {
          cargando = false;
        });
      }
    } catch (e) {
      setState(() {
        cargando = false;
      });
    }
  }

  Widget buildMenuButton({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(24),

          boxShadow: [
            BoxShadow(
              color: Colors.pink.shade100,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Container(
              padding: const EdgeInsets.all(14),

              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                shape: BoxShape.circle,
              ),

              child: Icon(icon, color: color, size: 32),
            ),

            const SizedBox(height: 15),

            Text(
              title,

              textAlign: TextAlign.center,

              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFE6EC),

      appBar: AppBar(
        title: const Text('Mi Perfil'),

        backgroundColor: Colors.pink[300],

        centerTitle: true,
        elevation: 0,
      ),

      body:
          cargando
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [
                    // TARJETA PERFIL
                    Container(
                      width: double.infinity,

                      padding: const EdgeInsets.all(24),

                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.pink.shade300, Colors.pink.shade200],
                        ),

                        borderRadius: BorderRadius.circular(30),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.pink.shade100,
                            blurRadius: 15,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),

                      child: Column(
                        children: [
                          Text(
                            usuario?['nombre'] ?? 'Usuario',

                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            usuario?['correo'] ?? '',

                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 18),

                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            alignment: WrapAlignment.center,

                            children: [
                              infoChip('Edad', usuario?['edad'] ?? '-'),

                              infoChip('Peso', '${usuario?['peso'] ?? '-'} kg'),

                              infoChip(
                                'Estatura',
                                '${usuario?['estatura'] ?? '-'} cm',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    Align(
                      alignment: Alignment.centerLeft,

                      child: Text(
                        'Herramientas',

                        style: TextStyle(
                          color: Colors.pink.shade700,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // BOTONES
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),

                      crossAxisCount: 2,
                      crossAxisSpacing: 18,
                      mainAxisSpacing: 18,
                      childAspectRatio: 1,
                      children: [
                        buildMenuButton(
                          icon: Icons.description_outlined,

                          title: 'Informes',

                          color: Colors.pink,

                          onTap: () {
                            Navigator.pushNamed(context, '/informes');
                          },
                        ),

                        buildMenuButton(
                          icon: Icons.notifications_active,

                          title: 'Recordatorios',

                          color: Colors.orange,

                          onTap: () {
                            Navigator.pushNamed(context, '/recordatorios');
                          },
                        ),

                        buildMenuButton(
                          icon: Icons.support_agent,

                          title: 'Necesita Ayuda',

                          color: Colors.teal,

                          onTap: () {
                            Navigator.pushNamed(context, '/ayuda');
                          },
                        ),

                        buildMenuButton(
                          icon: Icons.play_circle_fill,

                          title: 'Tutoriales',

                          color: Colors.redAccent,

                          onTap: () {
                            Navigator.pushNamed(context, '/tutoriales');
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
    );
  }

  Widget infoChip(String titulo, String valor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),

      decoration: BoxDecoration(
        color: Colors.white24,

        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [
          Text(
            titulo,

            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),

          const SizedBox(height: 4),

          Text(
            valor,

            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
