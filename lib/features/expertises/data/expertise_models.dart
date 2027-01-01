class ExpertiseDetail {
  final String id;
  final int order;
  final String title;
  final String tagline;
  final String icon;
  final String businessChallenge;
  final String concreteValue;
  final List<String> deliverables;
  final List<String> linkedOfferIds;
  final String linkedProjectNote;

  const ExpertiseDetail({
    required this.id,
    required this.order,
    required this.title,
    required this.tagline,
    required this.icon,
    required this.businessChallenge,
    required this.concreteValue,
    required this.deliverables,
    required this.linkedOfferIds,
    required this.linkedProjectNote,
  });

  factory ExpertiseDetail.fromJson(Map<String, dynamic> json) {
    return ExpertiseDetail(
      id: json['id'] as String,
      order: json['order'] as int,
      title: json['title'] as String,
      tagline: json['tagline'] as String,
      icon: json['icon'] as String,
      businessChallenge: json['businessChallenge'] as String,
      concreteValue: json['concreteValue'] as String,
      deliverables: List<String>.from(json['deliverables'] as List<dynamic>),
      linkedOfferIds:
          List<String>.from(json['linkedOfferIds'] as List<dynamic>),
      linkedProjectNote: json['linkedProjectNote'] as String,
    );
  }
}
