import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final counterStateProvider = StateProvider<int>((ref) => 0);

class CounterWidgets extends ConsumerWidget {
  const CounterWidgets({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text("CounterApp")),
      body: Consumer(
        builder: (context, ref, child) {
          int count = ref.watch(counterStateProvider);
          return Center(child: Text(count.toString()));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
         ref.read(counterStateProvider.notifier).state++;
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
