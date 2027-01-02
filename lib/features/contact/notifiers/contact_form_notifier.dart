import 'dart:developer' as developer;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/state/contact_form_state.dart';
import '../providers/emailjs_provider.dart';
import '../services/contact_form_service.dart';

class ContactFormNotifier extends Notifier<ContactFormState> {
  @override
  ContactFormState build() {
    return const ContactFormState();
  }

  void updateName(String value) => state = state.copyWith(name: value);
  void updateCompany(String value) => state = state.copyWith(company: value);
  void updateEmail(String value) => state = state.copyWith(email: value);
  void updateProjectType(String value) =>
      state = state.copyWith(projectType: value);
  void updateMessage(String value) => state = state.copyWith(message: value);
  void updateProgressLevel(String value) =>
      state = state.copyWith(progressLevel: value);
  void updateBudget(String value) => state = state.copyWith(budget: value);
  void updateTimeline(String value) => state = state.copyWith(timeline: value);
  void updateRgpdAccepted(bool value) =>
      state = state.copyWith(rgpdAccepted: value);

  void applyInitialProjectType(String? queryType) {
    final resolved = ContactFormOptions.resolveProjectType(queryType);
    if (state.projectType != resolved) {
      state = state.copyWith(projectType: resolved);
    }
  }

  String _composeStructuredMessage() {
    final lines = <String>[
      'Type de projet : ${state.projectType}',
      if (state.company.trim().isNotEmpty)
        'Entreprise : ${state.company.trim()}',
      'Niveau d’avancement : ${state.progressLevel}',
      'Budget indicatif : ${state.budget}',
      'Délai envisagé : ${state.timeline}',
      'Consentement RGPD : Oui',
      '',
      'Description du besoin :',
      state.message.trim().isNotEmpty ? state.message.trim() : '-',
    ];
    return lines.join('\n');
  }

  Future<void> submit(Channel channel) async {
    if (!state.rgpdAccepted) {
      state = state.copyWith(
        status: SubmitStatus.error,
        error:
            'Veuillez accepter la politique de confidentialité (RGPD) pour envoyer votre demande.',
      );
      return;
    }

    state = state.copyWith(status: SubmitStatus.loading, error: null);
    final structuredMessage = _composeStructuredMessage();

    try {
      switch (channel) {
        case Channel.email:
          final emailJs = ref.read(emailJsProvider);

          developer.log('>>> SUBMIT B2B CONTACT VIA EMAILJS');

          await emailJs.sendEmail(
            name: state.name.trim().isNotEmpty ? state.name.trim() : 'Anonyme',
            email: state.email.trim().isNotEmpty
                ? state.email.trim()
                : 'no-reply@example.com',
            message: structuredMessage,
            siteName: 'Godzyken — Contact B2B',
            emailTitle: 'Nouvelle demande projet (${state.projectType})',
            siteFooter:
                'Godzyken — Consultant AMOA & Architecte de solutions numériques et IA',
            bcc: 'isgodzy@gmail.com',
          );
          state = state.copyWith(status: SubmitStatus.success);
          break;

        case Channel.whatsapp:
          final whatsappService = ref.read(whatsappServiceProvider);
          if (whatsappService == null) {
            throw Exception(
              'Le canal WhatsApp n’est pas activé pour cet environnement.',
            );
          }
          await whatsappService.send(
            state.name.trim(),
            state.email.trim(),
            structuredMessage,
          );
          state = state.copyWith(status: SubmitStatus.success);
          break;
      }
    } catch (e, st) {
      developer.log('Error submitting contact form', error: e, stackTrace: st);
      state = state.copyWith(status: SubmitStatus.error, error: e.toString());
    }
  }

  void reset() => state = const ContactFormState();
}
