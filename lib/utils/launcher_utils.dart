// lib/utils/launcher_utils.dart

import 'package:url_launcher/url_launcher.dart';

// Número de soporte de ejemplo (debe ser un número válido, incluyendo el código de país)
const String supportPhoneNumber = '+56912345678'; // Ejemplo de número chileno

Future<void> launchWhatsAppSupport({
  required String message,
}) async {
  // Construye el URI para WhatsApp
  final Uri uri = Uri.parse(
      'whatsapp://send?phone=$supportPhoneNumber&text=$message'
  );

  // Intenta abrir el URI
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  } else {
    // Si la app de WhatsApp no está instalada o falla, intenta abrir la web
    final Uri webUri = Uri.parse(
        'https://wa.me/$supportPhoneNumber?text=$message'
    );
    if (await canLaunchUrl(webUri)) {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
    } else {
      throw 'No se pudo iniciar WhatsApp o el navegador.';
    }
  }
}