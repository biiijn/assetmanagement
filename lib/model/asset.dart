class Asset {
  final int? id;
  final String name;
  final String type;
  final bool isAvailable;

  Asset({this.id, required this.name, required this.type, this.isAvailable = true});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'isAvailable': isAvailable ? 1 : 0,
    };
  }

  factory Asset.fromMap(Map<String, dynamic> map) {
    return Asset(
      id: map['id'],
      name: map['name'],
      type: map['type'],
      isAvailable: map['isAvailable'] == 1,
    );
  }
}
