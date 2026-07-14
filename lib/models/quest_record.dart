import 'package:isar/isar.dart';

part 'quest_record.g.dart'; // The generated file we will create next

@collection
class QuestRecord {
  Id id = Isar.autoIncrement; // Auto-generates 1, 2, 3...
  
  late String title;
  bool isCompleted = false;
}