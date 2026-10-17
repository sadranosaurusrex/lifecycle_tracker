import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const LifecycleApp());
}

class LifecycleApp extends StatelessWidget {
  const LifecycleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lifecycle Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const LifecycleHomePage(),
    );
  }
}

class LifecycleHomePage extends StatefulWidget {
  const LifecycleHomePage({super.key});

  @override
  State<LifecycleHomePage> createState() => _LifecycleHomePageState();
}

class _LifecycleHomePageState extends State<LifecycleHomePage> {
  static const platform = MethodChannel('com.example.lifecycle_tracker/lifecycle');
  final List<Map<String, String>> _events = [];

  @override
  void initState() {
    super.initState();
    platform.setMethodCallHandler(_onMethodCall);
    _loadInitialEvents();
  }

  Future<void> _loadInitialEvents() async {
    try {
      final List<dynamic>? initial = await platform.invokeMethod('getInitialEvents');
      if (initial != null && initial.isNotEmpty) {
        setState(() {
          for (final item in initial) {
            final map = Map<String, String>.from(item as Map);
            if (!_events.any((e) => e['event'] == map['event'] && e['timestamp'] == map['timestamp'])) {
              _events.insert(0, map);
            }
          }
        });
      }
    } catch (e) {
      debugPrint('Error getting initial events: $e');
    }
  }

  Future<void> _onMethodCall(MethodCall call) async {
    if (call.method == 'onLifecycleEvent') {
      final data = Map<String, String>.from(call.arguments as Map);
      setState(() {
        _events.insert(0, data);
      });
    }
  }

  Color _getColorForEvent(String event) {
    switch (event) {
      case 'onCreate':
        return Colors.blue;
      case 'onStart':
        return Colors.teal;
      case 'onResume':
        return Colors.green;
      case 'onPause':
        return Colors.amber.shade800;
      case 'onStop':
        return Colors.deepOrange;
      case 'onRestart':
        return Colors.purple;
      case 'onDestroy':
        return Colors.red;
      default:
        return Colors.blueGrey;
    }
  }

  IconData _getIconForEvent(String event) {
    switch (event) {
      case 'onCreate':
        return Icons.add_circle_outline;
      case 'onStart':
        return Icons.play_arrow;
      case 'onResume':
        return Icons.visibility;
      case 'onPause':
        return Icons.pause;
      case 'onStop':
        return Icons.stop;
      case 'onRestart':
        return Icons.replay;
      case 'onDestroy':
        return Icons.delete_outline;
      default:
        return Icons.info_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentEvent = _events.isNotEmpty ? _events.first['event'] : 'Waiting...';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Android Lifecycle Tracker'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          if (_events.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              tooltip: 'Clear history',
              onPressed: () => setState(() => _events.clear()),
            ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: _getColorForEvent(currentEvent ?? ''),
                  radius: 20,
                  child: Icon(
                    _getIconForEvent(currentEvent ?? ''),
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Current State',
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                    Text(
                      currentEvent ?? 'Unknown',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  '${_events.length} events',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          Expanded(
            child: _events.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'No lifecycle events recorded yet.\nMinimize the app or switch apps to trigger onPause, onStop, onRestart, etc.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black54, fontSize: 14),
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: _events.length,
                    itemBuilder: (context, index) {
                      final item = _events[index];
                      final eventName = item['event'] ?? '';
                      final timestamp = item['timestamp'] ?? '';
                      final color = _getColorForEvent(eventName);

                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        elevation: 0.5,
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: color.withValues(alpha: 0.15),
                            child: Icon(_getIconForEvent(eventName), color: color, size: 20),
                          ),
                          title: Text(
                            eventName,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: color,
                            ),
                          ),
                          subtitle: Text('Time: $timestamp'),
                          trailing: Text('#${_events.length - index}', style: const TextStyle(color: Colors.black38)),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
