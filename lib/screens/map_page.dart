import 'package:flutter/material.dart';

class MapPage extends StatelessWidget {
  const MapPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de incidencias simuladas
    final List<Map<String, dynamic>> incidents = [
      {
        'title': 'Incidencia 1',
        'description': 'Bache en avenida principal',
        'x': 120.0,
        'y': 220.0,
      },
      {
        'title': 'Incidencia 2',
        'description': 'Farola fundida en el parque',
        'x': 200.0,
        'y': 150.0,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mapa de Incidencias',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Imagen de mapa simulada
          Positioned.fill(
            child: Image.asset(
              'assets/fake_map.png', // Debes poner un PNG de un mapa en /assets
              fit: BoxFit.cover,
            ),
          ),
          // Marcadores simulados
          ...incidents.map((inc) {
            return Positioned(
              left: inc['x'],
              top: inc['y'],
              child: GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: Text(inc['title']),
                      content: Text(inc['description']),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cerrar'),
                        )
                      ],
                    ),
                  );
                },
                child: const Icon(
                  Icons.location_on,
                  color: Colors.red,
                  size: 36,
                ),
              ),
            );
          }),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Función para añadir nueva incidencia')),
          );
        },
        label: const Text('Reportar'),
        icon: const Icon(Icons.add_location_alt),
      ),
    );
  }
}
