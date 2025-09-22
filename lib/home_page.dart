import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    return Scaffold(
      appBar: AppBar(title: const Text('Views Notes')),

      body: StreamBuilder(
        stream: firestore.collection("users ").snapshots(),
        builder: (_, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text("Error : ${snap.error}"));
          }

          if (snap.hasData) {
            return snap.data!.docs.isNotEmpty
                ? ListView.builder(
                itemCount: snap.data!.docs.length,
                itemBuilder: (_,index){
                 Map<String ,dynamic> mData = snap.data!.docs[index].data();
                  return ListTile(
                    title: Card(
                      child: Column(
                        children: [
                          Text(mData["name"]),
                          Text(mData['email']),
                          Text(mData['gender']),
                          Text(mData['phone']),
                          Text(mData['password']),
                        ],
                      ),
                    ),
                  );
            })
                : const Center(child: Text("No Data"));
          }

          return Container();
        },
      ),
    );
  }
}
