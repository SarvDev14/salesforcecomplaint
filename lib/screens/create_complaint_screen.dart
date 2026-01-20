import 'package:flutter/material.dart';
import '../services/complaint_service.dart';

class CreateComplaintScreen extends StatefulWidget {
  @override
  State<CreateComplaintScreen> createState() =>
      _CreateComplaintScreenState();
}

class _CreateComplaintScreenState extends State<CreateComplaintScreen> {
  String result = '';
  final TextEditingController emailController = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();


  void submitComplaint() async {
  try {
    final response = await ComplaintService.createComplaint(
      title: titleController.text,
      description: descriptionController.text,
      priority: 'High',
      userEmail: emailController.text,
    );

    setState(() {
      result =
          'Complaint ID: ${response['complaintId']}\nStatus: ${response['status']}';
    });
  } catch (e) {
    setState(() {
      result = e.toString();
    });
  }
}


  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: const Text('Create Complaint')),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: emailController,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          TextField(
            controller: titleController,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          TextField(
            controller: descriptionController,
            decoration: const InputDecoration(labelText: 'Description'),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: submitComplaint,
            child: const Text('Submit Complaint'),
          ),
          const SizedBox(height: 20),
          Text(result),
        ],
      ),
    ),
  );
}

}
