import 'package:tour/core/errors/exception.dart';
import 'package:tour/core/errors/failure.dart';
import 'package:tour/features/content/data/models/content_model.dart';
import 'package:tour/features/content/domain/entity/content_entity.dart';
import 'package:tour/features/content/domain/repository/content_repository.dart';
import 'package:tour/features/content/domain/usecase/add_content_usecase.dart';
import 'package:tour/features/content/data/datasource/content_local_datasource.dart';
import 'package:tour/features/content/data/datasource/content_remote_datasource.dart';
import 'package:tour/features/content/domain/usecase/update_content_usecase.dart';
import 'package:dartz/dartz.dart';

class ContentRepositoryImpl extends ContentRepository {
  final ContentLocalDataSource localDataSource;
  final ContentRemoteDataSource remoteDataSource;

  ContentRepositoryImpl(
      {required this.localDataSource, required this.remoteDataSource});

  @override
  Future<Either<Failure, int?>> createContent(
      AddContentParams contentParams) async {
    try {
      final result = await localDataSource.addContent(ContentModel(
          id: contentParams.id,
          image: contentParams.image,
          title: contentParams.title,
          location: contentParams.location,
          description: contentParams.description,
          date: contentParams.date,
          isArchive: contentParams.isArchive));
      return Right(result);
    } on ServerException catch (e) {
      return Left(Failure(message: "${e.toString()} error"));
    }
  }

  @override
  Future<Either<Failure, ContentEntity>> getContent(String id) {
    // TODO: implement getContent
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<ContentEntity>>> getAllContents() async {
    try {
      final result = await localDataSource.getAllContents();
      return Right(result);
    } on ServerException catch (e) {
      return Left(Failure(message: "${e.toString()} error"));
    }
  }



  @override
  Future<Either<Failure, int?>> updateContent(
      UpdateContentParams contentParams) async {
    try {
      final result = await localDataSource.updateContent(ContentModel(
          id: contentParams.id,
          title: contentParams.title,
          image: contentParams.image,
          location: contentParams.location,
          description: contentParams.description,
          date: contentParams.date,
          isArchive: contentParams.isArchive));
      return Right(result);
    } on ServerException catch (e) {
      return Left(Failure(message: "${e.toString()} error"));
    }
  }

  @override
  Future<Either<Failure, int?>> deleteContent(int contentId) async {
    try {
      final result = await localDataSource.deleteContent(contentId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(Failure(message: "${e.toString()} error"));
    }
  }

  @override
  Future<Either<Failure, int?>> archiveContent(int contentId) async {
    try {
      final result = await localDataSource.archiveContent(contentId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(Failure(message: "${e.toString()} error"));
    }
  }

  @override
  Future<Either<Failure, int?>> unArchiveContent(int contentId) async {
    try {
      final result = await localDataSource.unArchiveContent(contentId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(Failure(message: "${e.toString()} error"));
    }
  }
}
