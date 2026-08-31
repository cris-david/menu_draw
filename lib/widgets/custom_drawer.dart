import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Drawer(
      child: Column(
        children: [
          // Encabezado creativo con degradado
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  theme.colorScheme.primary,
                  theme.colorScheme.secondary,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const SizedBox(
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.school, // El icono elegido para el encabezado
                    size: 64,
                    color: Colors.white,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Centro de Formación',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Opciones del cuerpo del menú
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(
                  icon: Icons.menu_book,
                  text: 'Estudiantes',
                  onTap: () {
                    Navigator.pop(context); // Cierra el Drawer
                    // Navegar a la pantalla de estudiantes
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.co_present,
                  text: 'Instructores',
                  onTap: () {
                    Navigator.pop(context);
                    // Navegar a la pantalla de instructores
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.admin_panel_settings,
                  text: 'Administrativos',
                  onTap: () {
                    Navigator.pop(context);
                    // Navegar a la pantalla de administrativos
                  },
                ),
              ],
            ),
          ),

          // Pie del Drawer (Opcional, para versión o ajustes)
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('Versión 1.0.0', style: TextStyle(color: Colors.grey)),
          ),
        ],
      ),
    );
  }

  // Método auxiliar para mantener alta coherencia visual en los items
  Widget _buildDrawerItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, size: 28),
      title: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      onTap: onTap,
      hoverColor: Colors.black12,
    );
  }
}
