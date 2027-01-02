import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portefolio/features/about/data/about_models.dart';
import 'package:portefolio/features/about/providers/about_provider.dart';
import 'package:portefolio/features/about/views/screens/about_screen.dart';

void main() {
  test('about.json loads 7 journey steps and 7 transversal skills cleanly', () {
    final raw = File('assets/data/about.json').readAsStringSync();
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final data = AboutData.fromJson(json);

    expect(data.journeySteps.length, 7);
    expect(data.transversalSkills.length, 7);
    expect(data.commitments.length, 3);
    expect(data.introParagraphs, isNotEmpty);

    for (final step in data.journeySteps) {
      expect(step.title, isNotEmpty);
      expect(step.domain, isNotEmpty);
      expect(step.summary, isNotEmpty);
      expect(step.contribution, isNotEmpty);
    }

    for (final skill in data.transversalSkills) {
      expect(skill.title, isNotEmpty);
      expect(skill.description, isNotEmpty);
    }

    final lower = raw.toLowerCase();
    final emapWord = RegExp(r'\bemap(?:[-_](?:82|services))?\b');
    expect(emapWord.hasMatch(lower), isFalse);
    expect(lower.contains('97%'), isFalse);
    expect(lower.contains('egote live'), isFalse);
    expect(lower.contains('compta4me'), isFalse);
    expect(lower.contains('€'), isFalse);
  });

  test('lib/features/about has no hardcoded 97% stat', () {
    final dir = Directory('lib/features/about');
    for (final entity in dir.listSync(recursive: true)) {
      if (entity is File && entity.path.endsWith('.dart')) {
        final content = entity.readAsStringSync();
        expect(content.contains('97%'), isFalse,
            reason: '${entity.path} still contains 97%');
      }
    }
  });

  testWidgets('AboutScreen renders journey, 7 skills and /experiences CTA',
      (WidgetTester tester) async {
    final raw = File('assets/data/about.json').readAsStringSync();
    final data = AboutData.fromJson(jsonDecode(raw) as Map<String, dynamic>);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          aboutProvider.overrideWith((ref) async => data),
        ],
        child: const MaterialApp(
          home: Scaffold(body: AboutScreen()),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(
      find.text('Relier les enjeux métier aux réalités techniques'),
      findsOneWidget,
    );
    expect(find.text('Cohérence du parcours'), findsOneWidget);
    expect(find.text('7 compétences transversales'), findsOneWidget);
    expect(find.text('Compréhension métier'), findsOneWidget);
    expect(find.text('Voir le parcours détaillé'), findsOneWidget);
    expect(find.text('Me contacter'), findsOneWidget);
  });
}
