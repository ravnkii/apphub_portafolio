import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const AppHubPortafolio());
}

class AppHubPortafolio extends StatelessWidget {
  const AppHubPortafolio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AppHub Portafolio',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      initialRoute: '/',
      routes: {
        '/': (context) => const HubScreen(),
        '/practicas': (context) => const PracticasScreen(),
        '/proyecto': (context) => const ProyectoScreen(),
        '/ajustes': (context) => const AjustesScreen(),
        '/p1': (context) => const Practica1(),
        '/p2': (context) => const Practica2(),
        '/p3': (context) => const Practica3(),
        '/p4': (context) => const Practica4(),
      },
    );
  }
}

class HubScreen extends StatelessWidget {
  const HubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hub Principal')),
      drawer: const AppDrawer(),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        children: [
          _HubCard(
            title: "Prácticas",
            icon: Icons.school,
            route: '/practicas',
          ),
          _HubCard(
            title: "Proyecto",
            icon: Icons.build,
            route: '/proyecto',
          ),
          _HubCard(
            title: "Ajustes",
            icon: Icons.settings,
            route: '/ajustes',
          ),
        ],
      ),
    );
  }
}

class _HubCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String route;

  const _HubCard({required this.title, required this.icon, required this.route});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, route),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 48),
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text("Menú de navegación",
                style: TextStyle(color: Colors.white, fontSize: 18)),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Inicio"),
            onTap: () => Navigator.pushNamed(context, '/'),
          ),
          ListTile(
            leading: const Icon(Icons.school),
            title: const Text("Prácticas"),
            onTap: () => Navigator.pushNamed(context, '/practicas'),
          ),
          ListTile(
            leading: const Icon(Icons.build),
            title: const Text("Proyecto"),
            onTap: () => Navigator.pushNamed(context, '/proyecto'),
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Ajustes"),
            onTap: () => Navigator.pushNamed(context, '/ajustes'),
          ),
        ],
      ),
    );
  }
}

// Pantallas placeholder para prácticas
class PracticasScreen extends StatelessWidget {
  const PracticasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Índice de Prácticas")),
      drawer: const AppDrawer(),
      body: ListView(
        children: [
          ListTile(
            title: const Text("Práctica 1 - Hola Mundo"),
            onTap: () => Navigator.pushNamed(context, '/p1'),
          ),
          ListTile(
            title: const Text("Práctica 2 - Disparadores"),
            onTap: () => Navigator.pushNamed(context, '/p2'),
          ),
          ListTile(
            title: const Text("Práctica 3 - Navegación"),
            onTap: () => Navigator.pushNamed(context, '/p3'),
          ),
          ListTile(
            title: const Text("Práctica 4 - Formulario"),
            onTap: () => Navigator.pushNamed(context, '/p4'),
          ),
        ],
      ),
    );
  }
}

// Placeholder screens
class Practica1 extends StatelessWidget {
  const Practica1({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text("Hola Mundo")));
}

class Practica2 extends StatelessWidget {
  const Practica2({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text("Botón de disparo")));
}

class Practica3 extends StatelessWidget {
  const Practica3({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text("Navegación entre vistas")));
}

class Practica4 extends StatelessWidget {
  const Practica4({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text("Formulario con validación")));
}

// Proyecto principal
class ProyectoScreen extends StatelessWidget {
  const ProyectoScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Proyecto - Kit Offline")),
      drawer: const AppDrawer(),
      body: const Center(
        child: Text("Aquí irán los 4 módulos (Notas, IMC, Galería, Par/Impar)"),
      ),
    );
  }
}

// Ajustes
class AjustesScreen extends StatelessWidget {
  const AjustesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ajustes")),
      drawer: const AppDrawer(),
      body: const Center(child: Text("Opciones de tema y acerca de")),
    );
  }
}
