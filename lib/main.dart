import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
// Ensure you have connected to firebase correctly (see Step 2)

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Replace this with your actual Firebase initialization if needed
  // For simplicity, we assume Firebase is initialized successfully
  try {
    await Firebase.initializeApp();
  } catch (e) {
    print("Error initializing Firebase: $e");
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Data App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const StudentListScreen(),
    );
  }
}

class StudentListScreen extends StatelessWidget {
  const StudentListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Get a reference to the 'students' collection
    final CollectionReference students =
    FirebaseFirestore.instance.collection('students');

    return Scaffold(
      appBar: AppBar(
        title: const Text('📝 Student List (Firestore)'),
      ),
      // 2. Use a StreamBuilder to listen for data changes in the collection
      body: StreamBuilder<QuerySnapshot>(
        stream: students.snapshots(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          // Check for errors
          if (snapshot.hasError) {
            return const Center(child: Text('Something went wrong'));
          }

          // Show a loading indicator while data is being fetched
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 3. Data is ready, display it in a ListView
          return ListView(
            children: snapshot.data!.docs.map((DocumentSnapshot document) {
              // Convert the document data to a map
              Map<String, dynamic> data =
              document.data()! as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(data['rollNumber'].toString()),
                  ),
                  title: Text(
                    data['name'] ?? 'N/A', // Use the 'name' field
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Course: ${data['course'] ?? 'N/A'}', // Use the 'course' field
                  ),
                  // Optional: Display Roll Number again in trailing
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