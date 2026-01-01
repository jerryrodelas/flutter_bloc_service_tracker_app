import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/service_record.dart';
import '../models/client.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('service_records.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';

    await db.execute('''
      CREATE TABLE service_records (
        id $idType,
        clientName $textType,
        location $textType,
        faultDescription $textType,
        resolution $textType,
        status $textType,
        createdAt $textType
      )
    ''');

    await db.execute('''
      CREATE TABLE clients (
        id $idType,
        name $textType,
        location $textType,
        createdAt $textType
      )
    ''');
  }

  Future<void> _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
      const textType = 'TEXT NOT NULL';
      
      await db.execute('''
        CREATE TABLE clients (
          id $idType,
          name $textType,
          location $textType,
          createdAt $textType
        )
      ''');
    }
  }

  // Create
  Future<ServiceRecord> create(ServiceRecord record) async {
    final db = await database;
    final id = await db.insert('service_records', record.toMap());
    return record.copyWith(id: id);
  }

  // Read single record
  Future<ServiceRecord?> readRecord(int id) async {
    final db = await database;
    final maps = await db.query(
      'service_records',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return ServiceRecord.fromMap(maps.first);
    }
    return null;
  }

  // Read all records
  Future<List<ServiceRecord>> readAllRecords() async {
    final db = await database;
    const orderBy = 'createdAt DESC';
    final result = await db.query('service_records', orderBy: orderBy);
    return result.map((map) => ServiceRecord.fromMap(map)).toList();
  }

  // Update
  Future<int> update(ServiceRecord record) async {
    final db = await database;
    return db.update(
      'service_records',
      record.toMap(),
      where: 'id = ?',
      whereArgs: [record.id],
    );
  }

  // Delete
  Future<int> delete(int id) async {
    final db = await database;
    return await db.delete(
      'service_records',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Search records
  Future<List<ServiceRecord>> searchRecords(String query) async {
    final db = await database;
    final result = await db.query(
      'service_records',
      where: 'clientName LIKE ? OR location LIKE ? OR faultDescription LIKE ? OR resolution LIKE ? OR status LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%', '%$query%', '%$query%'],
      orderBy: 'createdAt DESC',
    );
    return result.map((map) => ServiceRecord.fromMap(map)).toList();
  }

  Future<void> close() async {
    final db = await database;
    db.close();
  }

  // ==================== CLIENT CRUD OPERATIONS ====================

  // Create Client
  Future<Client> createClient(Client client) async {
    final db = await database;
    final id = await db.insert('clients', client.toMap());
    return client.copyWith(id: id);
  }

  // Read single client
  Future<Client?> readClient(int id) async {
    final db = await database;
    final maps = await db.query(
      'clients',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return Client.fromMap(maps.first);
    }
    return null;
  }

  // Read all clients
  Future<List<Client>> readAllClients() async {
    final db = await database;
    const orderBy = 'name ASC';
    final result = await db.query('clients', orderBy: orderBy);
    return result.map((map) => Client.fromMap(map)).toList();
  }

  // Update Client
  Future<int> updateClient(Client client) async {
    final db = await database;
    return db.update(
      'clients',
      client.toMap(),
      where: 'id = ?',
      whereArgs: [client.id],
    );
  }

  // Delete Client
  Future<int> deleteClient(int id) async {
    final db = await database;
    return await db.delete(
      'clients',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Search clients
  Future<List<Client>> searchClients(String query) async {
    final db = await database;
    final result = await db.query(
      'clients',
      where: 'name LIKE ? OR location LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
      orderBy: 'name ASC',
    );
    return result.map((map) => Client.fromMap(map)).toList();
  }
}
