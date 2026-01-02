import 'package:cubit_estudo/presentation/count/count_page.dart';
import 'package:cubit_estudo/presentation/count/cubit/_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(create: (_) => CountCubit(), child: CountPage()),
    );
  }
}
