import 'package:flutter/material.dart';

class NotificationDetailScreen extends StatelessWidget {
  const NotificationDetailScreen({super.key, required this.data});

  final Map<String, dynamic> data;

  @override
  Widget build(BuildContext context) {
    final extra = data.entries.where(
      (entry) => entry.key != 'title' && entry.key != 'body',
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Notifikasi')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            data['title']?.toString() ?? 'Notifikasi',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          if (data['body'] case final body?) ...[
            const SizedBox(height: 8),
            Text(body.toString()),
          ],
          for (final entry in extra)
            ListTile(
              title: Text(entry.key),
              subtitle: Text(entry.value.toString()),
            ),
        ],
      ),
    );
  }
}
