import 'package:gualotuna_juan_7a_app/database/database_helper.dart';
import 'package:gualotuna_juan_7a_app/models/student_model.dart';

class StudentDao {
  final database = DatabaseHelper.instance.db;

  Future<List<StudentModel>> readAll() async {
    final data = await database.query('STUDENTS');
    return data.map((e) => StudentModel.fromMap(e)).toList();
  }

  Future<int> insert(StudentModel studentModel) async {
    return await database.insert('STUDENTS', studentModel.toMap());
  }

  Future<void> update(StudentModel studentModel) async {
    await database.update(
      'STUDENTS',
      studentModel.toMap(),
      where: 'id = ?',
      whereArgs: [studentModel.id],
    );
  }

  Future<void> delete(StudentModel studentModel) async {
    await database.delete(
      'STUDENTS',
      where: 'id = ?',
      whereArgs: [studentModel.id],
    );
  }
}
