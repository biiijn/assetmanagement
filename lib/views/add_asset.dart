import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../asset_provider.dart';
import '../model/asset.dart';

class AddAssetSheet extends StatefulWidget {
  const AddAssetSheet({super.key});

  @override
  State<AddAssetSheet> createState() => _AddAssetSheetState();
}

class _AddAssetSheetState extends State<AddAssetSheet> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final typeController = TextEditingController();
  final descriptionController = TextEditingController();
  final serialNumberController = TextEditingController();

  String availability = 'available';
  final List<String> availabilityOptions = ['available', 'in_use', 'maintenance'];

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.85),
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              Text(
                "Add New Asset",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),

              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Asset Name',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                validator: (value) => value == null || value.isEmpty ? 'Enter asset name' : null,
              ),
              SizedBox(height: 12),

              TextFormField(
                controller: typeController,
                decoration: InputDecoration(
                  labelText: 'Asset Type',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                validator: (value) => value == null || value.isEmpty ? 'Enter asset type' : null,
              ),
              SizedBox(height: 12),

              DropdownButtonFormField<String>(
                value: availability,
                items: availabilityOptions.map((status) {
                  return DropdownMenuItem(value: status, child: Text(status));
                }).toList(),
                decoration: InputDecoration(
                  labelText: 'Availability',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => availability = value);
                  }
                },
              ),
              SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final newAsset = Asset(
                      name: nameController.text.trim(),
                      type: typeController.text.trim(),

                    );

                    Provider.of<AssetProvider>(context, listen: false).addAsset(newAsset);
                    Navigator.pop(context);
                  }
                },
                icon: Icon(Icons.save),
                label: Text("Save Asset"),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
