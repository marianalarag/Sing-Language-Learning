// screens/home_screen.dart
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  List<Map<String, dynamic>> _lessons = [
    {
      'id': 'lesson1',
      'title': 'Alfabeto',
      'description': 'Aprende las letras del alfabeto en lenguaje de señas',
      'progress': 75.0,
      'icon': '🔤',
    },
    {
      'id': 'lesson2',
      'title': 'Números',
      'description': 'Cuenta del 1 al 10 con las manos',
      'progress': 50.0,
      'icon': '🔢',
    },
    {
      'id': 'lesson3',
      'title': 'Saludos',
      'description': 'Saluda y despídete correctamente',
      'progress': 100.0,
      'icon': '👋',
    },
    {
      'id': 'lesson4',
      'title': 'Familia',
      'description': 'Palabras relacionadas con la familia',
      'progress': 25.0,
      'icon': '👨‍👩‍👧‍👦',
    },
  ];

  bool _isLoading = false;
  int _selectedIndex = 0;
  late AnimationController _animController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
  }

  Future<void> _onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 800));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('✅ Lista actualizada')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 200,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: const Text('Sign Language'),
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).colorScheme.primary,
                        Theme.of(context).colorScheme.secondary,
                      ],
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.waving_hand,
                      size: 80,
                      color: Colors.white.withOpacity(0.3),
                    ),
                  ),
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.settings),
                  onPressed: () => Navigator.pushNamed(context, '/cupertino-demo'),
                ),
              ],
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: _buildWelcomeCard(),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) => _buildLessonCard(_lessons[index], index),
                childCount: _lessons.length,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() => _selectedIndex = index);
          if (index == 1) Navigator.pushNamed(context, '/lessons');
          if (index == 2) Navigator.pushNamed(context, '/practice');
          if (index == 3) Navigator.pushNamed(context, '/profile');
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Lecciones'),
          BottomNavigationBarItem(icon: Icon(Icons.play_circle), label: 'Práctica'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.blue, Colors.purple]),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: const [
          Expanded(
            child: Text(
              '¡Bienvenido!\nContinúa aprendiendo lenguaje de señas',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
          Icon(Icons.sign_language, size: 60, color: Colors.white70),
        ],
      ),
    );
  }

  Widget _buildLessonCard(Map<String, dynamic> lesson, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Dismissible(
        key: Key(lesson['id']),
        direction: DismissDirection.startToEnd,
        background: Container(
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.only(left: 20),
          child: const Icon(Icons.delete, color: Colors.white, size: 30),
        ),
        onDismissed: (direction) {
          setState(() => _lessons.removeAt(index));

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${lesson['title']} eliminada')),
          );
        },
        child: GestureDetector(
          onDoubleTap: () => _showQuickInfo(lesson),
          onLongPress: () => _showOptionsMenu(lesson),
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: _buildLessonContainer(lesson),
          ),
        ),
      ),
    );
  }

  Widget _buildLessonContainer(Map<String, dynamic> lesson) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Text(lesson['icon'], style: const TextStyle(fontSize: 40)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(lesson['title'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(lesson['description']),
                const SizedBox(height: 8),
                LinearProgressIndicator(value: lesson['progress'] / 100),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showQuickInfo(Map<String, dynamic> lesson) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("${lesson['icon']}  ${lesson['title']}"),
        content: Text('Progreso: ${lesson['progress'].toInt()}%\n\n${lesson['description']}'),
      ),
    );
  }

  void _showOptionsMenu(Map<String, dynamic> lesson) {
    showModalBottomSheet(
      context: context,
      builder: (context) => ListTile(
        leading: const Icon(Icons.restart_alt),
        title: const Text('Reiniciar progreso'),
        onTap: () {
          Navigator.pop(context);
          setState(() => lesson['progress'] = 0.0);
        },
      ),
    );
  }
}
