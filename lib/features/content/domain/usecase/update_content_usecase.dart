import 'package:tour/core/utils/usecase.dart';
import 'package:tour/features/content/domain/repository/content_repository.dart';
import 'package:tour/core/errors/failure.dart';
import 'package:dartz/dartz.dart';

class UpdateContentUseCase extends UseCase<int?, UpdateContentParams> {
  final ContentRepository repository;

  UpdateContentUseCase({required this.repository});

  @override
  Future<Either<Failure, int?>> call(UpdateContentParams params) {
    return repository.updateContent(params);
  }
}

class UpdateContentParams {
  int? id;
  String? title;
  String? image;
  String? location;
  String? description;
  DateTime? date;
  int? isArchive;

  UpdateContentParams(
      {this.id,
      this.image,
      this.title,
      this.location,
      this.description,
      this.date,
      this.isArchive});
}
