import 'package:uuid/uuid.dart';

class Player {
  final String name ;
  final String id;
  final int score;

  Player({required this.name, required this.score,String? id}) :  id = id ?? Uuid().v4();
}
