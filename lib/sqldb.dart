import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';


class sqldb{
  static Database? _dp;
  Future<Database?>get dp async{
    if(_dp == null){
      _dp = await intalDb();
      return _dp;
    }else{
      return _dp;
    }
  }


  Future<Database>intalDb()async{
    String databasepath = await getDatabasesPath();
    String path = join(databasepath,'marwan.dp');
    Database mydp = await openDatabase(path,onCreate: _oncreate,version: 6, onUpgrade: _onupgrade);
    return mydp;
  }
  _onupgrade(Database db, int oldversion, int newversion) async {
    // إذا حابب تضيف أكثر من عمود بنفس الترقية
    await db.execute("ALTER TABLE notes ADD COLUMN color TEXT");
    await db.execute("ALTER TABLE notes ADD COLUMN title TEXT");

    print("////upgrade////");
  }

  // يتم التعديل على الداتابيز عند تغيير الversion وعند التغيير فقط يتم استعداء دالة ال oncreate

  _oncreate(Database dp,int version )async{
    Batch batch =dp.batch();//تنفيذ عدة اوامر مع بعضها البعض وعشان ننشئ داتابيز اخرى
    batch.execute('''
    CREATE TABLE "notes"(
    "id" INTEGER  NOT NULL PRIMARY KEY AUTOINCREMENT,
    "note" TEXT NOT NULL
    )
    ''');batch.execute('''
    CREATE TABLE "students"(
    "id" INTEGER  NOT NULL PRIMARY KEY AUTOINCREMENT,
    "note" TEXT NOT NULL
    )
    ''');
    await batch.commit();
    print("create the database ");// وهنا تنشئ قاعدة البيانات مرة واحدة فقط عند تنفيذ اي استعلام مهما كان
    // اذا جدول واحد منستخدم excute واذا اكتر من جدول ال batch
  }

  selectdata(String sql)async{
    Database? mydp = await dp;
    List<Map> response = await mydp!.rawQuery(sql);
    return response;

  }
  insertdata(String sql)async{
    Database? mydp = await dp;
    int response = await mydp!.rawInsert(sql);
    return response;

  }
  updatedata(String sql)async{
    Database? mydp = await dp;
    int response = await mydp!.rawUpdate(sql);
    return response;

  }
  deletedata(String sql)async{
    Database? mydp = await dp;
    int response = await mydp!.rawDelete(sql);
    return response;

  }

  // دالة لحذف الداتابيز
  mydeletedatabase() async {
    String databasepath = await getDatabasesPath();
    String path = join(databasepath,'marwan.dp');
    await deleteDatabase(path);

  }





}