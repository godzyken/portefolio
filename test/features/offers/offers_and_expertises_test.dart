import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:portefolio/features/expertises/data/expertise_models.dart';
import 'package:portefolio/features/offers/data/offer_models.dart';

void main() {
  test('offers.json contains 7 complete "Sur devis" offers without prices', () {
    final raw = File('assets/data/offers.json').readAsStringSync();
    final list = jsonDecode(raw) as List<dynamic>;
    final offers = list
        .map((e) => ConsultingOffer.fromJson(e as Map<String, dynamic>))
        .toList();

    expect(offers.length, 7);
    final ids = offers.map((o) => o.id).toSet();

    for (final offer in offers) {
      expect(offer.pricingLabel, 'Sur devis');
      expect(offer.audience, isNotEmpty);
      expect(offer.problemsSolved, isNotEmpty);
      expect(offer.objectives, isNotEmpty);
      expect(offer.interventions, isNotEmpty);
      expect(offer.deliverables, isNotEmpty);
      expect(offer.clientResponsibilities, isNotEmpty);
      expect(offer.limitations, isNotEmpty);
      expect(offer.steps, isNotEmpty);
      expect(offer.followUps, isNotEmpty);
      for (final followUp in offer.followUps) {
        expect(ids.contains(followUp), isTrue,
            reason: 'Unknown followUp id "$followUp" in ${offer.id}');
      }
    }

    // Garde-fous obligatoires
    final amoa =
        offers.firstWhere((o) => o.id == 'amoa-conception-fonctionnelle');
    expect(amoa.notice, contains('ne se substitue pas aux décisions métier'));

    final archi = offers.firstWhere((o) => o.id == 'architecture-logicielle');
    expect(archi.notice, contains('sans justification métier et technique'));

    final ia = offers.firstWhere((o) => o.id == 'ia-automatisation');
    expect(
        ia.limitations.join(' ').toLowerCase(), contains('validation humaine'));
    expect(ia.limitations.join(' ').toLowerCase(), contains('coûts'));
    expect(ia.limitations.join(' ').toLowerCase(), contains('confidentialité'));

    // Aucun tarif ni fuite
    final lower = raw.toLowerCase();
    expect(lower.contains('€'), isFalse);
    expect(lower.contains('tjm'), isFalse);
    expect(lower.contains('portage'), isFalse);
    expect(lower.contains('emap'), isFalse);
    expect(lower.contains('egote live'), isFalse);
    expect(lower.contains('compta4me'), isFalse);
  });

  test('expertises.json links 6 unified expertises to valid offers', () {
    final offersRaw = File('assets/data/offers.json').readAsStringSync();
    final validOfferIds = (jsonDecode(offersRaw) as List<dynamic>)
        .map((e) => (e as Map<String, dynamic>)['id'] as String)
        .toSet();

    final raw = File('assets/data/expertises.json').readAsStringSync();
    final list = jsonDecode(raw) as List<dynamic>;
    final expertises = list
        .map((e) => ExpertiseDetail.fromJson(e as Map<String, dynamic>))
        .toList();

    expect(expertises.length, 6);
    for (final exp in expertises) {
      expect(exp.linkedOfferIds, isNotEmpty);
      for (final id in exp.linkedOfferIds) {
        expect(validOfferIds.contains(id), isTrue,
            reason: 'Expertise ${exp.id} links to unknown offer $id');
      }
    }

    final lower = raw.toLowerCase();
    expect(lower.contains('€'), isFalse);
    expect(lower.contains('emap-82'), isFalse);
    expect(lower.contains('egote live'), isFalse);
    expect(lower.contains('compta4me'), isFalse);
  });

  test('legacy offer slugs map cleanly to new offer IDs', () {
    expect(resolveOfferSlug('amoa-conseil'), 'amoa-conception-fonctionnelle');
    expect(resolveOfferSlug('mobile-dev'), 'developpement-flutter');
    expect(resolveOfferSlug('web-dev'), 'developpement-flutter');
    expect(resolveOfferSlug('desktop-dev'), 'developpement-flutter');
    expect(resolveOfferSlug('cloud-solutions'), 'architecture-logicielle');
    expect(resolveOfferSlug('support-maintenance'), 'pilotage-projet');
  });
}
