import 'package:flutter/material.dart';
import 'package:flutter_application_8/about.dart';

// Profile Screen (same as before)
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 360;

    return Scaffold(
      appBar: AppBar(
        title: Text('គណនី'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: isSmallScreen ? 32 : 40,
                    backgroundColor: Color(0xFF6F4E37),
                    child: Icon(
                      Icons.person,
                      size: isSmallScreen ? 36 : 44,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'អ្នកប្រើប្រាស់',
                          style: TextStyle(
                            fontSize: isSmallScreen ? 18 : 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'user@email.com',
                          style: TextStyle(
                            fontSize: isSmallScreen ? 13 : 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.edit, color: Color(0xFF6F4E37)),
                ],
              ),
            ),
            SizedBox(height: 24),
            _buildMenuItem(
              icon: Icons.history,
              title: 'ប្រវត្តិការបញ្ជាទិញ',
              onTap: () {},
              isSmallScreen: isSmallScreen,
            ),
            _buildMenuItem(
              icon: Icons.location_on,
              title: 'អាសយដ្ឋាន',
              onTap: () {},
              isSmallScreen: isSmallScreen,
            ),
            _buildMenuItem(
              icon: Icons.payment,
              title: 'វិធីសាស្ត្រទូទាត់',
              onTap: () {},
              isSmallScreen: isSmallScreen,
            ),
            _buildMenuItem(
              icon: Icons.notifications,
              title: 'ការជូនដំណឹង',
              onTap: () {},
              isSmallScreen: isSmallScreen,
            ),
            _buildMenuItem(
              icon: Icons.language,
              title: 'ភាសា',
              onTap: () {},
              isSmallScreen: isSmallScreen,
            ),
            _buildMenuItem(
              icon: Icons.help,
              title: 'ជំនួយ',
              onTap: () {},
              isSmallScreen: isSmallScreen,
            ),
            _buildMenuItem(
              icon: Icons.info,
              title: 'អំពី',
              onTap: () {
                Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) => About(),
                  ),
                );
              },
              isSmallScreen: isSmallScreen,
            ),
            SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: isSmallScreen ? 50 : 56,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.red),
                  foregroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout),
                    SizedBox(width: 8),
                    Text(
                      'ចាកចេញ',
                      style: TextStyle(
                        fontSize: isSmallScreen ? 15 : 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    required bool isSmallScreen,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tileColor: Colors.white,
        leading: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Color(0xFF6F4E37).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Color(0xFF6F4E37),
            size: isSmallScreen ? 20 : 24,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: isSmallScreen ? 15 : 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      ),
    );
  }
}
