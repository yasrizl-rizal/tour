import 'package:get_it/get_it.dart';
import 'package:tour/features/content/data/datasource/content_local_datasource.dart';
import 'package:tour/features/content/data/datasource/content_remote_datasource.dart';
import 'package:tour/features/content/data/repository/content_repository.dart';
import 'package:tour/features/content/domain/repository/content_repository.dart';
import 'package:tour/features/content/domain/usecase/add_content_usecase.dart';
import 'package:tour/features/content/domain/usecase/archive_content_usecase.dart';
import 'package:tour/features/content/domain/usecase/delete_content_usecase.dart';
import 'package:tour/features/content/domain/usecase/get_a_content_usecase.dart';
import 'package:tour/features/content/domain/usecase/get_all_content_usecase.dart';
import 'package:tour/features/content/domain/usecase/unarchive_content_usecase.dart';
import 'package:tour/features/content/domain/usecase/update_content_usecase.dart';

final sl = GetIt.I;

Future<void> init() async {
  //Use case
  sl.registerLazySingleton(() => AddContentUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetAllContentUseCase(repository: sl()));
  sl.registerLazySingleton(() => DeleteContentUseCase(repository: sl()));
  sl.registerLazySingleton(() => UpdateContentUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetAContentUseCase(repository: sl()));
  sl.registerLazySingleton(() => ArchiveContentUseCase(repository: sl()));
  sl.registerLazySingleton(() => UnarchiveContentUseCase(repository: sl()));

  //Repository
  sl.registerLazySingleton<ContentRepository>(() =>
      ContentRepositoryImpl(localDataSource: sl(), remoteDataSource: sl()));

  //Data Source
  sl.registerLazySingleton<ContentLocalDataSource>(
      () => ContentLocalDataSourceImpl());
  sl.registerLazySingleton<ContentRemoteDataSource>(
      () => ContentRemoteDataSourceImpl());

  //Data base
  // sl.registerLazySingleton(() => DbService());
}
