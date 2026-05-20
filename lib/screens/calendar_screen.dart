import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime today = DateTime.now();

  Set<String> registeredDays = {};

  List<String> weekdays = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

  String formatDate(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

  // VARIABLES SÍNTOMAS

  String? texturaSeleccionada;
  String? sensibilidadSeleccionada;
  String? colorSeleccionado;

  final TextEditingController sintomasExtraController = TextEditingController();

  final List<String> texturas = ['Lisa', 'Rugosa', 'Con bultos', 'Inflamada'];

  final List<String> sensibilidad = [
    'Sin dolor',
    'Dolor leve',
    'Dolor moderado',
    'Dolor intenso',
  ];

  final List<String> coloracion = [
    'Normal',
    'Enrojecimiento',
    'Moretones',
    'Oscurecimiento',
  ];

  void registerToday() {
    setState(() {
      registeredDays.add(formatDate(today));
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('¡Exploración registrada exitosamente!')),
    );
  }

  // MINI CALENDARIO

  Widget buildMiniCalendar() {
    DateTime startDate = today.subtract(Duration(days: today.weekday % 7));

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,

      children: List.generate(7, (index) {
        DateTime day = startDate.add(Duration(days: index));

        String formatted = formatDate(day);

        bool isToday = formatDate(day) == formatDate(today);

        bool isRegistered = registeredDays.contains(formatted);

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),

          child: Column(
            children: [
              Text(
                weekdays[index],

                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 4),

              Container(
                width: 36,
                height: 36,

                decoration: BoxDecoration(
                  color:
                      isRegistered
                          ? Colors.pinkAccent
                          : (isToday ? Colors.teal : Colors.grey[200]),

                  shape: BoxShape.circle,
                ),

                alignment: Alignment.center,

                child: Text(
                  '${day.day}',

                  style: TextStyle(
                    color:
                        isRegistered || isToday ? Colors.white : Colors.black,

                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  // CALENDARIO GRANDE

  void openFullCalendar() {
    showDialog(
      context: context,

      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),

          child: Padding(
            padding: const EdgeInsets.all(20),

            child: CalendarDatePicker(
              initialDate: today,
              firstDate: DateTime(2024),
              lastDate: DateTime(2030),

              onDateChanged: (date) {
                setState(() {
                  today = date;
                });
              },
            ),
          ),
        );
      },
    );
  }

  Widget buildDropdown({
    required String title,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),

      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,

          hint: Text(title),

          isExpanded: true,

          items:
              items.map((item) {
                return DropdownMenuItem(value: item, child: Text(item));
              }).toList(),

          onChanged: onChanged,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFE6EC),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),

            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    const Text(
                      'Tu calendario',

                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    IconButton(
                      onPressed: openFullCalendar,

                      icon: const Icon(
                        Icons.calendar_month,
                        size: 30,
                        color: Colors.pink,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                buildMiniCalendar(),

                const SizedBox(height: 35),

                // TUTORIAL AUTOEXPLORACIÓN
                Container(
                  padding: const EdgeInsets.all(18),

                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.pink.shade300, Colors.pink.shade200],
                    ),

                    borderRadius: BorderRadius.circular(25),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.pink.shade100,
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),

                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(14),

                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),

                          shape: BoxShape.circle,
                        ),

                        child: const Icon(
                          Icons.volunteer_activism,
                          color: Colors.white,
                          size: 35,
                        ),
                      ),

                      const SizedBox(width: 18),

                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              'Tutorial de Autoexploración',

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 4),

                            Text(
                              'Aprende cómo realizar correctamente tu revisión mamaria.',

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/manual');
                        },

                        icon: const Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 35),

                // ÚLTIMA REVISIÓN
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.symmetric(
                    vertical: 25,
                    horizontal: 20,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(30),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.pink.shade100,
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Column(
                    children: [
                      Icon(
                        Icons.history,
                        size: 40,
                        color: Colors.pink.shade300,
                      ),

                      const SizedBox(height: 12),

                      Text(
                        'Última revisión',

                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Hace 5 días',

                        style: TextStyle(
                          color: Colors.pink.shade700,
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Mantener revisiones frecuentes ayuda a detectar anomalías tempranamente.',

                        textAlign: TextAlign.center,

                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 35),

                // REGISTRO DE SÍNTOMAS
                Align(
                  alignment: Alignment.centerLeft,

                  child: Text(
                    'Registro de síntomas',

                    style: TextStyle(
                      color: Colors.pink.shade700,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                buildDropdown(
                  title: 'Textura',

                  value: texturaSeleccionada,

                  items: texturas,

                  onChanged: (value) {
                    setState(() {
                      texturaSeleccionada = value;
                    });
                  },
                ),

                const SizedBox(height: 15),

                buildDropdown(
                  title: 'Sensibilidad',

                  value: sensibilidadSeleccionada,

                  items: sensibilidad,

                  onChanged: (value) {
                    setState(() {
                      sensibilidadSeleccionada = value;
                    });
                  },
                ),

                const SizedBox(height: 15),

                buildDropdown(
                  title: 'Coloración',

                  value: colorSeleccionado,

                  items: coloracion,

                  onChanged: (value) {
                    setState(() {
                      colorSeleccionado = value;
                    });
                  },
                ),

                const SizedBox(height: 20),

                // TEXTO EXTRA
                TextField(
                  controller: sintomasExtraController,

                  maxLines: 4,

                  decoration: InputDecoration(
                    hintText: 'Describe síntomas adicionales...',

                    filled: true,
                    fillColor: Colors.white,

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),

                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // BOTÓN REGISTRAR
                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton.icon(
                    onPressed: registerToday,

                    icon: const Icon(Icons.check_circle),

                    label: const Text(
                      'Registrar Exploración',

                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink,

                      foregroundColor: Colors.white,

                      padding: const EdgeInsets.symmetric(vertical: 18),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),

                      elevation: 4,
                    ),
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
