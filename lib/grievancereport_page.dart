import 'package:flutter/material.dart';

// 1. Simplified Main function with Theme
void main() {
  runApp(
    MaterialApp(
      title: 'TRAK - Grievance Report',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Use a single primary color for simplicity
        primaryColor: const Color(0xFF1E88E5), 
        scaffoldBackgroundColor: const Color(0xFFF0F4F8),
        fontFamily: 'Inter',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E88E5),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        // Apply main action color to buttons (Green)
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: const Color(0xFF43A047), 
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide.none,
          ),
          hintStyle: TextStyle(color: Colors.grey),
        ),
      ),
      home: const GrievanceReportPage(),
    ),
  );
}


// --- GRIEVANCE REPORT PAGE IMPLEMENTATION ---

class GrievanceReportPage extends StatefulWidget {
  const GrievanceReportPage({super.key});

  @override
  State<GrievanceReportPage> createState() => _GrievanceReportPageState();
}

class _GrievanceReportPageState extends State<GrievanceReportPage> {
  bool _isRecording = false;
  int _imageCount = 0;
  String? _recordedAudioPath; 
  final String _currentLanguage = "Gondi (Placeholder)";
  final bool _isOnline = false;

  // Reduced function complexity
  void _toggleRecording() {
    setState(() {
      _isRecording = !_isRecording;
      _recordedAudioPath = _isRecording ? null : "VoiceReport_Simulated.wav";
    });
    _showSnackBar(_isRecording ? "Recording started." : "Recording stopped and saved.");
  }

  void _addImage() {
    setState(() => _imageCount++);
    _showSnackBar("Image added. Total: $_imageCount");
  }

  void _submitReport() {
    if (_recordedAudioPath == null && _imageCount == 0) {
      _showSnackBar("Please record a grievance or add an image.", isError: true);
      return;
    }

    _showSnackBar("Grievance submitted successfully!", isSuccess: true);
    setState(() {
      _recordedAudioPath = null;
      _imageCount = 0;
    });
  }

  void _showSnackBar(String message, {bool isError = false, bool isSuccess = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red.shade700 : (isSuccess ? Colors.green.shade700 : Colors.blueGrey),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Grievance Report'),
        actions: [
          // Simplified Status Indicator
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Icon(
              _isOnline ? Icons.wifi : Icons.bluetooth_disabled,
              color: _isOnline ? Colors.greenAccent : Colors.amber.shade300,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // 1. Language & Instructions Card (Simplified)
            Text('Report via Voice in $_currentLanguage', 
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E88E5))),
            const SizedBox(height: 8),
            const Text('Tap the microphone to record your issue clearly.'),
            const SizedBox(height: 30),

            // 2. Voice-Based Grievance Reporting Button (Simplified animation)
            Center(
              child: FloatingActionButton(
                onPressed: _toggleRecording,
                backgroundColor: _isRecording ? Colors.red.shade700 : const Color(0xFF1E88E5),
                elevation: 8,
                shape: const CircleBorder(),
                heroTag: 'micButton', // Added to avoid potential tag conflicts
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Icon(
                    _isRecording ? Icons.mic_off_rounded : Icons.mic_rounded,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                _isRecording ? 'Recording... Tap to STOP' : 'Tap to Start Voice Report',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: _isRecording ? Colors.red.shade700 : Colors.black87,
                ),
              ),
            ),

            // 3. Audio Recording Status Display (Simplified)
            if (_recordedAudioPath != null)
              const Padding(
                padding: EdgeInsets.only(top: 20.0),
                child: Center(
                  child: Text('✅ Voice Report Recorded! (Tap to replay)', 
                    style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                ),
              ),

            const SizedBox(height: 30),
            const Divider(),
            const SizedBox(height: 20),

            // 4. Text & Image Input Section
            const Text(
              'Optional Details:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
            ),
            const SizedBox(height: 12),
            const TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Add a text description (if needed)',
              ),
            ),

            const SizedBox(height: 20),

            // 5. Image/Evidence Button
            ElevatedButton.icon(
              onPressed: _addImage,
              icon: Icon(_imageCount > 0 ? Icons.image_rounded : Icons.camera_alt_rounded),
              label: Text(
                _imageCount > 0 ? 'Add More Evidence ($_imageCount added)' : 'Add Image/Evidence',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade600,
                foregroundColor: Colors.white,
              ),
            ),

            const SizedBox(height: 40),

            // 6. Submit Button
            ElevatedButton.icon(
              onPressed: _submitReport,
              icon: const Icon(Icons.send_rounded),
              label: const Text('Submit Report to Gram Sabha'),
            ),
          ],
        ),
      ),
    );
  }
}