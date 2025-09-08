import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HostelScreen extends StatefulWidget {
  const HostelScreen({super.key});

  @override
  State<HostelScreen> createState() => _HostelScreenState();
}

class _HostelScreenState extends State<HostelScreen> {
  // Hostel categories with SVG icons
  final List<Map<String, dynamic>> categories = [
    {'name': 'All', 'icon': Icons.all_inclusive, 'color': Color(0xFF4361EE)},
    {
      'name': 'University Halls',
      'icon': 'assets/university.svg',
      'color': Color(0xFF06D6A0),
    },
    {
      'name': 'On-Campus Hostels',
      'icon': 'assets/building.svg',
      'color': Color(0xFFFFD166),
    },
    {
      'name': 'Off-Campus',
      'icon': 'assets/location.svg',
      'color': Color(0xFFEF476F),
    },
    {'name': 'Premium', 'icon': 'assets/star.svg', 'color': Color(0xFF118AB2)},
  ];

  int selectedCategoryIndex = 0;

  // Enhanced hostel data
  final List<Map<String, dynamic>> allHostels = [
    {
      'name': 'Africa Hall',
      'location': 'Campus',
      'price': 'GH₵ 1,400/year',
      'category': 'University Halls',
      'image':
          'https://images.squarespace-cdn.com/content/v1/5e562773b673894726fd6c17/1606858088692-OEAG9S94UEJYJ0VK3Z8C/STANEKImage1.jpg?format=750w',
      'maleBeds': 500,
      'femaleBeds': 500,
    },
    {
      'name': 'Republic Hall',
      'location': 'Campus',
      'price': 'GH₵ 1,400/year',
      'category': 'University Halls',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/2/2f/Republic_Hall%2C_KNUST.jpg',
      'maleBeds': 400,
      'femaleBeds': 250,
    },
    {
      'name': 'University Hall',
      'location': 'Campus',
      'price': 'GH₵ 1,400/year',
      'category': 'University Halls',
      'image':
          'https://www.myjoyonline.com/wp-content/uploads/2025/05/Katanka-Hall--565x424.jpeg',
      'maleBeds': 500,
      'femaleBeds': 350,
    },
    {
      'name': 'GUSSS Hostel(Brunei & Hall 7)',
      'location': 'Campus',
      'price': 'GH₵ 2,000/year',
      'category': 'On-Campus Hostels',
      'image':
          'https://hostelodc.home.blog/wp-content/uploads/2019/01/bru-complex.jpg',
      'maleBeds': 120,
      'femaleBeds': 100,
    },
    {
      'name': 'Frontline Premium',
      'location': 'Ayigya',
      'price': 'GH₵ 3,500/sem',
      'category': 'Premium',
      'image':
          'https://kosass.knust.edu.gh/api/images/frontline-premium/image-1741696215355.jpeg',
      'maleBeds': 80,
      'femaleBeds': 70,
    },
    {
      'name': 'Unity Hall',
      'location': 'Campus',
      'price': 'GH₵ 1,400/year',
      'category': 'University Halls',
      'image':
          'https://blog.getrooms.co/wp-content/uploads/2018/07/FB_IMG_1531148061320.jpg',
      'maleBeds': 1000,
      'femaleBeds': 1000,
    },
    {
      'name': 'Queen\'s Hall',
      'location': 'Campus',
      'price': 'GH₵ 1,400/sem',
      'category': 'University Halls',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/e/e0/Queens_Hall%2C_KNUST.jpg',
      'maleBeds': 500,
      'femaleBeds': 300,
    },
    {
      'name': 'Victory Towers Hostel',
      'location': 'Ayigya',
      'price': 'GH₵ 4,000/sem',
      'category': 'Premium',
      'image':
          'https://lh3.googleusercontent.com/gps-cs-s/AC9h4no9IMeR5e_1UnmgXalvbBjcOtLYNrGW2dofBUSz0l6KlI-XNZ_nsv-axl-tN5dQPkTreY5xdQz4fdIGhJ5_dCehJ8V-ZJ2KrlfHHI-PQbF8w8fzdvxakn2zCAZQYOlX-o3FheRc=s680-w680-h510',
      'maleBeds': 40,
      'femaleBeds': 40,
    },
    {
      'name': 'Independence Hall',
      'location': 'Campus',
      'price': 'GH₵ 1,400/year',
      'category': 'University Halls',
      'image':
          'https://schoolfinder.tortoisepath.com/wp-content/uploads/2024/07/Independence-Hall-KNUST-Kumasi-Ghana-SchoolFinder-TortoisePathcom-1.jpeg',
      'maleBeds': 500,
      'femaleBeds': 300,
    },
    {
      'name': 'Tek Credit Union Hostel',
      'location': 'Campus',
      'price': 'GH₵ 1,000/sem',
      'category': 'On-Campus Hostels',
      'image':
          'https://getrooms.co/wp-content/uploads/2022/10/tek-credit-union-hostel1.jpg',
      'maleBeds': 200,
      'femaleBeds': 200,
    },
    {
      'name': 'SRC Hostel',
      'location': 'Campus',
      'price': 'GH₵ 1,800/year',
      'category': 'On-Campus Hostels',
      'image':
          'https://upload.wikimedia.org/wikipedia/commons/c/cf/SRC_hostel_KNUST-Kumasi.jpg',
      'maleBeds': 350,
      'femaleBeds': 350,
    },
    {
      'name': 'P3 Hostel',
      'location': 'Ayeduase, North-Side',
      'price': 'Null',
      'category': 'Off-Campus',
      'image':
          'https://kosass.knust.edu.gh/api/images/p3-hostel/cover-image-1654527075504.jpeg',
      'maleBeds': 300,
      'femaleBeds': 300,
    },
    {
      'name': 'Melinda Hostel',
      'location': 'Ayeduase, North-Side',
      'price': 'Null',
      'category': 'Off-Campus',
      'image':
          'https://kosass.knust.edu.gh/api/images/melinda-hostel/cover-image-1752343268338.jpeg',
      'maleBeds': 300,
      'femaleBeds': 300,
    },
    {
      'name': 'Canam Premium',
      'location': 'Kotei',
      'price': 'GH₵ 7,800/year',
      'category': 'Off-Campus',
      'image':
          'https://kosass.knust.edu.gh/api/images/canam-premium/cover-image-1741863891246.jpeg',
      'maleBeds': 150,
      'femaleBeds': 150,
    },
    {
      'name': 'Amanda Hostel',
      'location': 'Ayeduase, North-Side',
      'price': 'Null',
      'category': 'Off-Campus',
      'image':
          'https://kosass.knust.edu.gh/api/images/amandah-hostel/cover-image-1741863479120.jpeg',
      'maleBeds': 250,
      'femaleBeds': 250,
    },
    {
      'name': 'Impact Building',
      'location': 'Campus',
      'price': 'GH₵ 10,500/year',
      'category': 'On-Campus Hostels',
      'image':
          'https://africahealthcollaborative.org/wp-content/uploads/2023/10/impactbuilding.jpg',
      'maleBeds': 100,
      'femaleBeds': 100,
    },
    {
      'name': 'Adom Bi Hostel',
      'location': 'Ayeduase, North-Side',
      'price': 'GH₵ 1,200/sem',
      'category': 'Off-Campus',
      'image':
          'https://kosass.knust.edu.gh/api/images/adom-bi/cover-image-1741864232779.jpeg',
      'maleBeds': 300,
      'femaleBeds': 300,
    },
  ];

