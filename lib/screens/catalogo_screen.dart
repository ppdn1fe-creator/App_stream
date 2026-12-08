import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'bienvenida_screen.dart';
import 'reproductor_screen.dart';

class CatalogoScreen extends StatefulWidget {
  const CatalogoScreen({super.key});

  @override
  State<CatalogoScreen> createState() => _CatalogoScreenState();
}

class _CatalogoScreenState extends State<CatalogoScreen> {
  String _categoriaSeleccionada = 'Todas';
  final List<String> _categorias = ['Todas', 'Populares', 'Nuevas'];

  Future<List<dynamic>> _cargarPeliculas() async {
    final String textoJson = await rootBundle.loadString('assets/peliculas.json');
    return jsonDecode(textoJson) as List<dynamic>;
  }

  void _volverAlInicio(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const BienvenidaScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de películas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            tooltip: 'Volver al inicio',
            onPressed: () => _volverAlInicio(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // Barra visual de categorías.
          SizedBox(
            height: 52,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: _categorias.length,
              itemBuilder: (context, index) {
                final String categoria = _categorias[index];
                final bool seleccionada = categoria == _categoriaSeleccionada;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(categoria),
                    selected: seleccionada,
                    onSelected: (_) {
                      setState(() {
                        _categoriaSeleccionada = categoria;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: _cargarPeliculas(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Center(
                    child: Text('Error al cargar el catálogo local.'),
                  );
                }

                final List<dynamic> peliculas = snapshot.data ?? [];

                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: peliculas.length,
                  itemBuilder: (context, index) {
                    final Map<String, dynamic> peli =
                        peliculas[index] as Map<String, dynamic>;
                    final String nombre = peli['nombre'] ?? 'Sin título';
                    final String genero = peli['genero'] ?? '';
                    final int anio = peli['año'] ?? 0;
                    final String resumen = peli['resumen'] ?? '';
                    final String imagenUrl = peli['imagen'] ?? '';

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(10),
                        leading: SizedBox(
                          width: 70,
                          height: 50,
                          child: Image.network(
                            imagenUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.movie);
                            },
                          ),
                        ),
                        title: Text(
                          '$nombre ($anio)',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(genero),
                            const SizedBox(height: 4),
                            Text(
                              resumen,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ReproductorScreen(pelicula: peli),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}