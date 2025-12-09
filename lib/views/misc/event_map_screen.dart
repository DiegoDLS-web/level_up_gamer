// lib/views/misc/event_map_screen.dart (SIMULADO)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/theme_data.dart';
import '../../view_models/auth_view_model.dart'; // Necesario para sumar puntos LevelUp

class EventMapScreen extends StatefulWidget {
  const EventMapScreen({super.key});

  @override
  State<EventMapScreen> createState() => _EventMapScreenState();
}

class _EventMapScreenState extends State<EventMapScreen> {
  bool _checkedIn = false;

  void _checkIn(BuildContext context) {
    if (_checkedIn) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ya has realizado el check-in para este evento.')),
      );
      return;
    }

    // Simulación: Ganar Puntos LevelUp
    Provider.of<AuthViewModel>(context, listen: false).addLevelUpPoints(75);
    
    setState(() {
      _checkedIn = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('¡CHECK-IN EXITOSO! Has ganado 75 Puntos LevelUp.', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: accentNeonGreen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📍 MAPA DE EVENTOS'),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // 1. Área de Mapa Simulado (Usando un icono grande en lugar del widget de Google Maps)
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.map,
                  size: 200,
                  color: accentBlue.withOpacity(0.3),
                ),
                Text(
                  'Visualización de Mapa de Eventos Nacionales',
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: textLightGray,
                    fontFamily: fontHeader
                  ),
                ),
                Text(
                  '(Simulación)',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(color: accentNeonGreen),
                ),
              ],
            ),
          ),
          
          // 2. Barra inferior para info y ganar puntos LevelUp
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: primaryBlack.withOpacity(0.9),
                border: Border(top: BorderSide(color: accentNeonGreen, width: 2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    '🎉 ¡Evento Cercano: Torneo Pro Gamer!',
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(color: textWhite),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Recompensa por check-in: 75 Puntos LevelUp.',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: accentNeonGreen),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: _checkedIn ? null : () => _checkIn(context),
                    icon: Icon(Icons.location_on, color: primaryBlack),
                    label: Text(
                      _checkedIn ? '✅ CHECK-IN REALIZADO' : 'CHECK-IN EN EVENTO CERCANO',
                      style: TextStyle(fontFamily: fontHeader, color: primaryBlack),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _checkedIn ? textLightGray : accentBlue,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}