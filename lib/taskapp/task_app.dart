import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_app/taskapp/task_provider.dart';

class TaskApp extends StatefulWidget {
  const TaskApp({super.key});

  @override
  State<TaskApp> createState() => _TaskAppState();
}

class _TaskAppState extends State<TaskApp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<TaskProvider>(
        builder: (_, provider, child) => Padding(
          padding: const EdgeInsets.all(16.0),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Form(
                    child: TextFormField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Enter your name",
                      ),
                      controller: provider.taskController,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ElevatedButton(
                        onPressed: () {
                          provider.addToDo(provider.taskController.text);
                        },
                        child: Text("Add")),
                  ),
                  Container(
                      height: 250,
                      width: 280,
                      decoration: BoxDecoration(border: Border.all()),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                                child: Text(
                              "======= To Do List ======",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            )),
                            Expanded(
                              child: ListView.builder(
                                  itemCount: provider.todoList.length,
                                  itemBuilder: (context, index) {
                                    final todo = provider.todoList[index];
                                    return InkWell(
                                        onTap: () {
                                          provider.addCompleted(
                                              provider.taskController.text);
                                        },
                                        child: Text(todo));
                                  }),
                            ),
                          ],
                        ),
                      )),
                  SizedBox(
                    height: 16,
                  ),
                  Container(
                      height: 250,
                      width: 280,
                      decoration: BoxDecoration(border: Border.all()),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                                child: Text(
                              "======= Completed List ======",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            )),
                            Expanded(
                              child: ListView.builder(
                                itemCount: provider.completedTask.length,
                                itemBuilder: (context, index) {
                                  final completed =
                                      provider.completedTask[index];
                                  return Text(completed);
                                },
                              ),
                            ),
                          ],
                        ),
                      )),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
