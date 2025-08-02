import 'package:assetmanagement/db/database.dart';
import 'package:flutter/cupertino.dart';

import 'model/asset.dart';

class AssetProvider with ChangeNotifier{
  List<Asset> _assets = [];
  List<Asset> get assets => _assets;

  Future loadAssets() async {
    _assets= await AssetDatabase.instance.getAllAssets();
    notifyListeners();
  }

  Future addAsset(Asset asset) async {
    await AssetDatabase.instance.insertAsset(asset);
    await loadAssets();
  }

  void updateAsset(Asset asset) {
    final index = _assets.indexWhere((a) => a.id == asset.id);
    if (index != -1) {
      _assets[index] = asset;
      notifyListeners();
    }
  }
}