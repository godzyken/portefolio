class PositioningData {
  final String brand;
  final String role;
  final String tagline;
  final HeroContent hero;
  final List<ClientProblem> problems;
  final List<ValueChainStep> valueChain;
  final List<ExpertiseSummary> expertises;
  final List<FeaturedCaseStudy> featuredProjects;

  const PositioningData({
    required this.brand,
    required this.role,
    required this.tagline,
    required this.hero,
    required this.problems,
    required this.valueChain,
    required this.expertises,
    required this.featuredProjects,
  });

  factory PositioningData.fromJson(Map<String, dynamic> json) {
    return PositioningData(
      brand: json['brand'] as String,
      role: json['role'] as String,
      tagline: json['tagline'] as String,
      hero: HeroContent.fromJson(json['hero'] as Map<String, dynamic>),
      problems: (json['problems'] as List<dynamic>)
          .map((e) => ClientProblem.fromJson(e as Map<String, dynamic>))
          .toList(),
      valueChain: (json['valueChain'] as List<dynamic>)
          .map((e) => ValueChainStep.fromJson(e as Map<String, dynamic>))
          .toList(),
      expertises: (json['expertises'] as List<dynamic>)
          .map((e) => ExpertiseSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      featuredProjects: (json['featuredProjects'] as List<dynamic>)
          .map((e) => FeaturedCaseStudy.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class HeroContent {
  final String title;
  final String subtitle;
  final List<String> pillars;
  final String primaryCtaLabel;
  final String primaryCtaRoute;
  final String secondaryCtaLabel;
  final String secondaryCtaRoute;

  const HeroContent({
    required this.title,
    required this.subtitle,
    required this.pillars,
    required this.primaryCtaLabel,
    required this.primaryCtaRoute,
    required this.secondaryCtaLabel,
    required this.secondaryCtaRoute,
  });

  factory HeroContent.fromJson(Map<String, dynamic> json) {
    return HeroContent(
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      pillars: List<String>.from(json['pillars'] as List<dynamic>),
      primaryCtaLabel: json['primaryCtaLabel'] as String,
      primaryCtaRoute: json['primaryCtaRoute'] as String,
      secondaryCtaLabel: json['secondaryCtaLabel'] as String,
      secondaryCtaRoute: json['secondaryCtaRoute'] as String,
    );
  }
}

class ClientProblem {
  final String id;
  final String title;
  final String description;
  final String icon;

  const ClientProblem({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
  });

  factory ClientProblem.fromJson(Map<String, dynamic> json) {
    return ClientProblem(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
    );
  }
}

class ValueChainStep {
  final int step;
  final String id;
  final String title;
  final String summary;
  final String deliverable;
  final String targetRoute;

  const ValueChainStep({
    required this.step,
    required this.id,
    required this.title,
    required this.summary,
    required this.deliverable,
    required this.targetRoute,
  });

  factory ValueChainStep.fromJson(Map<String, dynamic> json) {
    return ValueChainStep(
      step: json['step'] as int,
      id: json['id'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String,
      deliverable: json['deliverable'] as String,
      targetRoute: json['targetRoute'] as String,
    );
  }
}

class ExpertiseSummary {
  final String id;
  final String title;
  final String summary;
  final String icon;
  final String offerSlug;

  const ExpertiseSummary({
    required this.id,
    required this.title,
    required this.summary,
    required this.icon,
    required this.offerSlug,
  });

  factory ExpertiseSummary.fromJson(Map<String, dynamic> json) {
    return ExpertiseSummary(
      id: json['id'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String,
      icon: json['icon'] as String,
      offerSlug: json['offerSlug'] as String,
    );
  }
}

enum CaseStudyStatus {
  operational,
  inDevelopment,
  prototype,
  caseStudyAnonymized;

  static CaseStudyStatus fromKey(String key) => switch (key) {
        'operational' => CaseStudyStatus.operational,
        'in_development' => CaseStudyStatus.inDevelopment,
        'prototype' => CaseStudyStatus.prototype,
        'case_study_anonymized' => CaseStudyStatus.caseStudyAnonymized,
        _ => CaseStudyStatus.inDevelopment,
      };
}

class FeaturedCaseStudy {
  final String id;
  final String title;
  final String sector;
  final String statusLabel;
  final CaseStudyStatus statusType;
  final String context;
  final String businessNeed;
  final String problem;
  final String workDone;
  final List<String> techChoices;
  final List<String> features;
  final String currentState;
  final String lessons;

  const FeaturedCaseStudy({
    required this.id,
    required this.title,
    required this.sector,
    required this.statusLabel,
    required this.statusType,
    required this.context,
    required this.businessNeed,
    required this.problem,
    required this.workDone,
    required this.techChoices,
    required this.features,
    required this.currentState,
    required this.lessons,
  });

  factory FeaturedCaseStudy.fromJson(Map<String, dynamic> json) {
    return FeaturedCaseStudy(
      id: json['id'] as String,
      title: json['title'] as String,
      sector: json['sector'] as String,
      statusLabel: json['statusLabel'] as String,
      statusType: CaseStudyStatus.fromKey(json['statusType'] as String),
      context: json['context'] as String,
      businessNeed: json['businessNeed'] as String,
      problem: json['problem'] as String,
      workDone: json['workDone'] as String,
      techChoices: List<String>.from(json['techChoices'] as List<dynamic>),
      features: List<String>.from(json['features'] as List<dynamic>),
      currentState: json['currentState'] as String,
      lessons: json['lessons'] as String,
    );
  }
}
