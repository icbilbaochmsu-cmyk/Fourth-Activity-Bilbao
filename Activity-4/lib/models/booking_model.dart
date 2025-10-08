class Booking {
  final String name;
  final String email;
  final List<String> services;
  final bool marketingOptIn;
  final String role;
  final DateTime date;
  final String time; // storing time as formatted string

  Booking({
    required this.name,
    required this.email,
    required this.services,
    required this.marketingOptIn,
    required this.role,
    required this.date,
    required this.time,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'services': services,
      'marketingOptIn': marketingOptIn,
      'role': role,
      'date': date.toIso8601String(),
      'time': time,
    };
  }

  factory Booking.fromMap(Map<String, dynamic> map) {
    return Booking(
      name: map['name'],
      email: map['email'],
      services: List<String>.from(map['services']),
      marketingOptIn: map['marketingOptIn'],
      role: map['role'],
      date: DateTime.parse(map['date']),
      time: map['time'],
    );
  }
}
