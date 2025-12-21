import 'package:flutter/material.dart';
import 'package:instinct_mobile/screens/about_state_widget.dart';
import 'package:instinct_mobile/screens/home_screen.dart';
import 'package:instinct_mobile/screens/result_counter_page.dart';
import 'package:instinct_mobile/widgets/custom_button.dart';
import 'package:instinct_mobile/widgets/display_counter.dart';

class DemoPage extends StatefulWidget {
  DemoPage({super.key, required this.defaultCounter});

  final int defaultCounter;

  @override
  State<DemoPage> createState() => _DemoPageState();
}

class _DemoPageState extends State<DemoPage> {
  int _counter = 0;

  void _incrementCounter() {
    _counter++;

    setState(() {});
  }

  @override
  void initState() {
    _counter = widget.defaultCounter;

    super.initState();
  }

  @override
  void didChangeDependencies() {
    print('DemoPage didChangeDependencies: $_counter');
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    print('DemoPage build');

    return CustomScaffold(
      title: "Counter: $_counter",
      child: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const SizedBox(height: 32),
            DisplayCounter(counter: _counter),
            const SizedBox(height: 32),

            CustomButton(
              label: 'Increment',
              onPressed: _incrementCounter,
              width: 250,
            ),
            const SizedBox(height: 16),
            CustomButton(
              label: 'Open Dialog',
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Alert'),
                    content: Text('Are you sure you want to open the dialog?'),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text('Cancel'),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            CustomButton(
              label: 'Go to next page',
              onPressed: () {
                final resultRoute = MaterialPageRoute(
                  builder: (_) => ResultCounterPage(counter: _counter),
                );

                Navigator.pushReplacement(context, resultRoute);
              },
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
