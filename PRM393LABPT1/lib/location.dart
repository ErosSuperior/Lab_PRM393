class Location {
  final String id;
  final String name;
  final String address;
  final String description;
  final double countStar;
  final String imageUrl;

  Location({
    required this.id,
    required this.name,
    required this.address,
    required this.description,
    required this.countStar,
    this.imageUrl = 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800',
  });
}

// Sample data
final sampleLocation = Location(
  id: '1',
  name: 'Oeschinen Lake Campground',
  address: 'Kandersteg, Switzerland',
  description: '''Lake Oeschinen lies at the foot of the Blüemlisalp in the Bernese Alps. Situated 1,578 metres above sea level, it is one of the larger Alpine Lakes. A gondola ride from Kandersteg, followed by a half-hour walk through pastures and pine forest, leads you to the lake, which warms to 20 degrees Celsius in the summer. Activities enjoyed here include rowing, and riding the summer toboggan run.''',
  countStar: 41,
  imageUrl: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800',
);
