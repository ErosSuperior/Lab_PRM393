import 'package:flutter/material.dart';
import 'location.dart';

class LocationDetailScreen extends StatefulWidget {
  final Location location;

  const LocationDetailScreen({super.key, required this.location});

  @override
  State<LocationDetailScreen> createState() => _LocationDetailScreenState();
}

class _LocationDetailScreenState extends State<LocationDetailScreen> {
  int _selectedIndex = 0;
  bool _isFavorite = true;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // Navigate to different screens based on index
    if (index == 0) {
      // Home - already here or navigate to home
      Navigator.of(context).popUntil((route) => route.isFirst);
    } else if (index == 1) {
      // Favorites
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Navigating to Favorites...')),
      );
    } else if (index == 2) {
      // Profile
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Navigating to Profile...')),
      );
    }
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  Widget _buildButtonColumn(Color color, IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: color,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    Color primaryColor = Theme.of(context).primaryColor;

    // Title section
    Widget titleSection = Container(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    widget.location.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                Text(
                  widget.location.address,
                  style: TextStyle(
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: _toggleFavorite,
            child: Icon(
              _isFavorite ? Icons.star : Icons.star_border,
              color: Colors.red,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '${widget.location.countStar.toInt()}',
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );

    // Button section
    Widget buttonSection = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildButtonColumn(primaryColor, Icons.call, 'CALL'),
        _buildButtonColumn(primaryColor, Icons.near_me, 'ROUTE'),
        _buildButtonColumn(primaryColor, Icons.share, 'SHARE'),
      ],
    );

    // Text section
    Widget textSection = Padding(
      padding: const EdgeInsets.all(32),
      child: Text(
        widget.location.description,
        softWrap: true,
        style: const TextStyle(height: 1.5),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter layout demo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        children: [
          // Image section
          Image.network(
            widget.location.imageUrl,
            width: 600,
            height: 240,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 600,
                height: 240,
                color: Colors.grey[300],
                child: const Icon(Icons.image, size: 100, color: Colors.grey),
              );
            },
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                width: 600,
                height: 240,
                color: Colors.grey[200],
                child: const Center(child: CircularProgressIndicator()),
              );
            },
          ),
          titleSection,
          buttonSection,
          textSection,
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepPurple,
        onTap: _onItemTapped,
      ),
    );
  }
}
