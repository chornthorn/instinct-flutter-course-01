import 'package:flutter/material.dart';

class CounterViewModel extends ChangeNotifier {
  int counter = 0;

  void increment() {
    counter++;
    notifyListeners();
  }

  void decrement() {
    counter--;
    notifyListeners();
  }
}

class CounterProvider extends InheritedNotifier<CounterViewModel> {
  const CounterProvider({
    super.key,
    required super.notifier,
    required super.child,
  });

  static CounterViewModel? of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<CounterProvider>()!
        .notifier;
  }
}

void main() {
  runApp(MaterialApp(home: CounterApp()));
}

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CounterProvider(notifier: CounterViewModel(), child: CounterPage());
  }
}

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text('Counter')),
      body: Center(
        child: Column(
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            SizedBox(height: 50),

            // Text(
            //   'Counter: ${CounterProvider.of(context)?.counter ?? 0}',
            //   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            // ),
            ListenableBuilder(
              listenable: CounterProvider.of(context)!,
              builder: (context, child) {
                return Text(
                  'Counter: ${CounterProvider.of(context)?.counter ?? 0}',
                );
              },
            ),

            SizedBox(height: 50),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: () {
                    CounterProvider.of(context)?.decrement();
                  },
                  label: Text('Decrement'),
                  icon: Icon(Icons.remove),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    CounterProvider.of(context)?.increment();
                  },
                  label: Text('Increment'),
                  icon: Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
