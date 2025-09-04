import 'package:tour/core/utils/usecase.dart';
import 'package:tour/features/content/domain/entity/content_entity.dart';
import 'package:tour/features/content/domain/repository/content_repository.dart';
import 'package:tour/core/errors/failure.dart';
import 'package:dartz/dartz.dart';

class GetAContentUseCase extends UseCase<ContentEntity?, String> {
  final ContentRepository repository;

  GetAContentUseCase({required this.repository});

  @override
  Future<Either<Failure, ContentEntity?>> call(String params) {
    return repository.getContent(params);
  }
}
