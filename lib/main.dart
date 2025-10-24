import 'package:flutter/material.dart';
import 'package:tongpin_player/widgets/app_bar.dart';
import 'package:tongpin_player/widgets/floating_controllers.dart';
import 'package:tongpin_player/widgets/layout.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tongpin player',
      theme: ThemeData.dark().copyWith(
        useMaterial3: true, // keep Material3 styling
        colorScheme: const ColorScheme.dark(
          primary: Colors.deepPurple, // adjust primary accent
        ),
      ),
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark, // 👈 force dark theme
      home: const MyHomePage(title: 'Tongpin media player'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(120),
          child: MediaQuery.of(context).size.width > 600
              ? const TongpinDesktopAppBar()
              : const TongpinMobileAppBar()),
      body: MediaQuery.of(context).size.width > 600
          ? DesktopLayout()
          : const MobileLayout(),
      // This trailing comma makes auto-formatting nicer for build methods.
      bottomNavigationBar: Container(
        height: 110,
        color: Colors.black,
        child: const Column(
          children: [Expanded(child: PlayerControllers())],
        ),
      ),
    );
  }
}
