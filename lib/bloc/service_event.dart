import 'package:equatable/equatable.dart';
import '../models/service_record.dart';

abstract class ServiceEvent extends Equatable {
  const ServiceEvent();

  @override
  List<Object?> get props => [];
}

class LoadServices extends ServiceEvent {}

class AddService extends ServiceEvent {
  final ServiceRecord record;

  const AddService(this.record);

  @override
  List<Object?> get props => [record];
}

class UpdateService extends ServiceEvent {
  final ServiceRecord record;

  const UpdateService(this.record);

  @override
  List<Object?> get props => [record];
}

class DeleteService extends ServiceEvent {
  final int id;

  const DeleteService(this.id);

  @override
  List<Object?> get props => [id];
}

class SearchServices extends ServiceEvent {
  final String query;

  const SearchServices(this.query);

  @override
  List<Object?> get props => [query];
}
