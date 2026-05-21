import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';

class DB {
  static Database? _db;

  static Future<Database> get _instance async {
    _db ??= await databaseFactoryFfi.openDatabase(
      join(await databaseFactoryFfi.getDatabasesPath(), 'tarefas.db'),
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, _) async {
          await db.execute('''
            CREATE TABLE tipos (id INTEGER PRIMARY KEY AUTOINCREMENT, nome TEXT NOT NULL)
          ''');
          await db.execute('''
            CREATE TABLE tarefas (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              descricao TEXT NOT NULL,
              inicio TEXT NOT NULL,
              fim TEXT NOT NULL,
              observacao TEXT,
              tipo_id INTEGER,
              FOREIGN KEY (tipo_id) REFERENCES tipos(id)
            )
          ''');
        },
      ),
    );
    return _db!;
  }

  static Future<List<Map<String, dynamic>>> getTipos() async =>
      (await _instance).query('tipos');

  static Future<void> insertTipo(String nome) async =>
      (await _instance).insert('tipos', {'nome': nome});

  static Future<void> updateTipo(int id, String nome) async =>
      (await _instance).update('tipos', {'nome': nome}, where: 'id = ?', whereArgs: [id]);

  static Future<void> deleteTipo(int id) async =>
      (await _instance).delete('tipos', where: 'id = ?', whereArgs: [id]);

  static Future<List<Map<String, dynamic>>> getTarefas() async =>
      (await _instance).rawQuery('''
        SELECT t.*, tp.nome as tipo_nome
        FROM tarefas t
        LEFT JOIN tipos tp ON t.tipo_id = tp.id
      ''');

  static Future<void> insertTarefa(Map<String, dynamic> dados) async =>
      (await _instance).insert('tarefas', dados);

  static Future<void> updateTarefa(int id, Map<String, dynamic> dados) async =>
      (await _instance).update('tarefas', dados, where: 'id = ?', whereArgs: [id]);

  static Future<void> deleteTarefa(int id) async =>
      (await _instance).delete('tarefas', where: 'id = ?', whereArgs: [id]);
}
