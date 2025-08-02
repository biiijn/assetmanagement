import 'package:assetmanagement/views/update_asset.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../asset_provider.dart';
import 'add_asset.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _fabAnimationController;
  late Animation<double> _fabAnimation;
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _fabAnimationController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
    _fabAnimation = CurvedAnimation(
      parent: _fabAnimationController,
      curve: Curves.easeInOut,
    );
    _fabAnimationController.forward();
  }

  @override
  void dispose() {
    _fabAnimationController.dispose();
    super.dispose();
  }

  Color _getAvailabilityColor(bool isAvailable) {
    return isAvailable ? Color(0xFF4CAF50) : Color(0xFFFF5722);
  }

  IconData _getAssetIcon(String type) {
    if (type.toLowerCase().contains('vehicle') || type.toLowerCase().contains('car')) {
      return Icons.directions_car_rounded;
    } else if (type.toLowerCase().contains('laptop')) {
      return Icons.laptop_mac_rounded;
    } else if (type.toLowerCase().contains('phone')) {
      return Icons.smartphone_rounded;
    } else if (type.toLowerCase().contains('tablet')) {
      return Icons.tablet_mac_rounded;
    } else {
      return Icons.devices_other_rounded;
    }
  }

  Widget _buildStatsCard(String title, String count, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color.withOpacity(0.8), color],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 15,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 30),
            SizedBox(height: 10),
            Text(
              count,
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AssetProvider>(context);

    int totalAssets = provider.assets.length;
    int availableAssets = provider.assets.where((asset) => asset.isAvailable).length;
    int unavailableAssets = totalAssets - availableAssets;

    List filteredAssets = provider.assets;
    if (_selectedFilter == 'Available') {
      filteredAssets = provider.assets.where((asset) => asset.isAvailable).toList();
    } else if (_selectedFilter == 'Unavailable') {
      filteredAssets = provider.assets.where((asset) => !asset.isAvailable).toList();
    }

    return Scaffold(
      backgroundColor: Color(0xFFF8FAFC),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          "Asset Manager",
          style: TextStyle(
            color: Color(0xFF1E293B),
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        iconTheme: IconThemeData(color: Color(0xFF1E293B)),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: Color(0xFF3B82F6).withOpacity(0.1),
              child: Icon(
                Icons.notifications_outlined,
                color: Color(0xFF3B82F6),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                _buildStatsCard(
                  'Total Assets',
                  totalAssets.toString(),
                  Color(0xFF3B82F6),
                  Icons.inventory_2_rounded,
                ),
                SizedBox(width: 15),
                _buildStatsCard(
                  'Available',
                  availableAssets.toString(),
                  Color(0xFF10B981),
                  Icons.check_circle_rounded,
                ),
                SizedBox(width: 15),
                _buildStatsCard(
                  'In Use',
                  unavailableAssets.toString(),
                  Color(0xFFEF4444),
                  Icons.schedule_rounded,
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text(
                  'Filter Assets',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1E293B),
                  ),
                ),
                Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Color(0xFF3B82F6).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: DropdownButton<String>(
                    value: _selectedFilter,
                    underline: SizedBox(),
                    icon: Icon(Icons.keyboard_arrow_down_rounded, color: Color(0xFF3B82F6)),
                    style: TextStyle(color: Color(0xFF3B82F6), fontWeight: FontWeight.w500),
                    items: ['All', 'Available', 'Unavailable'].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedFilter = newValue!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 20),

          Expanded(
            child: filteredAssets.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Color(0xFF3B82F6).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.inventory_2_outlined,
                      size: 60,
                      color: Color(0xFF3B82F6),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'No assets found',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Add your first asset to get started',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            )
                : ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20),
              itemCount: filteredAssets.length,
              separatorBuilder: (_, __) => SizedBox(height: 15),
              itemBuilder: (_, index) {
                final asset = filteredAssets[index];
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ListTile(
                    onTap: () {
                      showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (_) => UpdateAsset(asset: asset),);
                    },
                    contentPadding: EdgeInsets.all(20),
                    leading: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Color(0xFF3B82F6).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(
                        _getAssetIcon(asset.type),
                        color: Color(0xFF3B82F6),
                        size: 24,
                      ),
                    ),
                    title: Text(
                      asset.name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    subtitle: Padding(
                      padding: EdgeInsets.only(top: 5),
                      child: Text(
                        asset.type,
                        style: TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 14,
                        ),
                      ),
                    ),
                    trailing: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: _getAvailabilityColor(asset.isAvailable).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            asset.isAvailable ? Icons.check_circle_rounded : Icons.schedule_rounded,
                            color: _getAvailabilityColor(asset.isAvailable),
                            size: 16,
                          ),
                          SizedBox(width: 5),
                          Text(
                            asset.isAvailable ? 'Available' : 'In Use',
                            style: TextStyle(
                              color: _getAvailabilityColor(asset.isAvailable),
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: ScaleTransition(
        scale: _fabAnimation,
        child: Row(
          children: [
            FloatingActionButton.extended(
              onPressed: () => showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => AddAssetSheet(),
              ),
              backgroundColor: Color(0xFF3B82F6),
              foregroundColor: Colors.white,
              elevation: 8,
              label: Text(
                'Add Asset',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              icon: Icon(Icons.add_rounded),
            ),
          ],
        ),
      ),
    );
  }
}