import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import '../data/sample_data.dart';

class GenreScreen extends StatefulWidget {
  const GenreScreen({super.key});

  @override
  State<GenreScreen> createState() => _GenreScreenState();
}

class _GenreScreenState extends State<GenreScreen> {
  // Filtering & Sorting State
  String _searchQuery = '';
  final Set<String> _selectedGenres = {};
  String _selectedSort = 'A-Z';

  final List<String> _allGenres = [
    'Action',
    'Drama',
    'Sci-Fi',
    'Crime',
    'Animation',
    'Comedy'
  ];

  final List<String> _sortOptions = ['A-Z', 'Z-A', 'Year', 'Rating'];

  @override
  Widget build(BuildContext context) {
    // Step 7 – Filter and Sort logic
    List<Movie> visibleMovies = allMovies.where((movie) {
      final matchesSearch =
          movie.title.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesGenre = _selectedGenres.isEmpty ||
          movie.genres.any((g) => _selectedGenres.contains(g));
      return matchesSearch && matchesGenre;
    }).toList();

    // Sorting
    switch (_selectedSort) {
      case 'A-Z':
        visibleMovies.sort((a, b) => a.title.compareTo(b.title));
        break;
      case 'Z-A':
        visibleMovies.sort((a, b) => b.title.compareTo(a.title));
        break;
      case 'Year':
        visibleMovies.sort((a, b) => b.year.compareTo(a.year));
        break;
      case 'Rating':
        visibleMovies.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Find a Movie'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Step 4 – Responsive Search Bar
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search movie title...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[100],
                ),
                onChanged: (value) {
                  setState(() => _searchQuery = value);
                },
              ),
              const SizedBox(height: 20),

              // Step 5 – Genre Chips Using Wrap
              const Text('Genres',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: _allGenres.map((genre) {
                  final isSelected = _selectedGenres.contains(genre);
                  return FilterChip(
                    label: Text(genre),
                    selected: isSelected,
                    onSelected: (bool selected) {
                      setState(() {
                        if (selected) {
                          _selectedGenres.add(genre);
                        } else {
                          _selectedGenres.remove(genre);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              // Step 6 – Sort Dropdown
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Sort By:',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                  DropdownButton<String>(
                    value: _selectedSort,
                    items: _sortOptions.map((opt) {
                      return DropdownMenuItem(value: opt, child: Text(opt));
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedSort = value);
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Step 8 – Responsive Movie List (LayoutBuilder)
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth < 800) {
                      // Small screens: Single column ListView
                      return ListView.builder(
                        itemCount: visibleMovies.length,
                        itemBuilder: (context, index) =>
                            _buildMovieCard(visibleMovies[index], false),
                      );
                    } else {
                      // Wider screens: Two column GridView
                      return GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 3.5,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: visibleMovies.length,
                        itemBuilder: (context, index) =>
                            _buildMovieCard(visibleMovies[index], true),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMovieCard(Movie movie, bool isGrid) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            // Poster
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                movie.posterUrl,
                width: 70,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                    width: 70, height: 100, color: Colors.grey[300], child: const Icon(Icons.broken_image)),
              ),
            ),
            const SizedBox(width: 12),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(movie.title,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis),
                  Text('Year: ${movie.year}',
                      style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text(movie.rating.toString()),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
