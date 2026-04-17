import 'package:equatable/equatable.dart';

import '../../data/models/city/city.dart';

abstract class CityEvent extends Equatable {
  const CityEvent();

  @override
  List<Object?> get props => [];
}

class LoadCities extends CityEvent {
  const LoadCities();
}

class AddCity extends CityEvent {
  const AddCity({required this.city});

  final City city;

  @override
  List<Object?> get props => [city];
}

class RemoveCity extends CityEvent {
  const RemoveCity({required this.index});

  final int index;

  @override
  List<Object?> get props => [index];
}

class SelectCity extends CityEvent {
  const SelectCity({required this.index});

  final int index;

  @override
  List<Object?> get props => [index];
}

class ReorderCities extends CityEvent {
  const ReorderCities({required this.oldIndex, required this.newIndex});

  final int oldIndex;
  final int newIndex;

  @override
  List<Object?> get props => [oldIndex, newIndex];
}
