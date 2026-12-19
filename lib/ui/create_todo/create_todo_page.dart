

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class CreateTodoPage extends StatefulWidget{
  const CreateTodoPage({super.key});

  @override
  State<CreateTodoPage> createState() => _CreateToDoPageState();
  }
  class _CreateToDoPageState extends State<CreateTodoPage>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:const Text('Создать задачу'),

      ),
      body: const Center(
        child: Text('Экран создания задачи'),
      ),
    );
    
  }

  }
  
