import 'package:get_it/get_it.dart';
import 'package:docscan_ai/core/services/database_service.dart';
import 'package:docscan_ai/core/services/storage_service.dart';
import 'package:docscan_ai/core/services/ocr_service.dart';
import 'package:docscan_ai/core/services/ocr_queue_service.dart';
import 'package:docscan_ai/core/services/image_processing_service.dart';
import 'package:docscan_ai/core/services/pdf_service.dart';
import 'package:docscan_ai/core/services/network_service.dart';
import 'package:docscan_ai/core/services/sync_service.dart';
import 'package:docscan_ai/features/document/data/datasources/document_local_datasource.dart';
import 'package:docscan_ai/features/document/data/datasources/document_local_datasource_impl.dart';
import 'package:docscan_ai/features/document/data/datasources/document_remote_datasource.dart';
import 'package:docscan_ai/features/document/data/datasources/document_remote_datasource_impl.dart';
import 'package:docscan_ai/features/document/data/repositories/document_repository_impl.dart';
import 'package:docscan_ai/features/document/domain/repositories/document_repository.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Core Services
  sl.registerLazySingleton(() => DatabaseService());
  sl.registerLazySingleton(() => StorageService());
  sl.registerLazySingleton(() => OcrService());
  sl.registerLazySingleton(() => OcrQueueService());
  sl.registerLazySingleton(() => ImageProcessingService());
  sl.registerLazySingleton(() => PdfService());
  sl.registerLazySingleton<NetworkService>(
    () => NetworkService(),
    dispose: (service) => service.dispose(),
  );

  // Sync Service
  sl.registerLazySingleton<SyncService>(
    () => SyncService(
      networkService: sl<NetworkService>(),
      databaseService: sl<DatabaseService>(),
    ),
    dispose: (service) => service.dispose(),
  );

  // Data Sources
  sl.registerLazySingleton<DocumentLocalDatasource>(
    () => DocumentLocalDatasourceImpl(database: sl()),
  );
  sl.registerLazySingleton<DocumentRemoteDatasource>(
    () => DocumentRemoteDatasourceImpl(networkService: sl()),
  );

  // Repositories
  sl.registerLazySingleton<DocumentRepository>(
    () => DocumentRepositoryImpl(
      localDatasource: sl(),
      remoteDatasource: sl(),
      networkService: sl(),
    ),
  );
}
