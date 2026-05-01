import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Exercise3Screen extends StatefulWidget {
  const Exercise3Screen({super.key});

  @override
  State<Exercise3Screen> createState() => _Exercise3ScreenState();
}

class _Exercise3ScreenState extends State<Exercise3Screen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  String _displayName = 'No data available';
  String _displayAge = 'No data available';
  String _displayEmail = 'No data available';
  String _displayTimestamp = 'No data available';

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', _nameController.text);
    await prefs.setString('age', _ageController.text);
    await prefs.setString('email', _emailController.text);
    
    final timestamp = DateTime.now().toLocal().toString();
    await prefs.setString('timestamp', timestamp);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data saved successfully!')),
      );
    }
  }

  Future<void> _showData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _displayName = prefs.getString('username') ?? 'No data available';
      _displayAge = prefs.getString('age') ?? 'No data available';
      _displayEmail = prefs.getString('email') ?? 'No data available';
      _displayTimestamp = prefs.getString('timestamp') ?? 'No data available';
    });
  }

  Future<void> _clearData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('username');
    await prefs.remove('age');
    await prefs.remove('email');
    await prefs.remove('timestamp');

    setState(() {
      _displayName = 'No data available';
      _displayAge = 'No data available';
      _displayEmail = 'No data available';
      _displayTimestamp = 'No data available';
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data cleared successfully!')),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('3. Shared Preferences'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _ageController,
              decoration: const InputDecoration(
                labelText: 'Age',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _saveData,
                  child: const Text('Save Data'),
                ),
                ElevatedButton(
                  onPressed: _showData,
                  child: const Text('Show Data'),
                ),
                ElevatedButton(
                  onPressed: _clearData,
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.red,
                  ),
                  child: const Text('Clear'),
                ),
              ],
            ),
            const SizedBox(height: 32),
            const Text(
              'Saved Data:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Name: $_displayName', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text('Age: $_displayAge', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text('Email: $_displayEmail', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text('Last Saved: $_displayTimestamp', style: const TextStyle(fontSize: 14, color: Colors.grey)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
