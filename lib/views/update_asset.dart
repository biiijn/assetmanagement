import 'package:assetmanagement/views/home.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/asset.dart';
import '../asset_provider.dart';

class UpdateAsset extends StatefulWidget {
  final Asset asset;

  const UpdateAsset({super.key, required this.asset});

  @override
  State<UpdateAsset> createState() => _UpdateAssetState();
}

class _UpdateAssetState extends State<UpdateAsset> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameCtrl;
  late TextEditingController typeCtrl;
  String availability = 'available';

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: widget.asset.name);
    typeCtrl = TextEditingController(text: widget.asset.type);
    availability = widget.asset.isAvailable ? 'available' : 'in_use';
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    typeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(onPressed: () {
                    Navigator.pop(context, MaterialPageRoute(builder: (context)=> HomeScreen()));
                  },
                      icon: Icon(Icons.keyboard_arrow_left,color: Colors.black,size: 45,)),
                ],
              ),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 6,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Update Asset Details",
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                        ),
                        SizedBox(height: 20),

                        TextFormField(
                          controller: nameCtrl,
                          decoration: InputDecoration(
                            labelText: "Asset Name",
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                        ),
                        SizedBox(height: 16),

                        TextFormField(
                          controller: typeCtrl,
                          decoration: InputDecoration(
                            labelText: "Asset Type",
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                        ),
                        SizedBox(height: 16),

                        DropdownButtonFormField<String>(
                          value: availability,
                          decoration: InputDecoration(
                            labelText: 'Availability',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          items: ['available', 'in_use', 'maintenance'].map((status) {
                            return DropdownMenuItem(value: status, child: Text(status));
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) setState(() => availability = val);
                          },
                        ),
                        SizedBox(height: 30),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            icon: Icon(Icons.save_alt_rounded),
                            label: Text("Update Asset"),
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              backgroundColor: Color(0xFF3B82F6),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                final updatedAsset = Asset(
                                  id: widget.asset.id,
                                  name: nameCtrl.text.trim(),
                                  type: typeCtrl.text.trim(),
                                  isAvailable: availability == 'available',
                                );

                                Provider.of<AssetProvider>(context, listen: false)
                                    .updateAsset(updatedAsset);

                                Navigator.pop(context);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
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
