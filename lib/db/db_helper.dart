import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as path;
import '../models/contact_model.dart';

class DbHelper {
  final String _createTableContact = '''create table $tblContact(
  $tblContactColId integer primary key,
  $tblContactColName text,
  $tblContactColMobile text,
  $tblContactColFavorite integer)''';

  Future<Database> _open() async {
    final root = await getDatabasesPath();
    final dbPath = path.join(root, 'contact.db');
    return openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) {
        db.execute(_createTableContact);
      },
    );
  }

  Future<int> insertContact(ContactModel contactModel) async {
    final db = await _open();
    return db.insert(tblContact, contactModel.toMap());
  }

  Future<List<ContactModel>> getAllContacts() async {
    final db = await _open();
    final List<Map<String, dynamic>> mapList = await db.query(tblContact);
    return List.generate(mapList.length, (index) => ContactModel.fromMap(mapList[index]));
  }

  Future<List<ContactModel>> getAllFavoriteContacts() async {
    final db = await _open();
    final List<Map<String, dynamic>> mapList = await db.query(tblContact, where: '$tblContactColFavorite = ?', whereArgs: [1]);
    return List.generate(mapList.length, (index) => ContactModel.fromMap(mapList[index]));
  }

  Future<int> updateContactSingleColumn(int rowId, Map<String, dynamic> map) async {
    final db = await _open();
    return db.update(tblContact, map, where: '$tblContactColId = ?', whereArgs: [rowId]);
  }

  Future<int> deleteContact(int rowId) async {
    final db = await _open();
    return db.delete(tblContact, where: '$tblContactColId = ?', whereArgs: [rowId]);
  }
}
