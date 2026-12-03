import '../models/product.dart';

/// Week 6 begins with dynamic List<Map> data, as requested in the roadmap.
const List<Map<String, Object>> productRecords = <Map<String, Object>>[
  <String, Object>{
    'id': 'pulse-pro',
    'name': 'Pulse Pro',
    'category': 'AUDIO',
    'price': 28999.0,
    'shortDescription': 'Immersive wireless sound with all-day comfort.',
    'description':
        'Pulse Pro combines rich spatial audio, soft memory-foam cushions and '
            'focused noise control in a refined everyday headset. The lightweight '
            'frame is designed for long coding sessions, study and travel.',
    'imagePath': 'assets/images/products/pulse_headphones.png',
    'color': 0xFFFF6B2C,
    'rating': 4.9,
    'specifications': <String, String>{
      'Battery': '38 hours',
      'Connection': 'Bluetooth 5.3',
      'Weight': '254 g',
    },
  },
  <String, Object>{
    'id': 'orbit-watch',
    'name': 'Orbit Watch',
    'category': 'WEARABLE',
    'price': 21999.0,
    'shortDescription': 'A focused smart companion for active days.',
    'description':
        'Orbit Watch keeps essential health, activity and notification data '
            'close without visual clutter. Its bright round display and calm '
            'interface make daily tracking feel effortless.',
    'imagePath': 'assets/images/products/orbit_watch.png',
    'color': 0xFF6558F5,
    'rating': 4.7,
    'specifications': <String, String>{
      'Display': '1.4-inch AMOLED',
      'Battery': '7 days',
      'Protection': '5 ATM',
    },
  },
  <String, Object>{
    'id': 'ember-keys',
    'name': 'Ember Keys',
    'category': 'WORKSPACE',
    'price': 16499.0,
    'shortDescription': 'Compact mechanical typing with a warm tactile feel.',
    'description':
        'Ember Keys is a compact wireless mechanical keyboard designed for '
            'developers and creators. Its thoughtful layout saves desk space while '
            'keeping the typing experience responsive and satisfying.',
    'imagePath': 'assets/images/products/ember_keyboard.png',
    'color': 0xFF1FA2FF,
    'rating': 4.8,
    'specifications': <String, String>{
      'Layout': '75 percent',
      'Connection': 'USB-C / Wireless',
      'Switches': 'Tactile',
    },
  },
  <String, Object>{
    'id': 'arc-lamp',
    'name': 'Arc Lamp',
    'category': 'DESK ESSENTIAL',
    'price': 12499.0,
    'shortDescription': 'Soft adjustable light for a calmer workspace.',
    'description':
        'Arc Lamp brings warm, glare-free light to focused work. The sculpted '
            'body, touch dimming and adjustable color temperature create a '
            'comfortable desk setup from morning planning to late-night coding.',
    'imagePath': 'assets/images/products/arc_lamp.png',
    'color': 0xFF00A884,
    'rating': 4.6,
    'specifications': <String, String>{
      'Brightness': '5 levels',
      'Temperature': '2700K–5000K',
      'Power': 'USB-C',
    },
  },
];

/// List.map converts every raw Map into a reusable Product model object.
final List<Product> catalogProducts =
    productRecords.map<Product>(Product.fromMap).toList(growable: false);
