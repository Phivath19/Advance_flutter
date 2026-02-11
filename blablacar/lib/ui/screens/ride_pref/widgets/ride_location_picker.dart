import 'package:blabla/services/location_service.dart';
import 'package:flutter/material.dart';
import '../../../../model/ride/locations.dart';

class RideLocationPicker extends StatefulWidget {
  final String title;

  const RideLocationPicker({super.key, required this.title});

  @override
  State<RideLocationPicker> createState() => _RideLocationPickerState();
}

class _RideLocationPickerState extends State<RideLocationPicker> {
  final TextEditingController searchController = TextEditingController();
  List<Location> results = [];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void search(String query) {
    final term = query.trim().toLowerCase();

    setState(() {
      results = term.isEmpty
          ? []
          : LocationsService.availableLocations
              .where((loc) =>
                  loc.name.toLowerCase().contains(term) ||
                  loc.country.name.toLowerCase().contains(term))
              .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          Expanded(child: _buildResults()),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: searchController,
        onChanged: search,
        autofocus: true,
        decoration: const InputDecoration(
          hintText: 'Search by city or country',
          prefixIcon: Icon(Icons.search),
        ),
      ),
    );
  }

  Widget _buildResults() {
    if (searchController.text.trim().isEmpty) {
      return const Center(child: Text('Start typing to search locations'));
    }

    if (results.isEmpty) {
      return const Center(child: Text('No locations found'));
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final loc = results[index];
        return ListTile(
          leading: const Icon(Icons.location_on_outlined),
          title: Text(loc.name),
          subtitle: Text(loc.country.name),
          onTap: () => Navigator.of(context).pop(loc),
        );
      },
    );
  }
}
