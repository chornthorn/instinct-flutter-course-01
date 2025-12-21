import 'package:flutter/material.dart';

class ResultCounterPage extends StatefulWidget {
  const ResultCounterPage({super.key, required this.counter});

  final int counter;

  @override
  State<ResultCounterPage> createState() => _ResultCounterPageState();
}

class _ResultCounterPageState extends State<ResultCounterPage> {
  String? _selectedFilter;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Result Counter'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('Result Counter: ${widget.counter}'),

            SizedBox(height: 20),
            Text('Selected Filter: $_selectedFilter'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final resultRoute = MaterialPageRoute<String>(
            builder: (context) => SelectFilterPage(),
          );
          final result = await Navigator.push<String>(context, resultRoute);
          if (result != null) {
            setState(() {
              _selectedFilter = "Hello";
            });
          }
        },
        child: Icon(Icons.arrow_back),
      ),
    );
  }
}

class SelectFilterPage extends StatefulWidget {
  const SelectFilterPage({super.key});

  @override
  State<SelectFilterPage> createState() => _SelectFilterPageState();
}

class _SelectFilterPageState extends State<SelectFilterPage> {
  var _filterMode = ['All', 'Featured', 'Best Sellers', 'New Arrivals'];

  String _selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Select Filter ($_selectedFilter)')),
      body: ListView.builder(
        itemCount: _filterMode.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(_filterMode[index]),
            onTap: () {
              // setState(() {
              //   _selectedFilter = _filterMode[index];
              // });

              Navigator.pop(context, _filterMode[index]);
            },
          );
        },
      ),
    );
  }
}
