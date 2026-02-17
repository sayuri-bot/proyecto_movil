import 'package:flutter/material.dart';
import 'tema.dart';

class DetalleProductoScreen extends StatefulWidget {
  final Map<String, dynamic> producto;

  const DetalleProductoScreen({
    super.key,
    required this.producto,
  });

  @override
  State<DetalleProductoScreen> createState() =>
      _DetalleProductoScreenState();
}

class _DetalleProductoScreenState
    extends State<DetalleProductoScreen> {

  late Map<String, dynamic> _producto;
  late bool _esAgotado;

  @override
  void initState() {
    super.initState();
    _producto = widget.producto;
    _esAgotado = _producto['tipo'] == 'agotado';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Producto'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Nombre del producto
            Text(
              _producto['producto'],
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 16),

            // Estado
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: _esAgotado
                    ? ColoresApp.peligro
                    : Colors.orange,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _esAgotado ? 'AGOTADO' : 'BAJO STOCK',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),

            _itemDetalle(
              titulo: 'Stock actual',
              valor: _producto['stock'].toString(),
            ),

            const SizedBox(height: 12),

            _itemDetalle(
              titulo: 'Stock mínimo',
              valor: '5',
            ),

            const SizedBox(height: 12),

            _itemDetalle(
              titulo: 'Última actualización',
              valor: '06/02/2026',
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Volver'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _itemDetalle({
    required String titulo,
    required String valor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          titulo,
          style: const TextStyle(
            fontSize: 14,
            color: ColoresApp.textoSecundario,
          ),
        ),
        Text(
          valor,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
