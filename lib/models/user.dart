/// Represents the nested `address` object returned by the API.
class Address {
  final String street;
  final String suite;
  final String city;
  final String zipcode;

  const Address({
    required this.street,
    required this.suite,
    required this.city,
    required this.zipcode,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      street: json['street'] as String? ?? '',
      suite: json['suite'] as String? ?? '',
      city: json['city'] as String? ?? '',
      zipcode: json['zipcode'] as String? ?? '',
    );
  }

  /// Human readable, comma separated representation of the address.
  String get fullAddress {
    final parts = [street, suite, city, zipcode]
        .where((part) => part.trim().isNotEmpty)
        .toList();
    return parts.join(', ');
  }
}

/// Represents a single user returned by
/// https://jsonplaceholder.typicode.com/users
class User {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final String companyName;
  final Address address;

  const User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
    required this.companyName,
    required this.address,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    final company = json['company'] as Map<String, dynamic>? ?? const {};
    final addressJson = json['address'] as Map<String, dynamic>? ?? const {};

    return User(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      username: json['username'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      website: json['website'] as String? ?? '',
      companyName: company['name'] as String? ?? '',
      address: Address.fromJson(addressJson),
    );
  }
}