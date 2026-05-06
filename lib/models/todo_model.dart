class Todo {
  final int? id;
  final String title;
  final bool isDone;

  Todo({this.id, required this.title, this.isDone = false});

  // Konversi objek → Map (untuk simpan ke DB)
  Map<String, dynamic> toMap() {
    var map = <String, dynamic>{
      'title': title,
      'isDone': isDone ? 1 : 0, // SQLite pakai int
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  // Konversi Map → objek (dari hasil query)
  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(id: map['id'], title: map['title'], isDone: map['isDone'] == 1);
  }
}
