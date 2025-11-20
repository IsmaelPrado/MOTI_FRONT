import 'package:flutter/material.dart';
import 'package:moti/views/exercise_page.dart';
import 'package:moti/views/relax_music_page.dart';
import '../data/repositories/habit_repository.dart';
import '../data/models/habit_model.dart';
import 'habit_form_page.dart';
import 'profile_page.dart';
import 'package:intl/intl.dart'; // Para formatear la fecha

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HabitRepository _repo = HabitRepository();
  List<Habit> habits = [];
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadHabits();
  }

  Future<void> _loadHabits() async {
  await Future.delayed(const Duration(milliseconds: 500)); // simulación de carga

  final dummyHabits = [
    Habit(
      id: 1,
      name: "Leer 20 minutos",
      description: "Leer algo cada día",
      completed: false,
      frequency: "daily",
      streak: 3,
      lastCompleted: "2025-01-01T10:00:00Z",
      userId: 1,
    ),
    Habit(
      id: 2,
      name: "Hacer ejercicio",
      description: "30 minutos de ejercicio",
      completed: true,
      frequency: "daily",
      streak: 7,
      lastCompleted: "2025-01-02T08:30:00Z",
      userId: 1,
    ),
    Habit(
      id: 3,
      name: "Beber agua",
      description: "Tomar mínimo 2L al día",
      completed: false,
      frequency: "custom",
      streak: 1,
      lastCompleted: "2025-01-03T14:00:00Z",
      userId: 1,
    ),
  ];

  setState(() => habits = dummyHabits);
}


  void _goToAddHabit() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const HabitFormPage()),
    );
    _loadHabits();
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return "—";
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('dd/MM/yyyy').format(date);
    } catch (_) {
      return dateStr;
    }
  }

  Widget _buildHabitCard(Habit h) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.orange.shade100,
              child: const Icon(Icons.local_fire_department,
                  color: Colors.deepOrange),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    h.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  if (h.description != null && h.description!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        h.description!,
                        style:
                            const TextStyle(color: Colors.black54, fontSize: 14),
                      ),
                    ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.repeat,
                          size: 16, color: Colors.deepOrange),
                      const SizedBox(width: 5),
                      Text("Frecuencia: ${h.frequency}"),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.local_fire_department,
                          size: 16, color: Colors.redAccent),
                      const SizedBox(width: 5),
                      Text("Racha: ${h.streak} días"),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today,
                          size: 16, color: Colors.blueGrey),
                      const SizedBox(width: 5),
                      Text("Último: ${_formatDate(h.lastCompleted)}"),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon:
                      const Icon(Icons.delete_outline, color: Colors.redAccent),
                  onPressed: () async {
                    await _repo.deleteHabit(h.id!);
                    _loadHabits();
                  },
                ),
                Icon(
                  h.completed
                      ? Icons.check_circle
                      : Icons.radio_button_unchecked,
                  color: h.completed ? Colors.green : Colors.grey,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeBody() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFF7043), Color(0xFFFFA726)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // 🔹 Encabezado fijo
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "🔥 Tus hábitos",
                    style: TextStyle(
                      fontSize: 26,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Icon(Icons.notifications_none, color: Colors.white, size: 28),
                ],
              ),
            ),

            // 🔹 Lista con scroll
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                  child: habits.isEmpty
                      ? const Center(
                          child: Text(
                            "Aún no tienes hábitos agregados 😅",
                            style: TextStyle(
                                fontSize: 16, color: Colors.black54),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.only(bottom: 80),
                          itemCount: habits.length,
                          itemBuilder: (context, i) =>
                              _buildHabitCard(habits[i]),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileBody() => const ProfilePage();

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildHomeBody(),
      const RelaxMusicPage(),
      const ExercisePage(),
      _buildProfileBody(),
      const Center(
        child: Text(
          "Configuración (próximamente)",
          style: TextStyle(fontSize: 18, color: Colors.black54),
        ),
      ),
    ];

    return Scaffold(
      resizeToAvoidBottomInset:
          true, // 🔹 evita overflow cuando aparece el teclado
      body: pages[_selectedIndex],
      floatingActionButton: _selectedIndex == 0
          ? Padding(
              padding:
                  const EdgeInsets.only(bottom: 10), // 🔹 separa del borde
              child: FloatingActionButton(
                onPressed: _goToAddHabit,
                backgroundColor: Colors.deepOrange,
                child: const Icon(Icons.add, color: Colors.white),
              ),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Inicio"),
          BottomNavigationBarItem(icon: Icon(Icons.music_note), label: "Musica"),
          BottomNavigationBarItem(icon: Icon(Icons.fitness_center), label: "Ejercicio"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Perfil"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Más"),
        ],
      ),
    );
  }
}
