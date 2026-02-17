import 'package:flutter/material.dart';
import 'package:procafes/servicios/alerts_service.dart';  // Asegúrate de importar el servicio de alertas
import 'tema.dart';
import 'detalle_producto.dart';

class AlertasScreen extends StatefulWidget {
  const AlertasScreen({super.key});

  @override
  State<AlertasScreen> createState() => _AlertasScreenState();
}

class _AlertasScreenState extends State<AlertasScreen> {
  String _filtroSeleccionado = 'todos';
  late Future<List<Map<String, dynamic>>> _alertasFuture;  // Future para cargar las alertas desde el backend

  @override
  void initState() {
    super.initState();
    _alertasFuture = AlertService.getAlerts();  // Llamamos al servicio para obtener las alertas
  }

  // ignore: unused_element
  List<Map<String, dynamic>> get _alertasFiltradas {
    // Este método filtra las alertas según el filtro seleccionado (todos, bajo stock, agotados)
    if (_filtroSeleccionado == 'todos') {
      return [];
    }
    // ignore: recursive_getters
    return _alertasFiltradas
        .where((a) => a['tipo'] == _filtroSeleccionado)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alertas de Stock'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // Filtros
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FiltroChip(
                    texto: 'Todos',
                    seleccionado: _filtroSeleccionado == 'todos',
                    onTap: () {
                      setState(() {
                        _filtroSeleccionado = 'todos';
                      });
                    },
                  ),
                  const SizedBox(width: 8),
                  _FiltroChip(
                    texto: 'Bajo Stock',
                    seleccionado: _filtroSeleccionado == 'bajo',
                    onTap: () {
                      setState(() {
                        _filtroSeleccionado = 'bajo';
                      });
                    },
                  ),
                  const SizedBox(width: 8),
                  _FiltroChip(
                    texto: 'Agotados',
                    seleccionado: _filtroSeleccionado == 'agotado',
                    onTap: () {
                      setState(() {
                        _filtroSeleccionado = 'agotado';
                      });
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Lista de alertas
            Expanded(
              child: FutureBuilder<List<Map<String, dynamic>>>(
                future: _alertasFuture,
                builder: (context, snapshot) {
                  // Cargando
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  // Error
                  if (snapshot.hasError) {
                    return Center(
                      child: Text('Error: ${snapshot.error}'),
                    );
                  }

                  final alertas = snapshot.data ?? [];  // Si no hay datos, mostramos una lista vacía

                  // Si no hay alertas
                  if (alertas.isEmpty) {
                    return const Center(
                      child: Text(
                        'No hay alertas disponibles',
                        style: TextStyle(
                          color: ColoresApp.textoSecundario,
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: alertas.length,
                    itemBuilder: (context, index) {
                      final alerta = alertas[index];
                      return _CardAlerta(alerta: alerta);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// FiltroChip
class _FiltroChip extends StatelessWidget {
  final String texto;
  final bool seleccionado;
  final VoidCallback onTap;

  const _FiltroChip({
    required this.texto,
    required this.seleccionado,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(texto),
      selected: seleccionado,
      onSelected: (_) => onTap(),
      selectedColor: ColoresApp.boton,
      backgroundColor: ColoresApp.cards,
      labelStyle: TextStyle(
        fontWeight: FontWeight.w500,
        color: seleccionado ? Colors.black : ColoresApp.textoPrincipal,
      ),
    );
  }
}

// CardAlerta
class _CardAlerta extends StatelessWidget {
  final Map<String, dynamic> alerta;

  const _CardAlerta({required this.alerta});

  @override
  Widget build(BuildContext context) {
    final bool esAgotado = alerta['tipo'] == 'agotado';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          esAgotado ? Icons.cancel : Icons.warning_amber_rounded,
          color: esAgotado ? ColoresApp.peligro : Colors.orange,
        ),
        title: Text(
          alerta['producto'],
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Text(
          esAgotado
              ? 'Producto agotado'
              : 'Stock actual: ${alerta['stock']}',
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetalleProductoScreen(
                producto: alerta,
              ),
            ),
          );
        },
      ),
    );
  }
}
