import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/case_study_models.dart';

final caseStudiesProvider = FutureProvider<List<CaseStudy>>(
  (ref) async {
    final raw = await rootBundle.loadString('assets/data/case_studies.json');
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => CaseStudy.fromJson(e as Map<String, dynamic>))
        .toList();
  },
  name: 'CaseStudiesList',
);
