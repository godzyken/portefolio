import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/methodology_models.dart';

final methodologyProvider = FutureProvider<MethodologyData>(
  (ref) async {
    final raw = await rootBundle.loadString('assets/data/methodology.json');
    final map = jsonDecode(raw) as Map<String, dynamic>;
    return MethodologyData.fromJson(map);
  },
  name: 'MethodologyData',
);
