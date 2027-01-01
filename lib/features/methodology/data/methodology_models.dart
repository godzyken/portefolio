class MethodologyData {
  final String title;
  final String subtitle;
  final String pedagogicalQuote;
  final String clientInvolvementTitle;
  final String clientInvolvementIntro;
  final List<String> clientResponsibilities;
  final List<MethodologyPhase> phases;

  const MethodologyData({
    required this.title,
    required this.subtitle,
    required this.pedagogicalQuote,
    required this.clientInvolvementTitle,
    required this.clientInvolvementIntro,
    required this.clientResponsibilities,
    required this.phases,
  });

  factory MethodologyData.fromJson(Map<String, dynamic> json) {
    return MethodologyData(
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      pedagogicalQuote: json['pedagogicalQuote'] as String,
      clientInvolvementTitle: json['clientInvolvementTitle'] as String,
      clientInvolvementIntro: json['clientInvolvementIntro'] as String,
      clientResponsibilities:
          List<String>.from(json['clientResponsibilities'] as List<dynamic>),
      phases: (json['phases'] as List<dynamic>)
          .map((e) => MethodologyPhase.fromJson(e as Map<String, dynamic>))
          .toList()
        ..sort((a, b) => a.number.compareTo(b.number)),
    );
  }
}

class MethodologyPhase {
  final int number;
  final String id;
  final String title;
  final String summary;
  final String icon;
  final String godzykenRole;
  final String clientRole;
  final String deliverable;
  final String validationGate;

  const MethodologyPhase({
    required this.number,
    required this.id,
    required this.title,
    required this.summary,
    required this.icon,
    required this.godzykenRole,
    required this.clientRole,
    required this.deliverable,
    required this.validationGate,
  });

  factory MethodologyPhase.fromJson(Map<String, dynamic> json) {
    return MethodologyPhase(
      number: json['number'] as int,
      id: json['id'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String,
      icon: json['icon'] as String,
      godzykenRole: json['godzykenRole'] as String,
      clientRole: json['clientRole'] as String,
      deliverable: json['deliverable'] as String,
      validationGate: json['validationGate'] as String,
    );
  }
}
