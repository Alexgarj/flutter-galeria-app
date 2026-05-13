import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
      ),

      home: const Inicio(),
    );
  }
}

class Inicio extends StatefulWidget {
  const Inicio({super.key});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  final TextEditingController buscador = TextEditingController();

  Uint8List? imagenLocal;

  BoxFit tipoFit = BoxFit.cover;

  bool toggleImagen = false;

  String imagenInternet = "https://loremflickr.com/900/900/cyberpunk";

  List<String> historialOnline = [];

  List<Uint8List> historialLocal = [];

  Future<void> seleccionarImagen() async {
    final picker = ImagePicker();

    final XFile? imagen = await picker.pickImage(source: ImageSource.gallery);

    if (imagen != null) {
      final bytes = await imagen.readAsBytes();

      setState(() {
        imagenLocal = bytes;

        historialLocal.add(bytes);
      });
    }
  }

  void buscarImagen() {
    if (buscador.text.isEmpty) {
      return;
    }

    setState(() {
      imagenInternet = "https://loremflickr.com/900/900/${buscador.text}";

      historialOnline.add(imagenInternet);
    });
  }

  void cambiarFit(BoxFit fit) {
    setState(() {
      tipoFit = fit;
    });
  }

  void intercambiarImagen() {
    setState(() {
      toggleImagen = !toggleImagen;

      if (toggleImagen) {
        imagenInternet = "https://loremflickr.com/900/900/anime";
      } else {
        imagenInternet = "https://loremflickr.com/900/900/cyberpunk";
      }

      historialOnline.add(imagenInternet);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          "VisionFlow",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "Descubre",
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            const Text(
              "Busca imágenes modernas online",
              style: TextStyle(color: Colors.white70, fontSize: 15),
            ),

            const SizedBox(height: 25),

            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),

                borderRadius: BorderRadius.circular(20),
              ),

              child: TextField(
                controller: buscador,

                decoration: InputDecoration(
                  border: InputBorder.none,

                  hintText: "Buscar imágenes...",

                  hintStyle: TextStyle(color: Colors.grey.shade500),

                  prefixIcon: const Icon(Icons.search, color: Colors.white70),

                  suffixIcon: IconButton(
                    onPressed: buscarImagen,

                    icon: const Icon(Icons.send, color: Colors.pinkAccent),
                  ),

                  contentPadding: const EdgeInsets.symmetric(vertical: 20),
                ),

                onSubmitted: (_) {
                  buscarImagen();
                },
              ),
            ),

            const SizedBox(height: 30),

            ClipRRect(
              borderRadius: BorderRadius.circular(30),

              child: Container(
                width: double.infinity,
                height: 420,
                color: Colors.black,

                child: Image.network(
                  imagenInternet,

                  fit: tipoFit,

                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    }

                    return const Center(child: CircularProgressIndicator());
                  },

                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Text(
                        "Imagen no encontrada",

                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Controles BoxFit",
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,

              child: Row(
                children: [
                  botonFit("Cover", Colors.pinkAccent, () {
                    cambiarFit(BoxFit.cover);
                  }),

                  botonFit("Contain", Colors.blueAccent, () {
                    cambiarFit(BoxFit.contain);
                  }),

                  botonFit("Fill", Colors.deepPurpleAccent, () {
                    cambiarFit(BoxFit.fill);
                  }),
                ],
              ),
            ),

            const SizedBox(height: 35),

            Container(
              width: double.infinity,

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.orange, Colors.redAccent],
                ),

                borderRadius: BorderRadius.circular(25),
              ),

              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,

                  shadowColor: Colors.transparent,

                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),

                onPressed: intercambiarImagen,

                icon: const Icon(Icons.swap_horiz),

                label: const Text(
                  "Intercambiar Imágenes",

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 35),

            Container(
              width: double.infinity,

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.pinkAccent, Colors.deepPurpleAccent],
                ),

                borderRadius: BorderRadius.circular(25),
              ),

              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,

                  shadowColor: Colors.transparent,

                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),

                onPressed: seleccionarImagen,

                icon: const Icon(Icons.photo_library),

                label: const Text(
                  "Subir Imagen Local",

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 25),

            if (imagenLocal != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(30),

                child: Container(
                  width: double.infinity,
                  height: 350,
                  color: Colors.black,

                  child: Image.memory(imagenLocal!, fit: tipoFit),
                ),
              ),

            const SizedBox(height: 40),

            const Text(
              "Historial Online",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 120,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,

                itemCount: historialOnline.length,

                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        imagenInternet = historialOnline[index];
                      });
                    },

                    child: Container(
                      margin: const EdgeInsets.only(right: 15),

                      width: 120,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),

                        child: Image.network(
                          historialOnline[index],
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 35),

            const Text(
              "Historial Local",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 120,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,

                itemCount: historialLocal.length,

                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        imagenLocal = historialLocal[index];
                      });
                    },

                    child: Container(
                      margin: const EdgeInsets.only(right: 15),

                      width: 120,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),

                        child: Image.memory(
                          historialLocal[index],
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget botonFit(String texto, Color color, VoidCallback accion) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,

          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),

        onPressed: accion,

        child: Text(
          texto,

          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
