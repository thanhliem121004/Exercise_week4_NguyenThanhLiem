import 'package:flutter/material.dart';

class Exercise1Screen extends StatelessWidget {
  const Exercise1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    // Generate some dummy contacts
    final List<Map<String, String>> contacts = List.generate(
      20,
      (index) => {
        'name': 'Contact ${index + 1}',
        'phone': '+1 234 567 ${index.toString().padLeft(4, '0')}',
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('1. List View Exercise'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              child: const Icon(Icons.person),
            ),
            title: Text(contact['name']!),
            subtitle: Text(contact['phone']!),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Tapped on ${contact['name']}')),
              );
            },
          );
        },
      ),
    );
  }
}
