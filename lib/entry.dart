class Character {
  const Character(this.id, this.name, this.alternateNames, this.species, this.gender, this.house, this.dateOfBirth, this.yearOfBirth, this.wizard, this.ancestry, this.eyeColour, this.hairColour, this.wand, this.patronus, this.hogwartsStudent, this.hogwartsStaff, this.actor, this.alternateActors, this.alive, this.image);

  final String id;
  final String name;
  final List<String> alternateNames;
  final String species;
  final String gender;
  final String house;
  final String? dateOfBirth;
  final int? yearOfBirth;
  final bool wizard;
  final String ancestry;
  final String eyeColour;
  final String hairColour;
  final Wand wand;
  final String patronus;
  final bool hogwartsStudent;
  final bool hogwartsStaff;
  final String actor;
  final List<String> alternateActors;
  final bool alive;
  final String image;

  factory Character.fromJson(Map<String, dynamic> json) => Character(
    json['id'],
    json['name'],
    List<String>.from(json['alternate_names']),
    json['species'],
    json['gender'],
    json['house'],
    json['dateOfBirth'],
    json['yearOfBirth'],
    json['wizard'],
    json['ancestry'],
    json['eyeColour'],
    json['hairColour'],
    Wand.fromJson(json['wand']),
    json['patronus'],
    json['hogwartsStudent'],
    json['hogwartsStaff'],
    json['actor'],
    List<String>.from(json['alternate_actors']),
    json['alive'],
    json['image'],
  );
}

class Wand {
  const Wand(this.wood, this.core, this.length);

  final String wood;
  final String core;
  final double? length;

  factory Wand.fromJson(Map<String, dynamic> json) => Wand(
    json['wood'],
    json['core'],
    (json['length'] as num?)?.toDouble(),
  );
}