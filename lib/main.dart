import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeChanger(),
      child: MyApp(),)
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeChanger>();
    final isDark = themeProvider.isOn;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(isDark ? "Dark Mode..." : "Light Mode...",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold
          ),
          ),
        ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(isDark ? "Dark Mode..." : "Light Mode..."),
            SizedBox(height: 12,),
            Switch(
              value: themeProvider.isOn,
              onChanged: (value) {
                context.read<ThemeChanger>().switchTheme(value);
             },
            )
          ],
        ),
      ),
      ),
    );
  }
}

class ThemeChanger extends ChangeNotifier{
  bool isOn = false;

  void switchTheme(bool newTheme) {
    isOn = newTheme;
    notifyListeners();
  }
}
