class TodoController {
    List<String> convertTodoListIntoStringList() {
    List<Map<String, dynamic>> todoMapList = taskList
        .map((item) => item.toMap())
        .toList();
    List<String> jsonTodoList = todoMapList
        .map((mapItem) => jsonEncode(mapItem))
        .toList();
    return jsonTodoList;
  }

  void saveTodoListInPref() async {
    List<String> jsonTodoList = convertTodoListIntoStringList();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setStringList(widget.userEmailKey, jsonTodoList);
  }

  /// GET LIST OF SAVED TODO FROM SHARED PREFERENCE
  /// String List -> Map List -> Todo List
  void convertStringListIntoTodoList() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> jsonTodo = prefs.getStringList(widget.userEmailKey) ?? [];
    List<dynamic> mapTodo = jsonTodo
        .map((mapItem) => jsonDecode(mapItem))
        .toList();
    List<Todo> todoList = mapTodo.map((item) => Todo.fromMap(item)).toList();
    taskList = todoList;
    setState(() {});
  }

}