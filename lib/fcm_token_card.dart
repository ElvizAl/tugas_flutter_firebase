import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FcmTokenCard extends StatefulWidget {
  const FcmTokenCard({super.key});

  @override
  State<FcmTokenCard> createState() => _FcmTokenCardState();
}

class _FcmTokenCardState extends State<FcmTokenCard> {
  late Future<String?> _token = FirebaseMessaging.instance.getToken();
  late final _tokenChanges = FirebaseMessaging.instance.onTokenRefresh;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<String?>(
          future: _token,
          builder: (context, initial) => StreamBuilder<String>(
            stream: _tokenChanges,
            builder: (context, refreshed) {
              final token = refreshed.data ?? initial.data;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'FCM Token',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  if (token != null) ...[
                    SelectableText(token),
                    TextButton.icon(
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: token));
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Token disalin.')),
                        );
                      },
                      icon: const Icon(Icons.copy),
                      label: const Text('Salin Token'),
                    ),
                  ] else if (initial.connectionState == ConnectionState.waiting)
                    const LinearProgressIndicator()
                  else
                    TextButton(
                      onPressed: () => setState(() {
                        _token = FirebaseMessaging.instance.getToken();
                      }),
                      child: const Text('Token belum tersedia. Coba lagi'),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
