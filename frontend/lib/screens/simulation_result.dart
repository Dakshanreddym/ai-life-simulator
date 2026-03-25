import 'package:flutter/material.dart';

class SimulationResultScreen extends StatelessWidget {
  final List<String> logs;

  const SimulationResultScreen({Key? key, required this.logs}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Year Results'),
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false, 
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.history, size: 64, color: Colors.blueAccent),
            const SizedBox(height: 20),
            const Text(
              'What happened this year:',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: logs.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.arrow_right, color: Colors.blueAccent),
                      title: Text(logs[index]),
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.green,
              ),
              onPressed: () {
                Navigator.pop(context); 
              },
              child: const Text('Continue to Next Year', style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
