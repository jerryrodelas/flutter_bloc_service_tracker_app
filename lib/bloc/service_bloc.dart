import 'package:flutter_bloc/flutter_bloc.dart';
import 'service_event.dart';
import 'service_state.dart';
import '../database/database_helper.dart';

class ServiceBloc extends Bloc<ServiceEvent, ServiceState> {
  final DatabaseHelper databaseHelper;

  ServiceBloc({required this.databaseHelper}) : super(ServiceInitial()) {
    on<LoadServices>(_onLoadServices);
    on<AddService>(_onAddService);
    on<UpdateService>(_onUpdateService);
    on<DeleteService>(_onDeleteService);
    on<SearchServices>(_onSearchServices);
  }

  Future<void> _onLoadServices(
    LoadServices event,
    Emitter<ServiceState> emit,
  ) async {
    emit(ServiceLoading());
    try {
      final records = await databaseHelper.readAllRecords();
      emit(ServiceLoaded(records));
    } catch (e) {
      emit(ServiceError('Failed to load services: ${e.toString()}'));
    }
  }

  Future<void> _onAddService(
    AddService event,
    Emitter<ServiceState> emit,
  ) async {
    try {
      await databaseHelper.create(event.record);
      final records = await databaseHelper.readAllRecords();
      emit(ServiceLoaded(records));
    } catch (e) {
      emit(ServiceError('Failed to add service: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateService(
    UpdateService event,
    Emitter<ServiceState> emit,
  ) async {
    try {
      await databaseHelper.update(event.record);
      final records = await databaseHelper.readAllRecords();
      emit(ServiceLoaded(records));
    } catch (e) {
      emit(ServiceError('Failed to update service: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteService(
    DeleteService event,
    Emitter<ServiceState> emit,
  ) async {
    try {
      await databaseHelper.delete(event.id);
      final records = await databaseHelper.readAllRecords();
      emit(ServiceLoaded(records));
    } catch (e) {
      emit(ServiceError('Failed to delete service: ${e.toString()}'));
    }
  }

  Future<void> _onSearchServices(
    SearchServices event,
    Emitter<ServiceState> emit,
  ) async {
    emit(ServiceLoading());
    try {
      final records = event.query.isEmpty
          ? await databaseHelper.readAllRecords()
          : await databaseHelper.searchRecords(event.query);
      emit(ServiceLoaded(records));
    } catch (e) {
      emit(ServiceError('Failed to search services: ${e.toString()}'));
    }
  }
}
