import 'package:cubit_estudo/presentation/count/cubit/_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CountPage extends StatelessWidget {
  const CountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contador com Cubit')),
      body: BlocBuilder<CountCubit, int>(
        builder: (context, count) => Center(child: Text('$count')),
      ),
      floatingActionButton: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            child: Icon(Icons.add),
            onPressed: () => context.read<CountCubit>().increment(),
          ),
          SizedBox(height: 4),
          FloatingActionButton(
            onPressed: () => context.read<CountCubit>().decrement(),
            child: Icon(Icons.remove),
          ),
          SizedBox(height: 4),
          FloatingActionButton(
            onPressed: () => context.read<CountCubit>().clear(),
            child: Icon(Icons.clear),
          ),
        ],
      ),
    );
  }
}
