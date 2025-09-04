part of 'content_bloc.dart';

class ContentState extends Equatable {
  final List<ContentEntity> allContents;
  const ContentState({
    this.allContents = const [],
  });

  @override
  List<Object> get props => [];

  ContentState copyWith({
    List<ContentEntity>? allContents,
    List<ContentEntity>? allContentsManager,
  }) {
    return ContentState(
      allContents: allContents ?? this.allContents,
    );
  }

  ContentError emitError(Failure error) {
    return ContentError(
      message: error,
      allContents: allContents,
    );
  }

  ContentLoaded emitLoaded() {
    return ContentLoaded(
      allContents: allContents,
    );
  }
}

class ContentError extends ContentState {
  final Failure message;
  const ContentError({
    super.allContents,
    required this.message,
  });
}

class ContentLoading extends ContentState {
  const ContentLoading({
    super.allContents,
     
  });
}

class ContentLoaded extends ContentState {
  const ContentLoaded({
    super.allContents,
     
  });
}
