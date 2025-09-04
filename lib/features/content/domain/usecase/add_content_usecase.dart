import 'package:tour/core/utils/usecase.dart';
import 'package:tour/features/content/domain/repository/content_repository.dart';
import 'package:tour/core/errors/failure.dart';
import 'package:dartz/dartz.dart';

class AddContentUseCase extends UseCase<int?, AddContentParams> {
  final ContentRepository repository;

  AddContentUseCase({required this.repository});

  @override
  Future<Either<Failure, int?>> call(AddContentParams params) {
    return repository.createContent(params);
  }
}

class AddContentParams {
  int? id;
  String? title;
  String? image;
  String? location;
  String? description;
  int? isArchive;
  DateTime? date;

  AddContentParams(
      {this.id,
      this.image,
      this.title,
      this.location,
      this.description,
      this.isArchive,
      this.date});
}
