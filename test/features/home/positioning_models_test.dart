import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:portefolio/features/home/data/positioning_models.dart';

void main() {
  test('positioning.json loads cleanly and satisfies content constraints', () {
    final raw = File('assets/data/positioning.json').readAsStringSync();
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final data = PositioningData.fromJson(json);

    expect(data.brand, 'Godzyken');
    expect(data.problems.length, 7);
    expect(data.valueChain.length, 9);
    expect(data.expertises.length, 6);
    expect(data.featuredProjects.length, 3);

    // Probité & confidentialité
    final lower = raw.toLowerCase();
    expect(lower.contains('emap'), isFalse);
    expect(lower.contains('emap-82'), isFalse);
    expect(lower.contains('egote live'), isFalse);
    expect(lower.contains('compta4me'), isFalse);
    expect(lower.contains('120+'), isFalse);
    expect(lower.contains('210%'), isFalse);
    expect(lower.contains('1114%'), isFalse);
    expect(lower.contains('97%'), isFalse);
    expect(lower.contains('€'), isFalse);
  });
}
