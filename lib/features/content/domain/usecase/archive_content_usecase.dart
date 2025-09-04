import 'package:tour/core/utils/usecase.dart';
import 'package:tour/features/content/domain/repository/content_repository.dart';
import 'package:tour/core/errors/failure.dart';
import 'package:dartz/dartz.dart';

class ArchiveContentUseCase extends UseCase<int?, int> {
  final ContentRepository repository;

  ArchiveContentUseCase({required this.repository});

  @override
  Future<Either<Failure, int?>> call(int params) {
    return repository.archiveContent(params);
  }
}
