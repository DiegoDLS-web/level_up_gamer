// lib/views/auth/register_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/theme_data.dart';
import '../../view_models/auth_view_model.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _nameController = TextEditingController();
  final _referralController = TextEditingController();
  DateTime? _selectedDate;

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _referralController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(DateTime.now().year - 18), // Edad inicial para sugerir >18
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: ColorScheme.dark(
              primary: accentBlue, // Color principal del calendario
              onPrimary: textWhite,
              surface: primaryBlack,
              onSurface: textWhite,
            ),
            // Corregido: Usamos 'dialogBackgroundColor' para simplicidad y lo envolvemos en copyWith para evitar el error de tipo.
            dialogBackgroundColor: primaryBlack, 
          ),
          child: child!,
        );
      }
    );
    // Corregido: Uso de 'mounted' para evitar warnings a través de async gaps (Severity 2)
    if (picked != null && picked != _selectedDate && mounted) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _submitRegistration(BuildContext context) async {
    if (_formKey.currentState!.validate() && _selectedDate != null) {
      final authViewModel = Provider.of<AuthViewModel>(context, listen: false);

      try {
        await authViewModel.register(
          email: _emailController.text.trim(),
          name: _nameController.text.trim(),
          dob: _selectedDate!,
          referralCode: _referralController.text.isNotEmpty ? _referralController.text.trim() : null,
        );

        // Corregido: Uso de 'mounted' para evitar warnings a través de async gaps (Severity 2)
        if (!mounted) return;
        // Registro exitoso, navegar al catálogo
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('¡Registro exitoso! ¡Bienvenido, Level Up!')),
        );
        Navigator.of(context).pushReplacementNamed('/catalog');

      } catch (e) {
        // Corregido: Uso de 'mounted' para evitar warnings a través de async gaps (Severity 2)
        if (!mounted) return;
        // Muestra el error de validación (ej. menor de 18 años)
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
        );
      }
    } else if (_selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, selecciona tu fecha de nacimiento.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authViewModel = Provider.of<AuthViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('REGISTRO LEVEL-UP')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Título con fuente Orbitron
                Text(
                  'Únete a la Comunidad',
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(color: accentNeonGreen),
                ),
                const SizedBox(height: 30),

                // Campo de Nombre
                _buildGamerTextField(
                  controller: _nameController,
                  label: 'Nombre de Jugador',
                  icon: Icons.person_outline,
                  validator: (value) => value!.isEmpty ? 'Ingresa tu nombre' : null,
                ),
                const SizedBox(height: 15),

                // Campo de Email (para descuento Duoc)
                _buildGamerTextField(
                  controller: _emailController,
                  label: 'Email (ej: @duoc.cl para 20% OFF)',
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) => value!.isEmpty || !value.contains('@') ? 'Email inválido' : null,
                ),
                const SizedBox(height: 15),

                // Selector de Fecha de Nacimiento (para validación > 18)
                ListTile(
                  title: Text(
                    _selectedDate == null
                        ? 'Selecciona Fecha de Nacimiento *'
                        : 'Nacimiento: ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                    style: TextStyle(color: _selectedDate == null ? textLightGray : textWhite),
                  ),
                  trailing: Icon(Icons.calendar_today, color: accentBlue),
                  onTap: () => _selectDate(context),
                  tileColor: Colors.white.withAlpha(0x0C), // Corregido: Evita withOpacity (Severity 2)
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                const SizedBox(height: 15),

                // Código de Referido (para puntos LevelUp)
                _buildGamerTextField(
                  controller: _referralController,
                  label: 'Código de Referido (Opcional)',
                  icon: Icons.code,
                ),
                const SizedBox(height: 30),

                // Botón de Registro
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentNeonGreen, // Color de acento
                    foregroundColor: primaryBlack,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: authViewModel.isLoading ? null : () => _submitRegistration(context),
                  child: authViewModel.isLoading
                      ? const CircularProgressIndicator(color: primaryBlack)
                      : Text(
                          'REGISTRARSE',
                          style: Theme.of(context).textTheme.titleLarge!.copyWith(
                            fontWeight: FontWeight.bold,
                            fontFamily: fontHeader,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget de utilidad para campos de texto con estilo gamer
  Widget _buildGamerTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: textWhite),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: textLightGray),
        prefixIcon: Icon(icon, color: accentBlue),
        filled: true,
        fillColor: Colors.white.withAlpha(0x0C), // Corregido: Evita withOpacity (Severity 2)
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: accentBlue.withAlpha(0x80)), // Corregido: Evita withOpacity (Severity 2)
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: accentNeonGreen, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      validator: validator,
    );
  }
}