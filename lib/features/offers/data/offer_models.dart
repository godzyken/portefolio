class ConsultingOffer {
  final String id;
  final String number;
  final String title;
  final String tagline;
  final String pricingLabel;
  final String contactType;
  final String icon;
  final String audience;
  final List<String> problemsSolved;
  final List<String> objectives;
  final List<String> interventions;
  final List<String> deliverables;
  final List<String> clientResponsibilities;
  final List<String> limitations;
  final List<String> steps;
  final List<String> followUps;
  final String? extraSectionTitle;
  final List<String> extraItems;
  final String? notice;

  const ConsultingOffer({
    required this.id,
    required this.number,
    required this.title,
    required this.tagline,
    required this.pricingLabel,
    required this.contactType,
    required this.icon,
    required this.audience,
    required this.problemsSolved,
    required this.objectives,
    required this.interventions,
    required this.deliverables,
    required this.clientResponsibilities,
    required this.limitations,
    required this.steps,
    required this.followUps,
    this.extraSectionTitle,
    this.extraItems = const [],
    this.notice,
  });

  factory ConsultingOffer.fromJson(Map<String, dynamic> json) {
    return ConsultingOffer(
      id: json['id'] as String,
      number: json['number'] as String,
      title: json['title'] as String,
      tagline: json['tagline'] as String,
      pricingLabel: json['pricingLabel'] as String,
      contactType: json['contactType'] as String,
      icon: json['icon'] as String,
      audience: json['audience'] as String,
      problemsSolved:
          List<String>.from(json['problemsSolved'] as List<dynamic>),
      objectives: List<String>.from(json['objectives'] as List<dynamic>),
      interventions: List<String>.from(json['interventions'] as List<dynamic>),
      deliverables: List<String>.from(json['deliverables'] as List<dynamic>),
      clientResponsibilities:
          List<String>.from(json['clientResponsibilities'] as List<dynamic>),
      limitations: List<String>.from(json['limitations'] as List<dynamic>),
      steps: List<String>.from(json['steps'] as List<dynamic>),
      followUps: List<String>.from(json['followUps'] as List<dynamic>),
      extraSectionTitle: json['extraSectionTitle'] as String?,
      extraItems: json['extraItems'] != null
          ? List<String>.from(json['extraItems'] as List<dynamic>)
          : const [],
      notice: json['notice'] as String?,
    );
  }
}

/// Compatibilité avec les anciens slugs `/tarifs/:id` et `/offres/:id`.
String resolveOfferSlug(String rawId) => switch (rawId.toLowerCase()) {
      'amoa-conseil' || 'amoa' => 'amoa-conception-fonctionnelle',
      'mobile-dev' ||
      'web-dev' ||
      'desktop-dev' ||
      'flutter' =>
        'developpement-flutter',
      'cloud-solutions' || 'architecture' => 'architecture-logicielle',
      'support-maintenance' || 'pilotage' => 'pilotage-projet',
      'diagnostic' => 'diagnostic-cadrage',
      'ia' || 'ai' => 'ia-automatisation',
      'transformation' => 'transformation-digitale',
      _ => rawId,
    };
