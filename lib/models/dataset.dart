class Dataset {
  String name;

  Dataset({
    required this.name,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
    };
  }

  factory Dataset.fromJson(
    Map<String, dynamic> json,
  ) {
    return Dataset(
      name: json['name'] ?? '',
    );
  }
}