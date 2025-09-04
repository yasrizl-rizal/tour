class ContentEntity {
  int? id;
  String? title;
  String? image;
  String? description;
  String? location;
  int? isArchive;
  DateTime? date;
  ContentEntity(
      {this.id,
      this.title,
      this.image,
      this.description,
      this.location,
      this.isArchive,
      this.date});
}
