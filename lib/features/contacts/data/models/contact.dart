// A trusted contact. 'id' is null until the contact is saved in the database.
class Contact {
  final int? id;
  final String name;
  final String phone;

  const Contact({
    this.id,
    required this.name,
    required this.phone,
  });

  // Database row <-> Contact
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'phone': phone,
    };
  }

  factory Contact.fromMap(Map<String, dynamic> map) {
    return Contact(
      id: map['id'] as int?,
      name: map['name'] as String,
      phone: map['phone'] as String,
    );
  }
}