  List<Map<String, dynamic>> get filteredHostels {
    if (selectedCategoryIndex == 0) return allHostels;
    final category = categories[selectedCategoryIndex]['name'];
    return allHostels
        .where((hostel) => hostel['category'] == category)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Background Image
          SliverAppBar(
            expandedHeight: 220,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'KNUST Hostels',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
              ),
              centerTitle: true,
              background: ShaderMask(
                shaderCallback: (rect) {
                  return LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black54, Colors.transparent],
                  ).createShader(Rect.fromLTRB(0, 0, rect.width, rect.height));
                },
                blendMode: BlendMode.darken,
                child: Image.network(
                  'https://images.unsplash.com/photo-1566665797739-1674de7a421a?ixlib=rb-4.0.3&auto=format&fit=crop&w=774&q=80',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // Category Filter Section
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Text(
                      'Hostel Categories',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF333333),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 50,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        final isSelected = selectedCategoryIndex == index;

                        return ChoiceChip(
                          label: Text(
                            category['name'],
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: isSelected
                                  ? Colors.white
                                  : category['color'],
                            ),
                          ),
                          selected: isSelected,
                          selectedColor: category['color'],
                          backgroundColor: Colors.grey[100],
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          onSelected: (selected) {
                            setState(() {
                              selectedCategoryIndex = index;
                            });
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Hostel List Title
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Available Hostels',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey[800],
                    ),
                  ),
                  Text(
                    '${filteredHostels.length} Found',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ),

          // Hostel Cards Grid
          if (filteredHostels.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.search_off, size: 60, color: Colors.grey[300]),
                    const SizedBox(height: 16),
                    Text(
                      'No hostels found in this category',
                      style: TextStyle(fontSize: 16, color: Colors.grey[500]),
                    ),
                  ],
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  childAspectRatio: 0.75,
                ),
                delegate: SliverChildBuilderDelegate((context, index) {
                  final hostel = filteredHostels[index];
                  return HostelCard(
                    name: hostel['name'],
                    location: hostel['location'],
                    price: hostel['price'],
                    imageUrl: hostel['image'],
                    maleBeds: hostel['maleBeds'],
                    femaleBeds: hostel['femaleBeds'],
                    onTap: () => _showHostelDetails(
                      context,
                      hostel['name'],
                      hostel['location'],
                      hostel['price'],
                      hostel['image'],
                      hostel['maleBeds'],
                      hostel['femaleBeds'],
                    ),
                  );
                }, childCount: filteredHostels.length),
              ),
            ),
        ],
      ),
    );
  }

  void _showHostelDetails(
    BuildContext context,
    String name,
    String location,
    String price,
    String imageUrl,
    int maleBeds,
    int femaleBeds,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => HostelDetailsCard(
        name: name,
        location: location,
        price: price,
        imageUrl: imageUrl,
        maleBeds: maleBeds,
        femaleBeds: femaleBeds,
      ),
    );
  }
}

