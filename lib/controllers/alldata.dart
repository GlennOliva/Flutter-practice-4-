import 'package:flutter/material.dart';
import 'package:flutter_supabase/controllers/adddata.dart';
import 'package:flutter_supabase/controllers/update_data.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_supabase/model/employee.dart';

class Alldata extends StatefulWidget {
  const Alldata({super.key});

  @override
  State<Alldata> createState() => _AlldataState();
}

class _AlldataState extends State<Alldata> {
  final supabase = Supabase.instance.client;

  // ✅ Stream employee data from Supabase
  Stream<List<Employee>> readUsers() {
    return supabase
        .from('Employee')
        .stream(primaryKey: ['id']) // Needed for real-time updates
        .map(
          (data) => data
              // ignore: unnecessary_cast
              .map((e) => Employee.fromJson(e as Map<String, dynamic>))
              .toList(),
        );
  }

  // ✅ Delete user from Supabase
  Future<void> deleteUser(String id) async {
    try {
      final response = await supabase.from('Employee').delete().eq('id', id);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('User deleted successfully')),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error deleting user: $e')));
    }
  }

  // ✅ Build a single list tile
  Widget buildList(Employee employee) => ListTile(
    leading: employee.imageUrl.isNotEmpty
        ? CircleAvatar(
            radius: 24,
            backgroundImage: NetworkImage(employee.imageUrl),
          )
        : const CircleAvatar(radius: 24, child: Icon(Icons.person)),
    title: Text(employee.name),
    subtitle: Text(employee.email),
    dense: true,
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.edit),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => UpdateData(employee: employee),
              ),
            );
          },
        ),
        IconButton(
          icon: const Icon(Icons.delete),
          onPressed: () => deleteUser(employee.id),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CRUD with Supabase'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddData()),
              );
            },
          ),
        ],
      ),
      body: StreamBuilder<List<Employee>>(
        stream: readUsers(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No employees found.'));
          } else {
            final employees = snapshot.data!;
            return ListView(children: employees.map(buildList).toList());
          }
        },
      ),
    );
  }
}
