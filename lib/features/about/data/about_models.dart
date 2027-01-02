class AboutData {
  final String badge;
  final String title;
  final String subtitle;
  final List<String> introParagraphs;
  final String bridgeTitle;
  final String bridgeBody;
  final String journeyTitle;
  final String journeySubtitle;
  final List<JourneyStep> journeySteps;
  final String skillsTitle;
  final String skillsSubtitle;
  final List<TransversalSkill> transversalSkills;
  final String commitmentsTitle;
  final List<AboutCommitment> commitments;

  const AboutData({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.introParagraphs,
    required this.bridgeTitle,
    required this.bridgeBody,
    required this.journeyTitle,
    required this.journeySubtitle,
    required this.journeySteps,
    required this.skillsTitle,
    required this.skillsSubtitle,
    required this.transversalSkills,
    required this.commitmentsTitle,
    required this.commitments,
  });

  factory AboutData.fromJson(Map<String, dynamic> json) {
    final bridge = json['bridgeHighlight'] as Map<String, dynamic>;
    return AboutData(
      badge: json['badge'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      introParagraphs:
          List<String>.from(json['introParagraphs'] as List<dynamic>),
      bridgeTitle: bridge['title'] as String,
      bridgeBody: bridge['body'] as String,
      journeyTitle: json['journeyTitle'] as String,
      journeySubtitle: json['journeySubtitle'] as String,
      journeySteps: (json['journeySteps'] as List<dynamic>)
          .map((e) => JourneyStep.fromJson(e as Map<String, dynamic>))
          .toList(),
      skillsTitle: json['skillsTitle'] as String,
      skillsSubtitle: json['skillsSubtitle'] as String,
      transversalSkills: (json['transversalSkills'] as List<dynamic>)
          .map((e) => TransversalSkill.fromJson(e as Map<String, dynamic>))
          .toList(),
      commitmentsTitle: json['commitmentsTitle'] as String,
      commitments: (json['commitments'] as List<dynamic>)
          .map((e) => AboutCommitment.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class JourneyStep {
  final String id;
  final String era;
  final String title;
  final String domain;
  final String summary;
  final String contribution;

  const JourneyStep({
    required this.id,
    required this.era,
    required this.title,
    required this.domain,
    required this.summary,
    required this.contribution,
  });

  factory JourneyStep.fromJson(Map<String, dynamic> json) {
    return JourneyStep(
      id: json['id'] as String,
      era: json['era'] as String,
      title: json['title'] as String,
      domain: json['domain'] as String,
      summary: json['summary'] as String,
      contribution: json['contribution'] as String,
    );
  }
}

class TransversalSkill {
  final String id;
  final String title;
  final String description;
  final String icon;

  const TransversalSkill({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
  });

  factory TransversalSkill.fromJson(Map<String, dynamic> json) {
    return TransversalSkill(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
    );
  }
}

class AboutCommitment {
  final String title;
  final String description;

  const AboutCommitment({
    required this.title,
    required this.description,
  });

  factory AboutCommitment.fromJson(Map<String, dynamic> json) {
    return AboutCommitment(
      title: json['title'] as String,
      description: json['description'] as String,
    );
  }
}
