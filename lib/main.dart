import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'La Casita de Papel',
      theme: ThemeData(primarySwatch: Colors.red),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- 1. AppBar Rojo con Título e Iconos ---
      appBar: AppBar(
        backgroundColor: Colors.red,
        centerTitle: true,
        title: const Text("La Casita de Papel"),
        actions: const [
          Icon(Icons.list),
          SizedBox(width: 15),
          Icon(Icons.person),
          SizedBox(width: 15),
        ],
      ),

      // --- 2. Body con Columna y Contenedores ---
      body: Column( // columnas
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(
              height:
                  50), 
          Center(child: _buildCounterCard("0", "Usuarios")),
          const SizedBox(height: 20),
          Center(child: _buildCounterCard("9", "Productos")),
        ],
      ),
      // --- 3. BottomNavigationBar ---
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Colors.red, 
        unselectedItemColor: Colors.blueGrey, 
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag), label: 'Producto'),
          BottomNavigationBarItem(
              icon: Icon(Icons.contact_mail), label: 'Contacto'),
        ],
      ),
    );
  }

  Widget _buildCounterCard(String count, String label) {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.red, width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: <Widget>[
          Text(
            count,
            style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 18, color: Colors.red),
          ),
        ],
      ),
    );
  }
}