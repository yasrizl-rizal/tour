import 'package:tour/core/utils/usecase.dart';
import 'package:tour/features/content/domain/repository/content_repository.dart';
import 'package:tour/core/errors/failure.dart';
import 'package:dartz/dartz.dart';

class UnarchiveContentUseCase extends UseCase<int?, int> {
  final ContentRepository repository;

  UnarchiveContentUseCase({required this.repository});

  @override
  Future<Either<Failure, int?>> call(int params) {
    return repository.unArchiveContent(params);
  }
}
