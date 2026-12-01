import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'models/random_user.dart';

void main() => runApp(const NetworkingApp());

class NetworkingApp extends StatelessWidget {
  const NetworkingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const UserHome(),
    );
  }
}

class UserHome extends StatefulWidget {
  const UserHome({super.key});

  @override
  State<UserHome> createState() => _UserHomeState();
}

class _UserHomeState extends State<UserHome> {
  RandomUser? _user;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchUser();
  }

  Future<void> _fetchUser() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final response = await http.get(Uri.parse('https://randomuser.me/api/'));
      if (response.statusCode != 200) {
        throw Exception('Request failed with status ${response.statusCode}');
      }
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final results = data['results'] as List<dynamic>?;
      if (results == null || results.isEmpty) {
        throw const FormatException('No user data returned');
      }
      final user = RandomUser.fromJson(results.first as Map<String, dynamic>);
      if (!mounted) return;
      setState(() {
        _user = user;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load a generated profile.';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Generated User')),
      body: Center(
        child: _loading
            ? const CircularProgressIndicator()
            : _error != null
            ? Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.wifi_off, size: 48),
                    const SizedBox(height: 12),
                    Text(_error!, textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: _fetchUser,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              )
            : _UserCard(user: _user!, onRefresh: _fetchUser),
      ),
    );
  }
}

class _UserCard extends StatelessWidget {
  const _UserCard({required this.user, required this.onRefresh});

  final RandomUser user;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () => Navigator.push<void>(
              context,
              MaterialPageRoute(builder: (_) => ProfileScreen(user: user)),
            ),
            child: CircleAvatar(
              radius: 74,
              backgroundColor: Colors.blue.shade50,
              child: ClipOval(
                child: Image.network(
                  user.picture,
                  width: 148,
                  height: 148,
                  fit: BoxFit.cover,
                  loadingBuilder: (_, child, progress) => progress == null
                      ? child
                      : const CircularProgressIndicator(),
                  errorBuilder: (_, _, _) => const Icon(Icons.person, size: 64),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(user.name, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          const Text('Tap the picture to view profile'),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: onRefresh,
            icon: const Icon(Icons.refresh),
            label: const Text('Load New User'),
          ),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({required this.user, super.key});

  final RandomUser user;

  @override
  Widget build(BuildContext context) {
    final details = <String, String>{
      'Name': user.name,
      'Gender': user.gender,
      'Location':
          '${user.street}, ${user.city}, ${user.state}, ${user.country} ${user.postcode}',
      'Timezone': user.timezone,
      'Email': user.email,
      'Date of birth': user.dateOfBirth,
      'Age': user.age,
      'Registration date': user.registrationDate,
      'Phone': user.phone,
      'Cell': user.cell,
      'ID': '${user.idName} — ${user.idValue}',
      'Nationality': user.nationality,
      'Username': user.username,
      'UUID': user.uuid,
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Generated Profile')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              CircleAvatar(
                radius: 52,
                child: ClipOval(
                  child: Image.network(
                    user.picture,
                    width: 104,
                    height: 104,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => const Icon(Icons.person),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Generated sample data — not for identity verification',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 12),
              ...details.entries.map(
                (entry) => Card(
                  child: ListTile(
                    title: Text(
                      entry.key,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(entry.value),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
