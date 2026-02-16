import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isImage1 = true;
  int _counter = 0;
  bool _isDark = false;

  void _incrementBy(int value) {
    setState(() {
      _counter += value;
    });
  }

  void _decrement() {
    if (_counter == 0) return;
    setState(() {
      final newValue = _counter - 1;
      _counter = newValue < 0 ? 0 : newValue;
    });
  }

  void _resetCounter() {
    if (_counter == 0) return;
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'The Counter Button and Image Toggle & Animation',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue, brightness: Brightness.light),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue, brightness: Brightness.dark),
        useMaterial3: true,
      ),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).primaryColorLight,
          title: Text('Counter Button and Image Toggle'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 600),
                transitionBuilder: (child, animation) =>
                    FadeTransition(opacity: animation, child: child),
                child: isImage1
                    ? Image.asset(
                        'images/image1.png',
                        key: const ValueKey('image1'),
                        width: 300,
                        height: 300,
                      )
                    : Image.asset(
                        'images/image2.png',
                        key: const ValueKey('image2'),
                        width: 300,
                        height: 300,
                      ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    isImage1 = !isImage1;
                  });
                },
                child: Text('Toggle Image'),
              ),
              const Text(
                'Your current step:',
              ),
              Text(
                '$_counter',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.blue,
                    ),
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => _incrementBy(1),
                    child: const Text('+1'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () => _incrementBy(5),
                    child: const Text('+5'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () => _incrementBy(10),
                    child: const Text('+10'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: _counter > 0 ? _decrement : null,
                    child: const Text('-1'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: _counter > 0 ? _resetCounter : null,
                    child: const Text('Reset'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Dark mode'),
                  const SizedBox(width: 8),
                  Switch(
                    value: _isDark,
                    onChanged: (val) {
                      setState(() {
                        _isDark = val;
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
