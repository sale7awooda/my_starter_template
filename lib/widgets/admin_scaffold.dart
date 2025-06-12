import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdminScaffold extends StatelessWidget {
  final String title;
  final Widget child;

  const AdminScaffold({required this.title, required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
              onPressed: () => context.go('/login'), icon: Icon(Icons.logout)),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
                decoration: BoxDecoration(color: Colors.blue),
                child: Text('Amoon Admin',
                    style: TextStyle(color: Colors.white, fontSize: 24))),
            _NavTile(label: 'Dashboard', route: '/admin'),
            _NavTile(label: 'Doctors', route: '/admin/doctors'),
            _NavTile(label: 'Courses', route: '/admin/courses'),
            _NavTile(label: 'Users', route: '/admin/users'),
            _NavTile(label: 'Appointments', route: '/admin/appointments'),
          ],
        ),
      ),
      body: Padding(padding: const EdgeInsets.all(12), child: child),
    );
  }
}

class _NavTile extends StatelessWidget {
  final String label, route;
  const _NavTile({required this.label, required this.route});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label),
      onTap: () {
        Navigator.pop(context);
        context.go(route);
      },
    );
  }
}