class HostelCard extends StatelessWidget {
  final String name;
  final String location;
  final String price;
  final String imageUrl;
  final int maleBeds;
  final int femaleBeds;
  final VoidCallback onTap;

  const HostelCard({
    super.key,
    required this.name,
    required this.location,
    required this.price,
    required this.imageUrl,
    required this.maleBeds,
    required this.femaleBeds,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Hostel Image with Price Tag
              Stack(
                children: [
                  // Hostel Image
                  Image.network(
                    imageUrl,
                    height: 600,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 140,
                      color: const Color(0xFFF5F7FA),
                      child: const Center(
                        child: Icon(
                          Icons.broken_image,
                          color: Color(0xFFCBD5E1),
                          size: 40,
                        ),
                      ),
                    ),
                  ),

                  // Price Tag
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF06D6A0),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        price,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  // Gradient Overlay
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 60,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.6),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // Hostel Details
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Hostel Name
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E293B),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 4),

                      // Location
                      Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            size: 14,
                            color: Colors.grey[600],
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              location,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Bed Availability
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildBedInfo('Male', maleBeds, Colors.blue),
                          _buildBedInfo('Female', femaleBeds, Colors.pink),
                        ],
                      ),

                      const Spacer(),

                      // View Button
                      SizedBox(
                        height: 36,
                        child: ElevatedButton(
                          onPressed: onTap,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF4361EE),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                            padding: EdgeInsets.zero,
                          ),
                          child: const Text(
                            'View Details',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBedInfo(String label, int count, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        const SizedBox(height: 2),
        Text(
          '$count beds',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    );
  }
}

class HostelDetailsCard extends StatelessWidget {
  final String name;
  final String location;
  final String price;
  final String imageUrl;
  final int maleBeds;
  final int femaleBeds;

  const HostelDetailsCard({
    super.key,
    required this.name,
    required this.location,
    required this.price,
    required this.imageUrl,
    required this.maleBeds,
    required this.femaleBeds,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag Handle
          Container(
            margin: const EdgeInsets.only(top: 12, bottom: 8),
            width: 50,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          Flexible(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hostel Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        imageUrl,
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          height: 220,
                          color: const Color(0xFFF5F7FA),
                          child: Center(
                            child: Icon(
                              Icons.broken_image,
                              size: 50,
                              color: Colors.grey[300],
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Hostel Name and Price
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1E293B),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF06D6A0),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            price,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    // Location
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 18,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 8),
                        Text(
                          location,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Bed Availability Section
                    const Text(
                      'Bed Availability',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1E293B),
                      ),
                    ),

                    const SizedBox(height: 16),

                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildBedDetail(
                            'Male',
                            maleBeds,
                            Icons.man,
                            Colors.blue,
                          ),
                          _buildBedDetail(
                            'Female',
                            femaleBeds,
                            Icons.woman,
                            Colors.pink,
                          ),
                          _buildBedDetail(
                            'Total',
                            maleBeds + femaleBeds,
                            Icons.bed,
                            const Color(0xFF06D6A0),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Facilities Section
                    const Text(
                      'Facilities',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1E293B),
                      ),
                    ),

                    const SizedBox(height: 16),

                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _buildFacilityChip(Icons.wifi, 'Free WiFi'),
                        _buildFacilityChip(Icons.restaurant, 'Cafeteria'),
                        _buildFacilityChip(
                          Icons.local_laundry_service,
                          'Laundry',
                        ),
                        _buildFacilityChip(Icons.security, '24/7 Security'),
                        // _buildFacilityChip(Icons.ac_unit, 'Air Conditioning'),
                        _buildFacilityChip(Icons.local_parking, 'Parking'),
                        _buildFacilityChip(Icons.fitness_center, 'Gym'),
                        // _buildFacilityChip(Icons.pool, 'Swimming Pool'),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // Contact Button
                    // SizedBox(
                    //   width: double.infinity,
                    //   height: 56,
                    //   child: ElevatedButton(
                    //     onPressed: () {},
                    //     style: ElevatedButton.styleFrom(
                    //       backgroundColor: const Color(0xFF4361EE),
                    //       shape: RoundedRectangleBorder(
                    //         borderRadius: BorderRadius.circular(16),
                    //       ),
                    //       elevation: 2,
                    //     ),
                    //     child: const Text(
                    //       'CONTACT HOSTEL ADMIN',
                    //       style: TextStyle(
                    //         fontSize: 16,
                    //         fontWeight: FontWeight.w700,
                    //         color: Colors.white,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBedDetail(String label, int count, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 28, color: color),
        ),
        const SizedBox(height: 8),
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
        const SizedBox(height: 4),
        Text(
          count.toString(),
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildFacilityChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: const Color(0xFF4361EE)),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF334155),
            ),
          ),
        ],
      ),
    );
  }
}
