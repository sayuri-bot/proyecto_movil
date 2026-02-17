import 'package:flutter/material.dart';
import 'package:procafes/modelo/produc_model.dart';
import 'package:procafes/servicios/product_service.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final ProductService _productService = ProductService();
  final ScrollController _scrollController = ScrollController();

  final List<ProductModel> _productos = [];
  bool _cargando = false;
  bool _hayMas = true;

  @override
  void initState() {
    super.initState();
    _cargarProductos();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          !_cargando &&
          _hayMas) {
        _cargarProductos();
      }
    });
  }

  Future<void> _cargarProductos() async {
    setState(() => _cargando = true);

    final nuevos = await _productService.getProducts();

    setState(() {
      if (nuevos.length < 10) {
        _hayMas = false;
      }
      _productos.addAll(nuevos);
      _cargando = false;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menú")),
      body: ListView.builder(
        controller: _scrollController,
        itemCount: _productos.length + 1,
        itemBuilder: (context, index) {
          if (index < _productos.length) {
            final producto = _productos[index];

            return ListTile(
              leading: Image.network(producto.image, width: 50),
              title: Text(producto.title),
              subtitle: Text("Precio: \$${producto.price}"),
            );
          } else {
            return _cargando
                ? const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  )
                : const SizedBox();
          }
        },
      ),
    );
  }
}
