import 'package:tour/features/content/domain/entity/content_entity.dart';

class ContentModel extends ContentEntity {
  ContentModel(
      {required super.id,
      super.title,
      super.image,
      super.description,
      super.location,
      super.date,
      super.isArchive});

  factory ContentModel.fromJson(Map<String, dynamic> json) {
    return ContentModel(
      id: json['id'],
      title: json['title'],
      image: json['image'],
      description: json['description'],
      location: json['location'],
      date: json['date'],
      isArchive: json['is_archive'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['title'] = title;
    data['image'] = image;
    data['description'] = description;
    data['location'] = location;
    data['date'] = date;
    data['is_archive'] = isArchive;
    return data;
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'image': image,
        'location': location,
        'description': description,
        'is_archive': isArchive ?? 0,
        'date': date?.toIso8601String(),
      };

  static ContentModel fromMap(Map<String, dynamic> map) => ContentModel(
      id: map['id'],
      title: map['title'],
      image: map['image'],
      description: map['description'],
      location: map['location'],
      date: DateTime.parse(map['date'] ?? "2012-02-27"),
      isArchive: map['is_archive']);
}
