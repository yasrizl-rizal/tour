part of 'content_bloc.dart';

class ContentEvent extends Equatable {
  const ContentEvent();

  @override
  List<Object> get props => [];
}

class AddContentEvent extends ContentEvent {
  final AddContentParams params;

  const AddContentEvent({required this.params});
}

class UpdateContentEvent extends ContentEvent {
  final UpdateContentParams params;

  const UpdateContentEvent({required this.params});
}

class DeleteContentEvent extends ContentEvent {
  final int id;
  const DeleteContentEvent({required this.id});
}

class ArchiveContentEvent extends ContentEvent {
  final int id;
  const ArchiveContentEvent({required this.id});
}

class UnarchiveContentEvent extends ContentEvent {
  final int id;
  const UnarchiveContentEvent({required this.id});
}

class GetAllContentsEvent extends ContentEvent {}

class GetAContentEvent extends ContentEvent {
  final String id;
  const GetAContentEvent({required this.id});
}
