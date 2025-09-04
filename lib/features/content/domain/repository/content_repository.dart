import 'package:tour/features/content/domain/entity/content_entity.dart';
import 'package:tour/features/content/domain/usecase/add_content_usecase.dart';
import 'package:tour/features/content/domain/usecase/update_content_usecase.dart';
import 'package:tour/core/errors/failure.dart';
import 'package:dartz/dartz.dart';

abstract class ContentRepository {
  Future<Either<Failure, ContentEntity>> getContent(String id);
  Future<Either<Failure, List<ContentEntity>>> getAllContents();
  Future<Either<Failure, int?>> createContent(AddContentParams contentParams);
  Future<Either<Failure, int?>> updateContent(
      UpdateContentParams contentParams);
  Future<Either<Failure, int?>> deleteContent(int contentId);
  Future<Either<Failure, int?>> archiveContent(int contentId);
  Future<Either<Failure, int?>> unArchiveContent(int contentId);
}
