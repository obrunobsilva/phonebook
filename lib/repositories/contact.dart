import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

final String contactTable = "contactTable";
final String idColumn = "idColumn";
final String nameColumn = "nameColumn";
final String emailColumn = "emailColumn";
final String phoneColumn = "phoneColumn";
final String imgColumn = "imgColumn";

class Contact {
  static final Contact _instance = Contact.internal();
  factory Contact() => _instance;
  Contact.internal();
  Database? _db;
  Future<Database> get db async {
    if (_db != null) {
      return _db!;
    } else {
      _db = await initDb();
      return _db!;
    }
  }

  Future<Database> initDb() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, "contactsnew.db");

    return await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int newerVersion) async {
        await db.execute(
          "CREATE TABLE $contactTable($idColumn INTEGER PRIMARY KEY, $nameColumn TEXT, $emailColumn TEXT, $phoneColumn TEXT, $imgColumn TEXT)",
        );
      },
    );
  }

  Future<ContactStorage> saveContact(ContactStorage contactStorage) async {
    Database dbContact = await db;
    contactStorage.id = await dbContact.insert(
      contactTable,
      contactStorage.toMap(),
    );
    return contactStorage;
  }

  Future<ContactStorage?> getContact(int id) async {
    Database dbContact = await db;
    List<Map> maps = await dbContact.query(
      contactTable,
      columns: [idColumn, nameColumn, emailColumn, phoneColumn, imgColumn],
      where: "$idColumn = ?",
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return ContactStorage.fromMap(maps.first as Map<String, dynamic>);
    } else {
      return null;
    }
  }

  Future<int> deleteContact(int id) async {
    Database dbContact = await db;
    return await dbContact.delete(
      contactTable,
      where: "$idColumn = ?",
      whereArgs: [id],
    );
  }

  Future<int> updateContact(ContactStorage contactStorage) async {
    Database dbContact = await db;
    return await dbContact.update(
      contactTable,
      contactStorage.toMap(),
      where: "$idColumn = ?",
      whereArgs: [contactStorage.id],
    );
  }

  Future<List<ContactStorage>> getAllContacts() async {
    Database dbContact = await db;
    List<Map<String, dynamic>> listMap = await dbContact.rawQuery(
      "SELECT * FROM $contactTable",
    );

    List<ContactStorage> listContact = [];
    for (var m in listMap) {
      listContact.add(ContactStorage.fromMap(m));
    }
    return listContact;
  }

  Future<int> getNumber() async {
    Database dbContact = await db;
    return Sqflite.firstIntValue(
          await dbContact.rawQuery("SELECT COUNT(*) FROM $contactTable"),
        ) ??
        0;
  }

  Future close() async {
    Database dbContact = await db;
    dbContact.close();
  }
}

class ContactStorage {
  int? id;
  String name;
  String email;
  String phone;
  String img;

  ContactStorage({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.img,
  });

  ContactStorage.fromMap(Map<String, dynamic> map)
    : id = map[idColumn],
      name = map[nameColumn],
      email = map[emailColumn],
      phone = map[phoneColumn],
      img = map[imgColumn];

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      nameColumn: name,
      emailColumn: email,
      phoneColumn: phone,
      imgColumn: img,
    };
    if (id != null) {
      map[idColumn] = id;
    }
    return map;
  }

  @override
  String toString() {
    return "ContactStorage(id: $id, name: $name, email: $email, phone: $phone, img: $img)";
  }
}
