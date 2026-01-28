import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    WidgetsFlutterBinding.ensureInitialized();

    final prefs = await SharedPreferences.getInstance();

    final now = DateTime.now().toIso8601String();
    await prefs.setString('last_run_time', now);

    print("Background task ran at $now");

    return Future.value(true);
  });
}


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Workmanager().initialize(
    callbackDispatcher,
    isInDebugMode: true,
  );

  await Workmanager().registerPeriodicTask(
    "periodic-task-id",
    "periodicTask",
    frequency: const Duration(minutes: 15),
      constraints: Constraints(
        networkType: NetworkType.connected,
      )
  );

  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? lastRun;

  String formatDate(String isoDate) {
    final dateTime = DateTime.parse(isoDate).toLocal();
    return DateFormat('dd MMM yyyy • hh:mm a').format(dateTime);
  }
  @override
  void initState() {
    super.initState();
    loadLastRun();
  }

  Future<void> loadLastRun() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      lastRun = prefs.getString('last_run_time');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Background Task")),
      body:Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              lastRun == null
                  ? "❌ Background task abhi nahi chala"
                  : "✅ Background task ran at:\n${formatDate(lastRun!)}",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: loadLastRun,
              child: const Text("Refresh"),
            ),
          ],
        ),
      ),
    );
  }
}

