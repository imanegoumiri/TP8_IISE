import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'contract_linking.dart';

class HelloUI extends StatelessWidget {
  final nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hello DApp')),
      body: Consumer<ContractLinking>(
        builder: (context, model, child) {
          if (model.isLoading)
            return Center(child: CircularProgressIndicator());

          return Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Text("Nom enregistré : ${model.deployedName}",
                    style: TextStyle(fontSize: 20)),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(labelText: "Nouveau nom"),
                ),
                ElevatedButton(
                  child: Text("Set Name"),
                  onPressed: () {
                    model.setName(nameController.text);
                  },
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
