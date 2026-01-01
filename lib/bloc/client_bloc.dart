import 'package:flutter_bloc/flutter_bloc.dart';
import '../database/database_helper.dart';
import 'client_event.dart';
import 'client_state.dart';

class ClientBloc extends Bloc<ClientEvent, ClientState> {
  final DatabaseHelper databaseHelper;

  ClientBloc({required this.databaseHelper}) : super(ClientInitial()) {
    on<LoadClients>(_onLoadClients);
    on<AddClient>(_onAddClient);
    on<UpdateClient>(_onUpdateClient);
    on<DeleteClient>(_onDeleteClient);
    on<SearchClients>(_onSearchClients);
  }

  Future<void> _onLoadClients(
    LoadClients event,
    Emitter<ClientState> emit,
  ) async {
    try {
      emit(ClientLoading());
      final clients = await databaseHelper.readAllClients();
      emit(ClientLoaded(clients));
    } catch (e) {
      emit(ClientError('Failed to load clients: ${e.toString()}'));
    }
  }

  Future<void> _onAddClient(
    AddClient event,
    Emitter<ClientState> emit,
  ) async {
    try {
      await databaseHelper.createClient(event.client);
      final clients = await databaseHelper.readAllClients();
      emit(ClientLoaded(clients));
    } catch (e) {
      emit(ClientError('Failed to add client: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateClient(
    UpdateClient event,
    Emitter<ClientState> emit,
  ) async {
    try {
      await databaseHelper.updateClient(event.client);
      final clients = await databaseHelper.readAllClients();
      emit(ClientLoaded(clients));
    } catch (e) {
      emit(ClientError('Failed to update client: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteClient(
    DeleteClient event,
    Emitter<ClientState> emit,
  ) async {
    try {
      await databaseHelper.deleteClient(event.id);
      final clients = await databaseHelper.readAllClients();
      emit(ClientLoaded(clients));
    } catch (e) {
      emit(ClientError('Failed to delete client: ${e.toString()}'));
    }
  }

  Future<void> _onSearchClients(
    SearchClients event,
    Emitter<ClientState> emit,
  ) async {
    try {
      emit(ClientLoading());
      final clients = event.query.isEmpty
          ? await databaseHelper.readAllClients()
          : await databaseHelper.searchClients(event.query);
      emit(ClientLoaded(clients));
    } catch (e) {
      emit(ClientError('Failed to search clients: ${e.toString()}'));
    }
  }
}
