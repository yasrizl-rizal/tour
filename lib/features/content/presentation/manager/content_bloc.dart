import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tour/core/errors/failure.dart';
import 'package:tour/features/content/domain/entity/content_entity.dart';
import 'package:tour/features/content/domain/usecase/add_content_usecase.dart';
import 'package:tour/features/content/domain/usecase/delete_content_usecase.dart';
import 'package:tour/features/content/domain/usecase/get_a_content_usecase.dart';
import 'package:tour/features/content/domain/usecase/get_all_content_usecase.dart';
import 'package:tour/features/content/domain/usecase/archive_content_usecase.dart';
import 'package:tour/features/content/domain/usecase/unarchive_content_usecase.dart';
import 'package:tour/features/content/domain/usecase/update_content_usecase.dart';
import 'package:tour/core/utils/usecase.dart';

part 'content_event.dart';
part 'content_state.dart';

class ContentBloc extends Bloc<ContentEvent, ContentState> {
  final AddContentUseCase addContentUseCase;
  final UpdateContentUseCase updateContentUseCase;
  final DeleteContentUseCase deleteContentUseCase;
  final GetAllContentUseCase getAllContentUseCase;
  final GetAContentUseCase getAContentUseCase;
  final ArchiveContentUseCase archiveContentUseCase;
  final UnarchiveContentUseCase unarchiveContentUseCase;

  ContentBloc(
      this.addContentUseCase,
      this.updateContentUseCase,
      this.deleteContentUseCase,
      this.getAllContentUseCase,
      this.getAContentUseCase,
      this.archiveContentUseCase,
      this.unarchiveContentUseCase,)
      : super(const ContentLoading()) {
    on<GetAllContentsEvent>((event, emit) async {
      emit(ContentLoading());
      final response = await getAllContentUseCase.call(NoParams());
      response.fold(
        (l) => emit(state.emitError(l)),
        (r) => emit(
          state
              .copyWith(
                allContents: r,
              )
              .emitLoaded(),
        ),
      );
    });



    on<GetAContentEvent>((event, emit) async {
      final response = await getAContentUseCase.call(event.id);
      response.fold(
        (l) => emit(state.emitError(l)),
        (r) => emit(
          state.copyWith(
            allContents: state.allContents,
          ),
        ),
      );
    });

    on<AddContentEvent>((event, emit) async {
      emit(ContentLoading());
      final response = await addContentUseCase.call(event.params);
      response.fold(
        (l) => emit(state.emitError(l)),
        (r) => add(GetAllContentsEvent()),
      );
    });

    on<UpdateContentEvent>((event, emit) async {
      emit(ContentLoading());
      final response = await updateContentUseCase.call(event.params);
      response.fold(
        (l) => emit(state.emitError(l)),
        (r) => add(GetAllContentsEvent()),
      );
    });

    on<ArchiveContentEvent>((event, emit) async {
      emit(ContentLoading());
      final response = await archiveContentUseCase.call(event.id);
      response.fold(
        (l) => emit(state.emitError(l)),
        (r) => add(GetAllContentsEvent()),
      );
    });

    on<UnarchiveContentEvent>((event, emit) async {
      emit(ContentLoading());
      final response = await unarchiveContentUseCase.call(event.id);
      response.fold(
        (l) => emit(state.emitError(l)),
        (r) => add(GetAllContentsEvent()),
      );
    });

    on<DeleteContentEvent>((event, emit) async {
      emit(ContentLoading());
      final response = await deleteContentUseCase.call(event.id);
      response.fold(
        (l) => emit(state.emitError(l)),
        (r) => add(GetAllContentsEvent()),
      );
    });
  }
}
