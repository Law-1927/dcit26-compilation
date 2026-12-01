class RandomUser {
  RandomUser({
    required this.name,
    required this.gender,
    required this.email,
    required this.picture,
    required this.street,
    required this.city,
    required this.state,
    required this.country,
    required this.postcode,
    required this.timezone,
    required this.dateOfBirth,
    required this.age,
    required this.registrationDate,
    required this.phone,
    required this.cell,
    required this.idName,
    required this.idValue,
    required this.nationality,
    required this.username,
    required this.uuid,
  });

  final String name;
  final String gender;
  final String email;
  final String picture;
  final String street;
  final String city;
  final String state;
  final String country;
  final String postcode;
  final String timezone;
  final String dateOfBirth;
  final String age;
  final String registrationDate;
  final String phone;
  final String cell;
  final String idName;
  final String idValue;
  final String nationality;
  final String username;
  final String uuid;

  factory RandomUser.fromJson(Map<String, dynamic> json) {
    String text(dynamic value) =>
        value == null ? 'Not provided' : value.toString();
    final name = json['name'] as Map<String, dynamic>? ?? {};
    final location = json['location'] as Map<String, dynamic>? ?? {};
    final street = location['street'] as Map<String, dynamic>? ?? {};
    final timezone = location['timezone'] as Map<String, dynamic>? ?? {};
    final dob = json['dob'] as Map<String, dynamic>? ?? {};
    final registered = json['registered'] as Map<String, dynamic>? ?? {};
    final id = json['id'] as Map<String, dynamic>? ?? {};
    final login = json['login'] as Map<String, dynamic>? ?? {};
    final picture = json['picture'] as Map<String, dynamic>? ?? {};

    return RandomUser(
      name:
          '${text(name['title'])} ${text(name['first'])} ${text(name['last'])}'
              .replaceAll('Not provided ', ''),
      gender: text(json['gender']),
      email: text(json['email']),
      picture: text(picture['large']),
      street: '${text(street['number'])} ${text(street['name'])}'.replaceAll(
        'Not provided ',
        '',
      ),
      city: text(location['city']),
      state: text(location['state']),
      country: text(location['country']),
      postcode: text(location['postcode']),
      timezone: text(timezone['description']),
      dateOfBirth: text(dob['date']),
      age: text(dob['age']),
      registrationDate: text(registered['date']),
      phone: text(json['phone']),
      cell: text(json['cell']),
      idName: text(id['name']).isEmpty ? 'Not provided' : text(id['name']),
      idValue: text(id['value']),
      nationality: text(json['nat']),
      username: text(login['username']),
      uuid: text(login['uuid']),
    );
  }
}
