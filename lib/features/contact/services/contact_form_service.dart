import 'dart:developer' as developer;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/provider/config_env_provider.dart';
import '../../../core/service/native_config.dart';

Future<String> initializeService() async {
  return await NativeConfig.getSendGridKey();
}

class WhatsAppService {
  final String phone;

  WhatsAppService(this.phone)
      : assert(
          phone.isNotEmpty && RegExp(r'^[1-9]\d{6,14}$').hasMatch(phone),
          'Numéro international invalide',
        );

  Future<void> send(String name, String email, String msg) async {
    final url = Uri.parse(
      'https://wa.me/$phone?text=${Uri.encodeComponent('''Bonjour, je suis $name
          Email : $email
          $msg''')}',
    );
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Impossible d’ouvrir WhatsApp');
    }
  }
}

/// Retourne `null` lorsque `WHATSAPP_PHONE` n'est pas configuré ou invalide
/// (aucun faux numéro de secours n'est exposé).
final whatsappServiceProvider = Provider<WhatsAppService?>((ref) {
  final phone = ref.watch(envConfigProvider).whatsappPhone.trim();
  if (phone.isEmpty || !RegExp(r'^[1-9]\d{6,14}$').hasMatch(phone)) {
    developer.log('ℹ️ WhatsApp désactivé : WHATSAPP_PHONE non configuré.');
    return null;
  }
  return WhatsAppService(phone);
});
