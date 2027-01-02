import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/about_models.dart';

final aboutProvider = FutureProvider<AboutData>(
  (ref) async {
    final raw = await rootBundle.loadString('assets/data/about.json');
    final json = jsonDecode(raw) as Map<String, dynamic>;
    return AboutData.fromJson(json);
  },
  name: 'AboutData',
);
