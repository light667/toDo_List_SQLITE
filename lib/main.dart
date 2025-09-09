import 'package:flutter/material.dart';
import 'package:todo_list_sqlite/data/db_helper.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ToDO App List',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(title: 'ToDo List Sqlite'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Map<String, dynamic>> _todos = [];
  final _controller = TextEditingController();

  void _addTodo() async {
    if (_controller.text.isNotEmpty) {
      await DbHelper.insert(_controller.text);
      _controller.clear();
      _fetchTodos();
    }
  }

  void _fetchTodos() async {
    final data = await DbHelper.getList();
    print("📌 Données dans la DB: $data");
    setState(() {
      _todos = data;
    });
  }

  @override
  void initState() {
    super.initState();
    _fetchTodos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: "Ajouter une tache",
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: _addTodo,
                    icon: const Icon(Icons.add),
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _todos.length,
                itemBuilder: (context, index) {
                  final todo = _todos[index];
                  return ListTile(title: Text(todo['task']));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
