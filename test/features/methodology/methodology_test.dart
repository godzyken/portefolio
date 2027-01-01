import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:portefolio/features/methodology/data/methodology_models.dart';

void main() {
  test('methodology.json defines 7 phases, 8 client duties and AMOA callout',
      () {
    final raw = File('assets/data/methodology.json').readAsStringSync();
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final data = MethodologyData.fromJson(json);

    expect(data.phases.length, 7);
    expect(data.clientResponsibilities.length, 8);
    expect(
      data.pedagogicalQuote,
      contains("L'AMOA organise cette convergence"),
    );

    final phaseTitles = data.phases.map((p) => p.title).toList();
    expect(phaseTitles, [
      'Découverte',
      'Diagnostic',
      'Cadrage',
      'Conception',
      'Réalisation',
      'Validation',
      'Livraison et évolution',
    ]);
  });
}
