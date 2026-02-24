import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:something/data_cubit.dart';
import 'dart:convert';

import 'package:something/entry.dart';

Future<List<Character>> fetch() async {
  final response = await http.get(Uri.parse('https://hp-api.onrender.com/api/characters'));
  if (response.statusCode != 200) throw Exception('Failed to load JSON');

  final decoded = jsonDecode(response.body);
  List<Character> characters = [];

  for (var character in decoded) {
    characters.add(Character.fromJson(character));
  }

  return characters;
}

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_) => DataCubit(),
        child: MainPage(),
      ),
    );
  }
}

class MainPage extends StatelessWidget {
  const MainPage({
    super.key,
  
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              TextField(onChanged: (value) => {
                
              },)
            ],
          ),
        ),
      ),
    );
  }
}
