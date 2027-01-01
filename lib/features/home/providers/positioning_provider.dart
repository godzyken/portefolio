import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/positioning_models.dart';

final positioningProvider = FutureProvider<PositioningData>(
  (ref) async {
    final jsonStr = await rootBundle.loadString('assets/data/positioning.json');
    final map = jsonDecode(jsonStr) as Map<String, dynamic>;
    return PositioningData.fromJson(map);
  },
  name: 'PositioningData',
);
