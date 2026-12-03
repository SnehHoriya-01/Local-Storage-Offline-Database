class CategoryItem {
  final int? id;
  final String name;

  CategoryItem({this.id, required this.name});

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{'name': name};
    if (id != null) map['id'] = id;
    return map;
  }

  factory CategoryItem.fromMap(Map<String, dynamic> map) {
    return CategoryItem(
      id: map['id'] as int?,
      name: map['name'] as String,
    );
  }
}
