import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

   await FirebaseAuth.instance.signInAnonymously();

  runApp(const SerianTourismApp());
}

class SerianTourismApp extends StatelessWidget {
  const SerianTourismApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Serian Tourism',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  Future<void> openMap(String url) async {
    final Uri uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Serian Tourism App'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            tourismCard(
              title: 'Annah Rais Longhouse',
              description:
                  'Traditional Bidayuh longhouse with cultural heritage.',
              image: 'assets/annahrais.png.jpeg',
              mapUrl:
                  'https://www.google.com/maps/search/?api=1&query=Annah+Rais+Longhouse',
            ),

            tourismCard(
              title: 'Ranchan Recreation Park',
              description:
                  'Beautiful waterfall and picnic spot in Serian.',
              image: 'assets/ranchan.png.jpeg',
              mapUrl:
                  'https://www.google.com/maps/search/?api=1&query=Ranchan+Recreation+Park',
            ),

            tourismCard(
              title: 'Borneo Empurau Farm & Resort',
              description:
                  'Popular eco-tourism and fish farm destination.',
              image: 'assets/empurau.png.jpeg',
              mapUrl:
                  'https://www.google.com/maps/search/?api=1&query=Borneo+Empurau+Farm+Resort',
            ),

            tourismCard(
              title: 'Belimbing Homestay',
              description:
                  'Experience local culture and riverside activities.',
              image: 'assets/belimbinghomestay.png.jpeg',
              mapUrl:
                  'https://www.google.com/maps/search/?api=1&query=Belimbing+Homestay',
            ),

            tourismCard(
              title: 'Gua Keyu',
              description:
                  'A natural cave attraction in Serian.',
              image: 'assets/guakeyu.png.jpeg',
              mapUrl:
                  'https://www.google.com/maps/search/?api=1&query=Gua+Keyu',
            ),

            tourismCard(
              title: 'Gua Silabur',
              description:
                  'Known for caves and outdoor adventure.',
              image: 'assets/guasilabur.png.jpeg',
              mapUrl:
                  'https://www.google.com/maps/search/?api=1&query=Gua+Silabur',
            ),

            tourismCard(
              title: 'Jong’s Crocodile Farm & Zoo',
              description:
                  'Zoo and crocodile farm attraction.',
              image: 'assets/jongcrocodile.png.jpeg',
              mapUrl:
                  'https://www.google.com/maps/search/?api=1&query=Jongs+Crocodile+Farm+Zoo',
            ),

            tourismCard(
              title: 'Gua Sireh',
              description:
                  'Historical cave destination in Serian.',
              image: 'assets/guasireh.png.jpeg',
              mapUrl:
                  'https://www.google.com/maps/search/?api=1&query=Gua+Sireh',
            ),

            tourismCard(
              title: 'KLB Garden',
              description:
                  'Beautiful garden and relaxing attraction.',
              image: 'assets/klb.png.jpeg',
              mapUrl:
                  'https://www.google.com/maps/search/?api=1&query=KLB+Garden',
            ),

            tourismCard(
              title: 'Panchor Hot Spring',
              description:
                  'Relaxing natural hot spring destination.',
              image: 'assets/panchor.png.jpeg',
              mapUrl:
                  'https://www.google.com/maps/search/?api=1&query=Panchor+Hot+Spring',
            ),
          ],
        ),
      ),
    );
  }

  Widget tourismCard({
    required String title,
    required String description,
    required String image,
    required String mapUrl,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(20),
            ),
            child: Image.asset(
              image,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  description,
                  style: const TextStyle(fontSize: 16),
                ),

Row(
  children: List.generate(5, (index) {
    return IconButton(
      icon: const Icon(
        Icons.star,
        color: Colors.amber,
      ),
      onPressed: () async {
      
        final connectivityResults =
            await Connectivity().checkConnectivity();

          if (connectivityResults.contains(
              ConnectivityResult.none)) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Internet required for rating'),
              ),
           );
           return;
        } 

      await FirebaseFirestore.instance
          .collection('ratings')
          .add({
        'place': title,
        'rating': index + 1,
        'timestamp': Timestamp.now(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'You rated ${index + 1} stars for $title',
          ),
        ),
      );
     },  
    );
  }),
),
                const SizedBox(height: 12),

                ElevatedButton.icon(
                  onPressed: () {
                    openMap(mapUrl);
                  },
                  icon: const Icon(Icons.location_on),
                  label: const Text('Map Direction'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}