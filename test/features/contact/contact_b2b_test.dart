import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:portefolio/core/affichage/screen_size_detector.dart';
import 'package:portefolio/features/about/views/screens/legal_mentions_screen.dart';
import 'package:portefolio/features/contact/model/state/contact_form_state.dart';
import 'package:portefolio/features/contact/providers/contact_form_provider.dart';
import 'package:portefolio/features/contact/providers/emailjs_provider.dart';
import 'package:portefolio/features/contact/services/contact_form_service.dart';
import 'package:portefolio/features/contact/services/emailjs_service.dart';
import 'package:portefolio/features/contact/views/widgets/contact_form.dart';

class _MockEmailJsService extends Mock implements EmailJsService {}

void main() {
  test('ContactFormOptions maps offer contactType query params accurately', () {
    expect(
      ContactFormOptions.resolveProjectType(null),
      'Diagnostic et cadrage',
    );
    expect(ContactFormOptions.resolveProjectType('AMOA'), 'AMOA');
    expect(
      ContactFormOptions.resolveProjectType('Architecture logicielle'),
      'Architecture logicielle',
    );
    expect(
      ContactFormOptions.resolveProjectType('Développement Flutter'),
      'Développement Flutter',
    );
    expect(
      ContactFormOptions.resolveProjectType('Intégration IA'),
      'Intégration IA',
    );
    expect(
      ContactFormOptions.resolveProjectType('Pilotage de projet'),
      'Pilotage de projet',
    );
    expect(
      ContactFormOptions.resolveProjectType('Autre demande'),
      'Autre demande',
    );
  });

  test('lib/features/contact has no fake WhatsApp fallback 33600000000', () {
    final dir = Directory('lib/features/contact');
    for (final entity in dir.listSync(recursive: true)) {
      if (entity is File && entity.path.endsWith('.dart')) {
        final content = entity.readAsStringSync();
        expect(content.contains('33600000000'), isFalse,
            reason: '${entity.path} still contains 33600000000');
      }
    }
  });

  test('whatsappServiceProvider returns null when unconfigured', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(whatsappServiceProvider), isNull);
  });

  test('ContactFormNotifier blocks submission without RGPD consent', () async {
    final mockEmail = _MockEmailJsService();
    final container = ProviderContainer(
      overrides: [
        emailJsProvider.overrideWithValue(mockEmail),
      ],
    );
    addTearDown(container.dispose);

    final notifier = container.read(contactFormProvider.notifier);
    notifier.updateName('Camille');
    notifier.updateEmail('camille@entreprise.fr');
    notifier.updateMessage('Besoin de cadrage AMOA');

    await notifier.submit(Channel.email);

    final state = container.read(contactFormProvider);
    expect(state.status, SubmitStatus.error);
    expect(state.error, contains('RGPD'));
    verifyNever(
      () => mockEmail.sendEmail(
        name: any(named: 'name'),
        email: any(named: 'email'),
        message: any(named: 'message'),
        phone: any(named: 'phone'),
        siteName: any(named: 'siteName'),
        emailTitle: any(named: 'emailTitle'),
        siteFooter: any(named: 'siteFooter'),
        bcc: any(named: 'bcc'),
      ),
    );
  });

  testWidgets('ContactForm enforces RGPD and submits B2B payload cleanly',
      (WidgetTester tester) async {
    final mockEmail = _MockEmailJsService();
    when(
      () => mockEmail.sendEmail(
        name: any(named: 'name'),
        email: any(named: 'email'),
        message: any(named: 'message'),
        phone: any(named: 'phone'),
        siteName: any(named: 'siteName'),
        emailTitle: any(named: 'emailTitle'),
        siteFooter: any(named: 'siteFooter'),
        bcc: any(named: 'bcc'),
      ),
    ).thenAnswer((_) async {});

    final formKey = GlobalKey<FormState>();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          emailJsProvider.overrideWithValue(mockEmail),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: Consumer(
                builder: (context, ref, _) {
                  final formState = ref.watch(contactFormProvider);
                  final info = ref.watch(responsiveInfoProvider);
                  return ContactForm(
                    formKey: formKey,
                    formState: formState,
                    info: info,
                    initialProjectType: 'AMOA',
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('AMOA'), findsOneWidget);
    expect(find.text('WhatsApp'), findsNothing);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nom *'),
      'Camille Martin',
    );
    await tester.enterText(
      find.widgetWithText(
          TextFormField, 'Entreprise / organisation (facultatif)'),
      'Atelier Exemple',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Adresse e-mail *'),
      'camille@atelier.fr',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Description du besoin *'),
      'Refonte d’un outil de suivi terrain.',
    );

    final submitBtn = find.text('Envoyer ma demande');
    await tester.ensureVisible(submitBtn);
    await tester.tap(submitBtn);
    await tester.pump();

    // Bloqué tant que le consentement RGPD n'est pas coché
    expect(
      find.text(
          'Veuillez accepter le traitement de vos données (RGPD) avant l’envoi.'),
      findsOneWidget,
    );

    final rgpdCheckbox = find.byType(CheckboxListTile);
    await tester.ensureVisible(rgpdCheckbox);
    await tester.tap(rgpdCheckbox);
    await tester.pump();

    await tester.ensureVisible(submitBtn);
    await tester.tap(submitBtn);
    await tester.pumpAndSettle();

    expect(
      find.text('Votre demande a bien été transmise'),
      findsOneWidget,
    );
    verify(
      () => mockEmail.sendEmail(
        name: 'Camille Martin',
        email: 'camille@atelier.fr',
        message: any(named: 'message', that: contains('Atelier Exemple')),
        phone: any(named: 'phone'),
        siteName: any(named: 'siteName'),
        emailTitle: any(named: 'emailTitle'),
        siteFooter: any(named: 'siteFooter'),
        bcc: any(named: 'bcc'),
      ),
    ).called(1);
  });

  testWidgets('LegalMentionsScreen has no internal AppBar and documents stack',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(body: LegalMentionsScreen()),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(AppBar), findsNothing);
    expect(find.text('3. Sous-traitants techniques utilisés'), findsOneWidget);
    expect(
      find.textContaining('Cloudflare Turnstile'),
      findsWidgets,
    );
    expect(find.textContaining('EmailJS'), findsWidgets);
    expect(find.textContaining('Supabase'), findsWidgets);
  });
}
