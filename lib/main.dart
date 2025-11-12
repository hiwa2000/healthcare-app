import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const HealthcareApp());
}

class HealthcareApp extends StatelessWidget {
  const HealthcareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Healthcare Business',
      theme: ThemeData(
        primaryColor: const Color(0xFF0891B2),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0891B2),
          primary: const Color(0xFF0891B2),
          secondary: const Color(0xFF06B6D4),
        ),
        textTheme: GoogleFonts.interTextTheme(),
        useMaterial3: true,
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _servicesKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _whyChooseUsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  void _callPhone() async {
    final Uri phoneUri = Uri(scheme: 'tel', path: '+15551234567');
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      _showPhoneDialog();
    }
  }

  void _showPhoneDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Call Us'),
          content: const Text('Phone: +1 (555) 123-4567\n\nYou can call us directly using this number.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _sendEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'info@healthcare.com',
      query: 'subject=Healthcare Appointment&body=Hello, I would like to book an appointment.',
    );
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    }
  }

  void _openMaps() async {
    final Uri mapsUri = Uri(
      scheme: 'https',
      host: 'maps.google.com',
      queryParameters: {'q': '123 Medical Center Dr, City, State 12345'},
    );
    if (await canLaunchUrl(mapsUri)) {
      await launchUrl(mapsUri);
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Success!'),
            content: const Text('Your appointment request has been submitted. We will contact you soon.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          );
        },
      );
      _nameController.clear();
      _emailController.clear();
      _phoneController.clear();
      _messageController.clear();
    }
  }

  void _showServiceDetails(String serviceName) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          height: MediaQuery.of(context).size.height * 0.7,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    serviceName,
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildServiceDetailItem('Description', 
                          'Detailed information about $serviceName service. Our expert team provides comprehensive care with the latest medical technology.'),
                      _buildServiceDetailItem('Hours', 'Monday - Friday: 8:00 AM - 6:00 PM\nSaturday: 9:00 AM - 2:00 PM'),
                      _buildServiceDetailItem('Contact', 'Call +1 (555) 123-4567 to schedule'),
                      _buildServiceDetailItem('Location', 'Main Building, Floor 2'),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _callPhone,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0891B2),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('📞 Call to Book Now', style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            _scrollToSection(_contactKey);
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            side: const BorderSide(color: Color(0xFF0891B2)),
                          ),
                          child: const Text('✏️ Online Form', style: TextStyle(color: Color(0xFF0891B2))),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildServiceDetailItem(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
          ),
          const SizedBox(height: 4),
          Text(content, style: GoogleFonts.inter(color: const Color(0xFF64748B))),
          const SizedBox(height: 8),
          const Divider(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Text(
          'HealthCare Plus',
          style: GoogleFonts.poppins(
            color: const Color(0xFF0891B2),
            fontWeight: FontWeight.bold,
            fontSize: isSmallScreen ? 20 : 24,
          ),
        ),
        actions: isSmallScreen
            ? [
                PopupMenuButton(
                  onSelected: (value) {
                    switch (value) {
                      case 'services': _scrollToSection(_servicesKey); break;
                      case 'about': _scrollToSection(_aboutKey); break;
                      case 'why': _scrollToSection(_whyChooseUsKey); break;
                      case 'contact': _scrollToSection(_contactKey); break;
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(value: 'services', child: Text('Services')),
                    const PopupMenuItem(value: 'about', child: Text('About')),
                    const PopupMenuItem(value: 'why', child: Text('Why Choose Us')),
                    const PopupMenuItem(value: 'contact', child: Text('Contact')),
                  ],
                ),
              ]
            : [
                TextButton(onPressed: () => _scrollToSection(_servicesKey), child: Text('Services', style: GoogleFonts.inter(color: const Color(0xFF0891B2)))),
                const SizedBox(width: 8),
                TextButton(onPressed: () => _scrollToSection(_aboutKey), child: Text('About', style: GoogleFonts.inter(color: const Color(0xFF0891B2)))),
                const SizedBox(width: 8),
                TextButton(onPressed: () => _scrollToSection(_whyChooseUsKey), child: Text('Why Choose Us', style: GoogleFonts.inter(color: const Color(0xFF0891B2)))),
                const SizedBox(width: 8),
                TextButton(onPressed: () => _scrollToSection(_contactKey), child: Text('Contact', style: GoogleFonts.inter(color: const Color(0xFF0891B2)))),
                const SizedBox(width: 16),
              ],
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            // Hero Section
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFFE0F2FE), Colors.white]),
              ),
              padding: EdgeInsets.symmetric(horizontal: isSmallScreen ? 16 : 24, vertical: isSmallScreen ? 40 : 60),
              child: Column(
                children: [
                  Image.network('https://cdn-icons-png.flaticon.com/512/2785/2785482.png', width: isSmallScreen ? 80 : 120, height: isSmallScreen ? 80 : 120),
                  const SizedBox(height: 20),
                  Text('Your Health, Our Priority', style: GoogleFonts.poppins(fontSize: isSmallScreen ? 28 : 36, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Text('Comprehensive healthcare services delivered with compassion and excellence', 
                      style: GoogleFonts.inter(fontSize: isSmallScreen ? 16 : 18, color: const Color(0xFF64748B)), textAlign: TextAlign.center),
                  const SizedBox(height: 30),
                  isSmallScreen ? Column(children: [
                    SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => _scrollToSection(_contactKey), style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0891B2), padding: const EdgeInsets.symmetric(vertical: 16)), child: const Text('Book Appointment', style: TextStyle(color: Colors.white)))),
                    const SizedBox(height: 12),
                    SizedBox(width: double.infinity, child: OutlinedButton(onPressed: () => _scrollToSection(_aboutKey), style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16), side: const BorderSide(color: Color(0xFF0891B2))), child: const Text('Learn More', style: TextStyle(color: Color(0xFF0891B2))))),
                  ]) : Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    ElevatedButton(onPressed: () => _scrollToSection(_contactKey), style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0891B2), padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16)), child: const Text('Book Appointment', style: TextStyle(color: Colors.white))),
                    const SizedBox(width: 16),
                    OutlinedButton(onPressed: () => _scrollToSection(_aboutKey), style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16), side: const BorderSide(color: Color(0xFF0891B2))), child: const Text('Learn More', style: TextStyle(color: Color(0xFF0891B2)))),
                  ]),
                ],
              ),
            ),

            // Services Section
            Container(key: _servicesKey, padding: EdgeInsets.symmetric(horizontal: isSmallScreen ? 16 : 24, vertical: 40), child: Column(children: [
              Text('Our Services', style: GoogleFonts.poppins(fontSize: isSmallScreen ? 28 : 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text('Comprehensive healthcare solutions for all your needs', style: GoogleFonts.inter(fontSize: isSmallScreen ? 14 : 16, color: const Color(0xFF64748B)), textAlign: TextAlign.center),
              const SizedBox(height: 40),
              Wrap(spacing: 16, runSpacing: 16, children: [
                _buildServiceCard('https://cdn-icons-png.flaticon.com/512/2966/2966321.png', 'Primary Care', 'Comprehensive primary healthcare services for the whole family'),
                _buildServiceCard('https://cdn-icons-png.flaticon.com/512/2799/2799660.png', 'Specialized Care', 'Expert specialists across various medical disciplines'),
                _buildServiceCard('https://cdn-icons-png.flaticon.com/512/427/427735.png', 'Emergency Services', '24/7 emergency care with rapid response teams'),
                _buildServiceCard('https://cdn-icons-png.flaticon.com/512/684/684050.png', 'Preventive Care', 'Proactive health screenings and wellness programs'),
              ]),
            ])),

            // About Section
            Container(key: _aboutKey, padding: EdgeInsets.symmetric(horizontal: isSmallScreen ? 16 : 24, vertical: 40), color: const Color(0xFFF8FAFC), child: Column(children: [
              Text('About Us', style: GoogleFonts.poppins(fontSize: isSmallScreen ? 28 : 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Text('We are a leading healthcare provider committed to delivering exceptional medical care with compassion and excellence. Our team of experienced healthcare professionals is dedicated to improving the health and well-being of our community.', 
                  style: GoogleFonts.inter(fontSize: isSmallScreen ? 14 : 16, color: const Color(0xFF64748B), height: 1.6), textAlign: TextAlign.center),
              const SizedBox(height: 30),
              isSmallScreen ? Column(children: const [
                StatWidget(number: '25+', label: 'Years Experience'), SizedBox(height: 20),
                StatWidget(number: '50+', label: 'Specialists'), SizedBox(height: 20),
                StatWidget(number: '10k+', label: 'Happy Patients'),
              ]) : const Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                Expanded(child: StatWidget(number: '25+', label: 'Years Experience')),
                Expanded(child: StatWidget(number: '50+', label: 'Specialists')),
                Expanded(child: StatWidget(number: '10k+', label: 'Happy Patients')),
              ]),
            ])),

            // Why Choose Us Section
            Container(key: _whyChooseUsKey, padding: EdgeInsets.symmetric(horizontal: isSmallScreen ? 16 : 24, vertical: 40), child: Column(children: [
              Text('Why Choose Us', style: GoogleFonts.poppins(fontSize: isSmallScreen ? 28 : 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 40),
              _buildFeature(Icons.verified_user, 'Experienced Professionals', 'Board-certified doctors and specialists'),
              const SizedBox(height: 20),
              _buildFeature(Icons.medical_information, 'Advanced Technology', 'State-of-the-art medical equipment'),
              const SizedBox(height: 20),
              _buildFeature(Icons.access_time, '24/7 Availability', 'Round-the-clock emergency services'),
              const SizedBox(height: 20),
              _buildFeature(Icons.favorite_border, 'Patient-Centered Care', 'Personalized treatment plans'),
            ])),

            // Contact Section
            Container(key: _contactKey, padding: EdgeInsets.symmetric(horizontal: isSmallScreen ? 16 : 24, vertical: 40), color: const Color(0xFFF8FAFC), child: Column(children: [
              Text('Contact Us', style: GoogleFonts.poppins(fontSize: isSmallScreen ? 28 : 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 40),
              _buildContactInfo(Icons.phone, '+1 (555) 123-4567', _callPhone),
              const SizedBox(height: 16),
              _buildContactInfo(Icons.email, 'info@healthcare.com', _sendEmail),
              const SizedBox(height: 16),
              _buildContactInfo(Icons.location_on, '123 Medical Center Dr, City, State 12345', _openMaps),
              const SizedBox(height: 40),
              const Divider(),
              const SizedBox(height: 40),
              Text('Book an Appointment', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w600)),
              const SizedBox(height: 20),
              Form(key: _formKey, child: Column(children: [
                TextFormField(controller: _nameController, decoration: const InputDecoration(labelText: 'Full Name', border: OutlineInputBorder()), validator: (value) => value!.isEmpty ? 'Please enter your name' : null),
                const SizedBox(height: 16),
                TextFormField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email Address', border: OutlineInputBorder()), validator: (value) => value!.isEmpty ? 'Please enter your email' : null),
                const SizedBox(height: 16),
                TextFormField(controller: _phoneController, decoration: const InputDecoration(labelText: 'Phone Number', border: OutlineInputBorder()), keyboardType: TextInputType.phone, validator: (value) => value!.isEmpty ? 'Please enter your phone number' : null),
                const SizedBox(height: 16),
                TextFormField(controller: _messageController, decoration: const InputDecoration(labelText: 'Message', border: OutlineInputBorder(), alignLabelWithHint: true), maxLines: 4, validator: (value) => value!.isEmpty ? 'Please enter your message' : null),
                const SizedBox(height: 24),
                SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _submitForm, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0891B2), padding: const EdgeInsets.symmetric(vertical: 16)), child: const Text('Submit Appointment Request', style: TextStyle(color: Colors.white, fontSize: 16)))),
              ])),
            ])),

            // Footer
            Container(padding: const EdgeInsets.all(24), color: const Color(0xFF0F172A), child: Text('© 2025 HealthCare Plus. All rights reserved.', style: GoogleFonts.inter(fontSize: 14, color: Colors.white70), textAlign: TextAlign.center)),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCard(String imageUrl, String title, String description) {
    final isSmallScreen = MediaQuery.of(context).size.width < 600;
    return GestureDetector(
      onTap: () => _showServiceDetails(title),
      child: Container(
        width: isSmallScreen ? double.infinity : 280,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.05), blurRadius: 10, offset: Offset(0, 4))],
        ),
        child: Column(children: [
          Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFFE0F2FE), borderRadius: BorderRadius.circular(12)), 
              child: Image.network(imageUrl, width: 50, height: 50, fit: BoxFit.contain, errorBuilder: (context, error, stackTrace) => const Icon(Icons.medical_services, size: 40, color: Color(0xFF0891B2)))),
          const SizedBox(height: 16),
          Text(title, style: GoogleFonts.poppins(fontSize: isSmallScreen ? 18 : 20, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(description, style: GoogleFonts.inter(fontSize: isSmallScreen ? 13 : 14, color: const Color(0xFF64748B)), textAlign: TextAlign.center),
          const SizedBox(height: 12),
          Text('Tap for details →', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF0891B2), fontWeight: FontWeight.w500)),
        ]),
      ),
    );
  }

  Widget _buildFeature(IconData icon, String title, String description) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: const Color(0xFFE0F2FE), borderRadius: BorderRadius.circular(8)), child: Icon(icon, color: const Color(0xFF0891B2), size: 24)),
      const SizedBox(width: 16),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text(description, style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF64748B))),
      ])),
    ]);
  }

  Widget _buildContactInfo(IconData icon, String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), border: Border.all(color: const Color(0xFFE2E8F0))),
        child: Row(children: [
          Icon(icon, color: const Color(0xFF0891B2), size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: GoogleFonts.inter(fontSize: 16, color: const Color(0xFF64748B)))),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF64748B)),
        ]),
      ),
    );
  }
}

class StatWidget extends StatelessWidget {
  final String number;
  final String label;
  const StatWidget({super.key, required this.number, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(number, style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold, color: const Color(0xFF0891B2))),
      const SizedBox(height: 8),
      Text(label, style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF64748B)), textAlign: TextAlign.center),
    ]);
  }
}