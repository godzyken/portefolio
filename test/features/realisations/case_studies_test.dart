import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portefolio/features/realisations/data/case_study_models.dart';
import 'package:portefolio/features/realisations/providers/case_studies_provider.dart';
import 'package:portefolio/features/realisations/views/screens/case_study_detail_screen.dart';
import 'package:portefolio/features/realisations/views/screens/realisations_screen.dart';

void main() {
  test('case_studies.json covers real statuses and excludes private items', () {
    final raw = File('assets/data/case_studies.json').readAsStringSync();
    final list = jsonDecode(raw) as List<dynamic>;
    final studies =
        list.map((e) => CaseStudy.fromJson(e as Map<String, dynamic>)).toList();

    expect(studies.length, 5);

    for (final s in studies) {
      expect(s.title, isNotEmpty);
      expect(s.sector, isNotEmpty);
      expect(s.context, isNotEmpty);
      expect(s.initialProblem, isNotEmpty);
      expect(s.objectives, isNotEmpty);
      expect(s.amoaAnalysis, isNotEmpty);
      expect(s.proposedArchitecture, isNotEmpty);
      expect(s.technologies, isNotEmpty);
      expect(s.features, isNotEmpty);
      expect(s.difficulties, isNotEmpty);
      expect(s.progressStatus, isNotEmpty);
      expect(s.lessons, isNotEmpty);
      expect(s.perspectives, isNotEmpty);
    }

    final egote = studies.firstWhere((s) => s.id == 'egote-services');
    expect(egote.statusType, CaseStudyCategory.inDevelopment);

    final battrack = studies.firstWhere((s) => s.id == 'bat-track');
    expect(battrack.statusType, CaseStudyCategory.inDevelopment);
    expect(battrack.progressStatus.toLowerCase(), contains('simul'));

    final btp = studies.firstWhere((s) => s.id == 'etude-cas-btp-proximite');
    expect(btp.statusType, CaseStudyCategory.caseStudyAnonymized);

    final lower = raw.toLowerCase();
    final emapWord = RegExp(r'\bemap(?:[-_](?:82|services))?\b');
    expect(emapWord.hasMatch(lower), isFalse);
    expect(lower.contains('emap-82'), isFalse);
    expect(lower.contains('egote live'), isFalse);
    expect(lower.contains('compta4me'), isFalse);
    expect(lower.contains('120+'), isFalse);
    expect(lower.contains('210%'), isFalse);
    expect(lower.contains('1114%'), isFalse);
    expect(lower.contains('185%'), isFalse);
    expect(lower.contains('240%'), isFalse);
  });

  test('experiences.json has anonymized EMAP-82 entry', () {
    final raw = File('assets/data/experiences.json').readAsStringSync();
    final lower = raw.toLowerCase();
    final emapWord = RegExp(r'\bemap(?:[-_](?:82|services))?\b');
    expect(emapWord.hasMatch(lower), isFalse);
    expect(lower.contains('emap-82'), isFalse);
    expect(lower.contains('tarn-et-garonne'), isFalse);
  });

  test('projects.json is anonymized and purged of simulated KPIs', () {
    final raw = File('assets/data/projects.json').readAsStringSync();
    final decoded = jsonDecode(raw) as List<dynamic>;
    expect(decoded, isNotEmpty);

    final lower = raw.toLowerCase();
    final emapWord = RegExp(r'\bemap(?:[-_](?:82|services))?\b');
    expect(emapWord.hasMatch(lower), isFalse);
    expect(lower.contains('emap-82'), isFalse);
    expect(lower.contains('donnéesfinancières'), isFalse);
    expect(lower.contains('egote live'), isFalse);
    expect(lower.contains('compta4me'), isFalse);
    expect(lower.contains('1114%'), isFalse);
    expect(lower.contains('"roi": "210%"'), isFalse);
    expect(lower.contains('"roi": "185%"'), isFalse);
    expect(lower.contains('"roi": "240%"'), isFalse);
    expect(lower.contains('"clients": "120+"'), isFalse);
  });

  test('analytics, project data, section managers and avatar context are clean',
      () {
    const filesToCheck = [
      'lib/features/projets/data/analytics_repository.dart',
      'lib/features/projets/data/project_data.dart',
      'lib/features/projets/providers/analytics_providers.dart',
      'lib/features/generator/services/section_manager.dart',
      'lib/features/generator/services/experience_section_manager.dart',
      'lib/features/avatar/services/avatar_context_builder.dart',
    ];

    final emapWord = RegExp(r'\bemap(?:[-_](?:82|services))?\b');
    for (final path in filesToCheck) {
      final lower = File(path).readAsStringSync().toLowerCase();
      expect(emapWord.hasMatch(lower), isFalse, reason: '$path contains emap');
      expect(lower.contains('tarn-et-garonne'), isFalse,
          reason: '$path contains tarn-et-garonne');
    }
  });

  testWidgets('RealisationsScreen renders 4 status sections and cards',
      (WidgetTester tester) async {
    final raw = File('assets/data/case_studies.json').readAsStringSync();
    final studies = (jsonDecode(raw) as List<dynamic>)
        .map((e) => CaseStudy.fromJson(e as Map<String, dynamic>))
        .toList();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          caseStudiesProvider.overrideWith((ref) async => studies),
        ],
        child: const MaterialApp(
          home: Scaffold(body: RealisationsScreen()),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('Projets opérationnels'), findsOneWidget);
    expect(find.text('Projets en développement'), findsOneWidget);
    expect(find.text('Prototypes et démonstrateurs'), findsOneWidget);
    expect(find.text('Études de cas anonymisées'), findsOneWidget);
    expect(find.text('Egote Services'), findsOneWidget);
    expect(find.text('BatTrack'), findsOneWidget);
    expect(
      find.text('Étude de cas — Service BTP de proximité'),
      findsOneWidget,
    );
  });

  testWidgets('CaseStudyDetailScreen displays all 13 rubrics',
      (WidgetTester tester) async {
    final raw = File('assets/data/case_studies.json').readAsStringSync();
    final studies = (jsonDecode(raw) as List<dynamic>)
        .map((e) => CaseStudy.fromJson(e as Map<String, dynamic>))
        .toList();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          caseStudiesProvider.overrideWith((ref) async => studies),
        ],
        child: const MaterialApp(
          home: Scaffold(
            body: CaseStudyDetailScreen(studyId: 'etude-cas-btp-proximite'),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(
      find.text('Étude de cas — Service BTP de proximité'),
      findsOneWidget,
    );
    expect(find.textContaining('Secteur d’activité'), findsOneWidget);
    expect(find.text('01 · CONTEXTE'), findsOneWidget);
    expect(find.text('02 · PROBLÈME INITIAL'), findsOneWidget);
    expect(find.text('03 · OBJECTIFS'), findsOneWidget);
    expect(find.text('04 · ANALYSE AMOA'), findsOneWidget);
    expect(find.text('05 · ARCHITECTURE PROPOSÉE'), findsOneWidget);
    expect(find.text('06 · TECHNOLOGIES UTILISÉES'), findsOneWidget);
    expect(find.text('07 · FONCTIONNALITÉS DÉVELOPPÉES'), findsOneWidget);
    expect(find.text('08 · DIFFICULTÉS RENCONTRÉES'), findsOneWidget);
    expect(find.text('09 · ÉTAT D’AVANCEMENT RÉEL'), findsOneWidget);
    expect(find.text('10 · ENSEIGNEMENTS'), findsOneWidget);
    expect(find.text('11 · PERSPECTIVES'), findsOneWidget);
  });
}
