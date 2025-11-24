import 'package:flutter/material.dart';

void main() {
  runApp(ClinicApp());
}

class ClinicApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clinic App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int? _selectedRating;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Clinic Nas Nuvens'),
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer(); // Open the drawer
            },
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.calendar_today),
              title: Text('Appointments'),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                // Navigate to Appointments page
              },
            ),
            ListTile(
              leading: Icon(Icons.people),
              title: Text('Patients'),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                // Navigate to Patients page
              },
            ),
            ListTile(
              leading: Icon(Icons.schedule),
              title: Text('Agenda'),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                // Navigate to Agenda page
              },
            ),
            ListTile(
              leading: Icon(Icons.attach_money),
              title: Text('Financial'),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                // Navigate to Financial page
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                // Navigate to Settings page
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Clinic Ad Section
            Container(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Automatize o agendamento e lote a sua agenda!',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Mantenha sua agenda sempre disponível e organizada com o chatbot para WhatsApp Nuvem Ai.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20),
                  Image.asset(
                    'assets/image.png', // Replace with your image path
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Numa escala de 0 a 10, o quanto você indicaria o Clínica Nas Nuvens à um colega ou empresa?',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20),
                  // Rating Buttons (0 to 10)
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(11, (index) {
                      return ChoiceChip(
                        label: Text('$index'),
                        selected: _selectedRating == index,
                        onSelected: (selected) {
                          setState(() {
                            _selectedRating = selected ? index : null;
                          });
                        },
                        selectedColor: Colors.blue,
                        labelStyle: TextStyle(
                          color: _selectedRating == index ? Colors.white : Colors.black,
                        ),
                      );
                    }),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (_selectedRating != null) {
                        // Handle rating submission
                        print('Selected Rating: $_selectedRating');
                      } else {
                        // Show a message to select a rating
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Please select a rating.'),
                          ),
                        );
                      }
                    },
                    child: Text('Submit Rating'),
                  ),
                ],
              ),
            ),
            // Contact Information at the Bottom
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.grey[200],
              child: Column(
                children: [
                  Text(
                    'Contact Us',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Email: info@clinicnasnuvens.com',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Phone: +55 123 456 789',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Address: 123 Clinic Street, Cloud City',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                    ),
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