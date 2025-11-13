import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
class StudentListScreen extends StatelessWidget {
  const StudentListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CollectionReference students =
    FirebaseFirestore.instance.collection('students');

    return Scaffold(
      appBar: AppBar(
        title: const Text('📝 Student List'),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: students.snapshots(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {

          if (snapshot.hasError) {
            return const Center(child: Text('Something went wrong'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }


          return ListView(
            children: snapshot.data!.docs.map((DocumentSnapshot document) {

              Map<String, dynamic> data =
              document.data()! as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(data['rollNumber'].toString()),
                  ),
                  title: Text(
                    data['name'] ?? 'N/A',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Course: ${data['course'] ?? 'N/A'}',
                  ),

                  trailing: Text(
                    'Roll: ${data['rollNumber'] ?? 'N/A'}',
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}