import 'package:equatable/equatable.dart';
import '../models/client.dart';

abstract class ClientEvent extends Equatable {
  const ClientEvent();

  @override
  List<Object?> get props => [];
}

class LoadClients extends ClientEvent {}

class AddClient extends ClientEvent {
  final Client client;

  const AddClient(this.client);

  @override
  List<Object?> get props => [client];
}

class UpdateClient extends ClientEvent {
  final Client client;

  const UpdateClient(this.client);

  @override
  List<Object?> get props => [client];
}

class DeleteClient extends ClientEvent {
  final int id;

  const DeleteClient(this.id);

  @override
  List<Object?> get props => [id];
}

class SearchClients extends ClientEvent {
  final String query;

  const SearchClients(this.query);

  @override
  List<Object?> get props => [query];
}
