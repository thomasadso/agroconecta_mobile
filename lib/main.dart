import 'package:flutter/material.dart';

void main() {
  runApp(const AgroConectaApp());
}

class AgroConectaApp extends StatelessWidget {
  const AgroConectaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AgroConecta',
      theme: ThemeData(primarySwatch: Colors.green), // Tema agrícola
      home: const LoginScreen(),
    );
  }
}

// --- PANTALLA 1: LOGIN (Lector de Entradas & Assets) ---
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Requisito: TextEditingController
  final TextEditingController _userController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Requisito: Assets (Asegúrate de tener logo.png en carpeta assets)
            // Si no carga, usa un Icono como respaldo
            Image.asset('assets/logo.png', height: 100, errorBuilder: (context, error, stackTrace) {
               return const Icon(Icons.agriculture, size: 100, color: Colors.green);
            }),
            const SizedBox(height: 20),
            const Text("Bienvenido a AgroConecta", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            // Requisito: TextField
            TextField(
              controller: _userController,
              decoration: const InputDecoration(
                labelText: "Usuario",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Requisito: Navegación (Ruta Anónima)
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProductListScreen()),
                );
              },
              child: const Text("Ingresar"),
            )
          ],
        ),
      ),
    );
  }
}

// --- PANTALLA 2: LISTA DE PRODUCTOS (Generador de Listas & Layouts) ---
class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  final List<String> productos = const ["Tomate", "Papa", "Yuca", "Cebolla", "Zanahoria"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Productos Disponibles")),
      // Requisito: ListView.builder
      body: ListView.builder(
        itemCount: productos.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: InkWell(
                onTap: () {
                   Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DetailScreen(producto: productos[index])),
                  );
                },
                // Requisito: Row
                child: Row(
                  children: [
                    const Icon(Icons.eco, color: Colors.green, size: 40),
                    const SizedBox(width: 10),
                    // Requisito: Expanded (Ocupa el espacio restante)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(productos[index], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const Text("Fresco del campo"),
                        ],
                      ),
                    ),
                    // Requisito: Flexible (Se adapta sin romperse)
                    const Flexible(
                      child: Text("\$2.000", style: TextStyle(color: Colors.green)),
                    )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// --- PANTALLA 3: DETALLE (Decorador Container) ---
class DetailScreen extends StatelessWidget {
  final String producto;
  const DetailScreen({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(producto)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Requisito: Container (Propiedades Avanzadas)
            Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: const Offset(0, 3),
                  ),
                ],
                gradient: const LinearGradient(
                  colors: [Colors.greenAccent, Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.shopping_basket, size: 80, color: Colors.green),
                  Text(producto, style: const TextStyle(fontSize: 30)),
                  const SizedBox(height: 10),
                  const Text("Disponible para entrega inmediata"),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Volver"),
            )
          ],
        ),
      ),
    );
  }
}