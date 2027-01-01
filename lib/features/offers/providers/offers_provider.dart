import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/offer_models.dart';

final consultingOffersProvider = FutureProvider<List<ConsultingOffer>>(
  (ref) async {
    final raw = await rootBundle.loadString('assets/data/offers.json');
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => ConsultingOffer.fromJson(e as Map<String, dynamic>))
        .toList();
  },
  name: 'ConsultingOffers',
);

final consultingOfferByIdProvider =
    Provider.family<ConsultingOffer?, String>((ref, rawId) {
  final offers = ref.watch(consultingOffersProvider).asData?.value;
  if (offers == null) return null;
  final resolved = resolveOfferSlug(rawId);
  return offers.where((o) => o.id == resolved).firstOrNull;
}, name: 'ConsultingOfferById');
