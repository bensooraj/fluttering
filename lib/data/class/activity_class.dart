class Activity {
  Activity({
    required this.activity,
    required this.availability,
    required this.type,
    required this.participants,
    required this.price,
    required this.accessibility,
    required this.duration,
    required this.kidFriendly,
    required this.link,
    required this.key,
  });

  final String? activity;
  final num? availability;
  final String? type;
  final num? participants;
  final num? price;
  final String? accessibility;
  final String? duration;
  final bool? kidFriendly;
  final String? link;
  final String? key;

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      activity: json["activity"],
      availability: json["availability"],
      type: json["type"],
      participants: json["participants"],
      price: json["price"],
      accessibility: json["accessibility"],
      duration: json["duration"],
      kidFriendly: json["kidFriendly"],
      link: json["link"],
      key: json["key"],
    );
  }

  Map<String, dynamic> toJson() => {
    "activity": activity,
    "availability": availability,
    "type": type,
    "participants": participants,
    "price": price,
    "accessibility": accessibility,
    "duration": duration,
    "kidFriendly": kidFriendly,
    "link": link,
    "key": key,
  };

  @override
  String toString() {
    return "$activity, $availability, $type, $participants, $price, $accessibility, $duration, $kidFriendly, $link, $key, ";
  }
}
