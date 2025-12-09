// lib/views/profile/profile_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/theme_data.dart';
import '../../view_models/auth_view_model.dart';
import '../../models/user.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Escuchar el AuthViewModel para obtener la información del usuario
    final authViewModel = Provider.of<AuthViewModel>(context);
    final User? user = authViewModel.user;

    // Redirigir si el usuario no está logeado (aunque debería estarlo para llegar aquí)
    if (user == null) {
      // Usar post-frame callback para evitar errores de widget tree
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pushReplacementNamed('/register');
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('PERFIL LEVEL-UP'),
        centerTitle: true,
        actions: [
          // Botón de Logout
          IconButton(
            icon: const Icon(Icons.exit_to_app, color: Colors.redAccent),
            onPressed: () {
              authViewModel.logout();
              // Navegar al registro después de cerrar sesión
              Navigator.of(context).pushReplacementNamed('/register');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sección de Bienvenida y Gamificación
            _buildGamificationHeader(context, user),
            const SizedBox(height: 30),

            // Información Personal
            _buildSectionTitle(context, 'Información Personal', Icons.account_circle),
            _buildProfileDetail(context, 'Nombre de Jugador', user.name),
            _buildProfileDetail(context, 'Email', user.email),
            _buildProfileDetail(context, 'Referido por', user.referralCode ?? 'Ninguno'),
            
            const SizedBox(height: 30),

            // Descuentos y Beneficios
            _buildSectionTitle(context, 'Beneficios de Nivel', Icons.star),
            _buildDiscountStatus(context, user.hasDuocDiscount),

            // Botón para actualizar información (Requerimiento )
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // Simulación: Permitir a los usuarios actualizar su información personal 
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Simulación: Pantalla de edición de perfil abierta.')),
                  );
                },
                icon: const Icon(Icons.edit, color: primaryBlack),
                label: Text('ACTUALIZAR PERFIL', style: TextStyle(fontFamily: fontHeader, color: primaryBlack)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentBlue,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Encabezado de la Gamificación
  Widget _buildGamificationHeader(BuildContext context, User user) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: accentBlue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: accentNeonGreen),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '¡Bienvenido, ${user.name}!',
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(color: textWhite, fontFamily: fontHeader),
          ),
          const SizedBox(height: 15),
          
          // Puntos LevelUp
          _buildStatRow('Puntos LevelUp:', '${user.levelUpPoints} Pts', color: accentNeonGreen),
          
          // Nivel
          _buildStatRow('Nivel Actual:', user.level == 1 ? 'Bronce' : 'Plata (20% Off en Duoc)', color: accentBlue),
          
          const SizedBox(height: 10),
          
          // Barra de progreso (simulada)
          Text('Progreso al siguiente Nivel (500 Pts):', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 5),
          LinearProgressIndicator(
            value: user.levelUpPoints / 500, // Simulación de progreso
            backgroundColor: textLightGray.withOpacity(0.3),
            valueColor: AlwaysStoppedAnimation<Color>(user.level < 2 ? accentNeonGreen : accentBlue),
            minHeight: 10,
            borderRadius: BorderRadius.circular(5),
          ),
        ],
      ),
    );
  }

  // Fila de estadísticas
  Widget _buildStatRow(String label, String value, {required Color color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16)),
          Text(
            value,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color, fontFamily: fontHeader),
          ),
        ],
      ),
    );
  }

  // Título de la sección
  Widget _buildSectionTitle(BuildContext context, String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 20),
      child: Row(
        children: [
          Icon(icon, color: accentBlue, size: 24),
          const SizedBox(width: 10),
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge!.copyWith(color: accentBlue, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // Detalle de la información
  Widget _buildProfileDetail(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: TextStyle(color: textLightGray)),
            Text(value, style: const TextStyle(color: textWhite, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  // Estado del Descuento Duoc
  Widget _buildDiscountStatus(BuildContext context, bool hasDiscount) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: hasDiscount ? accentNeonGreen.withOpacity(0.2) : Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            hasDiscount ? Icons.check_circle : Icons.warning,
            color: hasDiscount ? accentNeonGreen : Colors.red,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              hasDiscount
                  ? '¡Descuento Duoc de 20% ACTIVADO de por vida!'
                  : 'No aplicas al 20% OFF Duoc (Verifica tu correo al registrarte).',
              style: TextStyle(color: hasDiscount ? accentNeonGreen : Colors.redAccent, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}