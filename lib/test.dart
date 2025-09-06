import 'package:equatable/equatable.dart';

class Test extends Equatable {
  String id;
  String name;

  Test(this.name, this.id);

  @override
  List<Object?> get props => [id];
}
