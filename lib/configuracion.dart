import 'package:flutter/material.dart';
import 'tema.dart';

class ConfiguracionScreen extends StatefulWidget {
  const ConfiguracionScreen({super.key});

  @override
  State<ConfiguracionScreen> createState() =>
      _ConfiguracionScreenState();
}

class _ConfiguracionScreenState
    extends State<ConfiguracionScreen> {

  bool _notificacionesActivas = true;
  bool _temaOscuro = true;

  void _cerrarSesion() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/login',
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuración'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // PERFIL
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: ColoresApp.boton,
                child: Icon(Icons.person, color: Colors.black),
              ),
              title: const Text('Administrador'),
              subtitle: const Text('admin@empresa.com'),
              trailing: const Icon(Icons.edit),
              onTap: () {},
            ),
          ),

          const SizedBox(height: 16),

          // NOTIFICACIONES
          Card(
            child: SwitchListTile(
              title: const Text('Notificaciones activas'),
              value: _notificacionesActivas,
              activeThumbColor: ColoresApp.boton,
              onChanged: (value) {
                setState(() {
                  _notificacionesActivas = value;
                });
              },
            ),
          ),

          const SizedBox(height: 16),

          // TEMA
          Card(
            child: SwitchListTile(
              title: const Text('Tema oscuro'),
              value: _temaOscuro,
              activeThumbColor: ColoresApp.boton,
              onChanged: (value) {
                setState(() {
                  _temaOscuro = value;
                });
              },
            ),
          ),

          const SizedBox(height: 16),

          // CAMBIAR CONTRASEÑA
          Card(
            child: ListTile(
              leading: const Icon(Icons.lock_outline),
              title: const Text('Cambiar contraseña'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Funcionalidad próximamente'),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 24),

          // CERRAR SESIÓN
          ElevatedButton.icon(
            onPressed: _cerrarSesion,
            icon: const Icon(Icons.logout),
            label: const Text('Cerrar Sesión'),
          ),
        ],
      ),
    );
  }
}
