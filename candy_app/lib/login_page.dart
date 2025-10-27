import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown, // Set background color to brown
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/Wlogo.png',
                height: 225, // Adjust the size of logo
                width: 225,
              ),
              SizedBox(height: 10), // Space between logo and the rest of the form
              Text(
                'Welcome!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 40),
              // Email text field
              TextField(
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Email',
                  labelStyle: TextStyle(color: Colors.white),
                  filled: true,
                  fillColor: Colors.brown[400], // Input field background
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              // Password text field
              TextField(
                style: TextStyle(color: Colors.white),
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  labelStyle: TextStyle(color: Colors.white), 
                  filled: true,
                  fillColor: Colors.brown[400],
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 40),
              // Login button
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/home'); // Navigate to home screen
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white, // Button color
                ),
                child: Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
