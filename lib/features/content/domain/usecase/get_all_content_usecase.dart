import 'package:tour/core/utils/usecase.dart';
import 'package:tour/features/content/domain/entity/content_entity.dart';
import 'package:tour/features/content/domain/repository/content_repository.dart';
import 'package:tour/core/errors/failure.dart';
import 'package:dartz/dartz.dart';

class GetAllContentUseCase extends UseCase<List<ContentEntity>, NoParams> {
  final ContentRepository repository;

  GetAllContentUseCase({required this.repository});

  @override
  Future<Either<Failure, List<ContentEntity>>> call(NoParams params) {
    return repository.getAllContents();
  }
}
