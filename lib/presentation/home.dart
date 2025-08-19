// ui/screens/home_screen.dart
import 'package:coworkingspacebooking/application/spaceState.dart';
import 'package:coworkingspacebooking/application/spacebloc.dart';
import 'package:coworkingspacebooking/application/spaceevent.dart';
import 'package:coworkingspacebooking/presentation/spacecard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String? _selectedCity;
  double? _maxPrice;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _applyFilters() {
    context.read<SpaceBloc>().add(FetchSpaces(
          searchQuery: _searchController.text.isEmpty ? null : _searchController.text,
          cityFilter: _selectedCity,
          maxPrice: _maxPrice,
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Find Workspaces'),
        actions: [
          IconButton(
            icon: Icon(Icons.map),
            onPressed: () => Navigator.pushNamed(context, '/map'),
          ),
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () => Navigator.pushNamed(context, '/notifications'),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by name or city...',
                prefixIcon: Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    _applyFilters();
                  },
                ),
              ),
              onChanged: (value) => _applyFilters(),
            ),
          ),
          _buildFilterChips(),
          Expanded(
            child: BlocBuilder<SpaceBloc, SpaceState>(
              builder: (context, state) {
                if (state is SpaceLoading) {
                  return Center(child: CircularProgressIndicator());
                } else if (state is SpaceError) {
                  return Center(child: Text(state.message));
                } else if (state is SpaceLoaded) {
                  return state.spaces.isEmpty
                      ? Center(child: Text('No workspaces found'))
                      : ListView.builder(
                          padding: EdgeInsets.only(bottom: 16),
                          itemCount: state.spaces.length,
                          itemBuilder: (context, index) {
                            final space = state.spaces[index];
                            return SpaceCard(space: space);
                          },
                        );
                }
                return SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    final cities = ['All', 'New York', 'San Francisco', 'Chicago', 'Austin'];
    
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          FilterChip(
            label: Text('All Prices'),
            selected: _maxPrice == null,
            onSelected: (selected) {
              setState(() {
                _maxPrice = null;
                _applyFilters();
              });
            },
          ),
          SizedBox(width: 8),
          FilterChip(
            label: Text('\$10/hr'),
            selected: _maxPrice == 10,
            onSelected: (selected) {
              setState(() {
                _maxPrice = selected ? 10 : null;
                _applyFilters();
              });
            },
          ),
          SizedBox(width: 8),
          FilterChip(
            label: Text('\$20/hr'),
            selected: _maxPrice == 20,
            onSelected: (selected) {
              setState(() {
                _maxPrice = selected ? 20 : null;
                _applyFilters();
              });
            },
          ),
          SizedBox(width: 16),
          ...cities.map((city) {
            return Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: FilterChip(
                label: Text(city),
                selected: _selectedCity == (city == 'All' ? null : city),
                onSelected: (selected) {
                  setState(() {
                    _selectedCity = selected ? (city == 'All' ? null : city) : null;
                    _applyFilters();
                  });
                },
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}