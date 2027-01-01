import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/expertise_models.dart';

final expertisesProvider = FutureProvider<List<ExpertiseDetail>>(
  (ref) async {
    final raw = await rootBundle.loadString('assets/data/expertises.json');
    final list = jsonDecode(raw) as List<dynamic>;
    final items = list
        .map((e) => ExpertiseDetail.fromJson(e as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => a.order.compareTo(b.order));
    return items;
  },
  name: 'ExpertisesList',
);
