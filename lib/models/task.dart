class Task {
  int? id;
  String name;
  bool isDone;

  Task({this.id, required this.name, this.isDone = false});

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as int?,
      name: map['name'] as String,
      isDone: (map['isDone'] as int) == 1,
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'name': name,
      'isDone': isDone ? 1 : 0,
    };
    if (id != null) map['id'] = id;
    return map;
  }
}
