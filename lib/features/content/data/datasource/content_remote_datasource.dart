import 'package:tour/features/content/data/models/content_model.dart';
import 'package:tour/features/content/domain/entity/content_entity.dart';

abstract class ContentRemoteDataSource {
  Future<List<ContentModel>> getAllContents();
  Future<ContentEntity> addContent(ContentModel contentModel);
  Future<ContentEntity> updateContent(ContentModel contentModel);
  Future<ContentEntity> deleteContent(ContentModel contentModel);
  Future<ContentModel?> getContentById(String id);
}

class ContentRemoteDataSourceImpl extends ContentRemoteDataSource {
  @override
  Future<ContentEntity> addContent(ContentModel contentModel) {
    // TODO: implement addContent
    throw UnimplementedError();
  }

  @override
  Future<ContentEntity> deleteContent(ContentModel contentModel) {
    // TODO: implement deleteContent
    throw UnimplementedError();
  }

  @override
  Future<List<ContentModel>> getAllContents() {
    // TODO: implement getAllContents
    throw UnimplementedError();
  }

  @override
  Future<ContentEntity> updateContent(ContentModel contentModel) {
    // TODO: implement updateContent
    throw UnimplementedError();
  }

  @override
  Future<ContentModel?> getContentById(String id) {
    // TODO: implement getContentById
    throw UnimplementedError();
  }
}
