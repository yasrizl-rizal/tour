import 'package:tour/core/services/db.dart';
import 'package:tour/features/content/data/models/content_model.dart';

abstract class ContentLocalDataSource {
  Future<List<ContentModel>> getAllContents();
  Future<int?> addContent(ContentModel contentModel);
  Future<int?> updateContent(ContentModel contentModel);
  Future<int?> deleteContent(int contentId);
  Future<int?> archiveContent(int contentId);
  Future<int?> unArchiveContent(int contentId);
  Future<ContentModel?> getContentById(String id);
}

class ContentLocalDataSourceImpl extends ContentLocalDataSource {
  @override
  Future<int?> addContent(ContentModel contentModel) async {
    print("addcontent ${contentModel.toJson()}");
    final response = await DbService.instance.createContent(contentModel);

    print("addresponse ${response}");

    return response;
  }

  @override
  Future<int?> deleteContent(int contentId) async {
    final response = await DbService.instance.deleteContent(contentId);

    print("object ${response}");

    return response;
  }

  @override
  Future<int?> archiveContent(int contentId) async {
    final response = await DbService.instance.archiveContent(contentId);

    print("object ${response}");

    return response;
  }

  @override
  Future<int?> unArchiveContent(int contentId) async {
    final response = await DbService.instance.unArchiveContent(contentId);

    print("object ${response}");

    return response;
  }

  @override
  Future<List<ContentModel>> getAllContents() async {
    final response = await await DbService.instance.getContents();

    print("object ${response}");

    return response;
  }




  @override
  Future<int?> updateContent(ContentModel contentModel) async {
    final response = await DbService.instance.updateContent(contentModel);

    return response;
  }

  @override
  Future<ContentModel?> getContentById(String id) {
    // TODO: implement getContentById
    throw UnimplementedError();
  }
}
