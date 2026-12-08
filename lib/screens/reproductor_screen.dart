import 'package:flutter/material.dart';
import 'bienvenida_screen.dart';

class ReproductorScreen extends StatelessWidget {
  final Map<String, dynamic> pelicula;

  const ReproductorScreen({super.key, required this.pelicula});

  void _volverAlInicio(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const BienvenidaScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final String nombre = pelicula['nombre'] ?? 'Película';
    final String genero = pelicula['genero'] ?? '';
    final int anio = pelicula['año'] ?? 0;
    final String pais = pelicula['pais'] ?? '';
    final String resumen = pelicula['resumen'] ?? '';
    final String imagenUrl = pelicula['imagen'] ?? '';

    return Scaffold(
      appBar: AppBar(
        title: Text(nombre),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            tooltip: 'Volver al inicio',
            onPressed: () => _volverAlInicio(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Área visual del reproductor.
            Container(
              height: 210,
              width: double.infinity,
              color: Colors.black12,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.network(
                    imagenUrl,
                    width: double.infinity,
                    height: 210,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.movie, size: 64);
                    },
                  ),
                  const Icon(
                    Icons.play_circle_fill,
                    size: 64,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Controles visuales: play, pausa, volumen y pantalla completa.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.play_arrow),
                  tooltip: 'Play',
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.pause),
                  tooltip: 'Pausa',
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.volume_up),
                  tooltip: 'Volumen',
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.fullscreen),
                  tooltip: 'Pantalla completa',
                ),
              ],
            ),
            const Divider(),

            // Opciones visuales de subtítulos y calidad.
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: 'Español',
                    decoration: const InputDecoration(labelText: 'Subtítulos'),
                    items: const [
                      DropdownMenuItem(value: 'Español', child: Text('Español')),
                      DropdownMenuItem(value: 'Inglés', child: Text('Inglés')),
                      DropdownMenuItem(value: 'Ninguno', child: Text('Ninguno')),
                    ],
                    onChanged: (_) {},
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: '1080p',
                    decoration: const InputDecoration(labelText: 'Calidad'),
                    items: const [
                      DropdownMenuItem(value: '480p', child: Text('480p')),
                      DropdownMenuItem(value: '720p', child: Text('720p')),
                      DropdownMenuItem(value: '1080p', child: Text('1080p')),
                    ],
                    onChanged: (_) {},
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Botón visual para tráiler.
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.ondemand_video),
              label: const Text('Ver tráiler'),
            ),
            const SizedBox(height: 16),

            // Información de la película.
            Text(
              '$nombre ($anio)',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text('$genero • $pais'),
            const SizedBox(height: 12),
            Text(resumen),
          ],
        ),
      ),
    );
  }
}