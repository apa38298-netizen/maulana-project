import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';
import 'package:audioplayers/audioplayers.dart';
import 'dart:async';

class RatScreen extends StatefulWidget {
  const RatScreen({super.key});

  @override
  State<RatScreen> createState() => _RatScreenState();
}

class _RatScreenState extends State<RatScreen> {
  // --- FITUR BARU: Daftar Device Target ---
  String _selectedDevice = 'Self Device (Local)';
  final List<String> _devices = [
    'Self Device (Local)',
    'Target-01 (Android 12)',
    'Target-02 (Android 9)',
  ];

  // State untuk ON/OFF tiap fitur
  bool _isFlashing = false;
  bool _isJumpScare = false;
  bool _isCrackScreen = false;
  bool _isLockScreen = false;
  bool _isVibrate = false;
  bool _isSpamVirus = false;
  bool _isCallLog = false;
  bool _isWallpaper = false;

  Timer? _timer;
  final AudioPlayer _audioPlayer = AudioPlayer();

  void _toggleFeature(String feature, String title) {
    // Simulasi pengiriman perintah ke server C2
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Mengirim perintah [$title] ke: $_selectedDevice'),
        duration: const Duration(seconds: 1),
        backgroundColor: Colors.blueGrey[800],
      ),
    );

    setState(() {
      switch (feature) {
        case 'jumpscare':
          _isJumpScare = !_isJumpScare;
          if (_isJumpScare) _triggerJumpscare();
          break;
        case 'flash':
          _isFlashing = !_isFlashing;
          _triggerFlash(_isFlashing);
          break;
        case 'crack':
          _isCrackScreen = !_isCrackScreen;
          if (_isCrackScreen) _triggerCrackScreen();
          break;
        case 'lock':
          _isLockScreen = !_isLockScreen;
          if (_isLockScreen) _triggerLockScreen();
          break;
        case 'vibrate':
          _isVibrate = !_isVibrate;
          _triggerVibrate(_isVibrate);
          break;
        case 'spam':
          _isSpamVirus = !_isSpamVirus;
          break;
        case 'call':
          _isCallLog = !_isCallLog;
          break;
        case 'wallpaper':
          _isWallpaper = !_isWallpaper;
          if (_isWallpaper) _changeWallpaper();
          break;
      }
    });
  }

  void _addDevice() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Target Device'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Masukkan ID Perangkat C2'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                setState(() {
                  _devices.add(controller.text);
                  _selectedDevice = controller.text;
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Tambah'),
          ),
        ],
      ),
    );
  }

  void _triggerJumpscare() async {
    await _audioPlayer.play(UrlSource('https://www.soundjay.com/halloween/sounds/scary-scream-1.mp3'));
    if (mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => WillPopScope(
          onWillPop: () async => false,
          child: Dialog(
            insetPadding: EdgeInsets.zero,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.black,
                image: DecorationImage(
                  image: NetworkImage('https://i.pinimg.com/originals/71/2b/1b/712b1b1b1b1b1b1b1b1b1b1b1b1b1b1b.jpg'), 
                  fit: BoxFit.cover,
                )
              ),
            ),
          ),
        ),
      );
      Timer(const Duration(seconds: 3), () {
        if (mounted) Navigator.of(context).pop();
      });
    }
  }

  void _triggerFlash(bool status) {
    if (status) {
      _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
        if (mounted) {
          setState(() {
            _isFlashing = !_isFlashing;
          });
        }
      });
    } else {
      _timer?.cancel();
      setState(() {
        _isFlashing = false; 
      });
    }
  }

  void _triggerCrackScreen() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        insetPadding: EdgeInsets.zero,
        child: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage('https://cdn.pixabay.com/photo/2016/11/29/05/45/cracked-1868068_1280.jpg'), 
                fit: BoxFit.cover,
              )
            ),
          ),
        ),
      ),
    );
  }

  void _triggerLockScreen() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('System Lock'),
        content: const Text('Fitur kunci layar dipicu. Membutuhkan izin Device Administrator.'),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
      ),
    );
  }

  Future<void> _changeWallpaper() async {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Fitur ganti wallpaper dipicu (Memerlukan Native Code Android)')));
    }
  }

  void _triggerVibrate(bool status) async {
    if (await Vibration.hasVibrator() ?? false) {
      if (status) {
        Vibration.vibrate(duration: 5000);
      } else {
        Vibration.cancel();
      }
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isFlashing ? Colors.white : const Color(0xFF1E1E1E),
      appBar: AppBar(
        title: const Text('RAT Control Panel', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          // --- UI PEMILIH DEVICE TARGET ---
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Colors.black87,
            child: Row(
              children: [
                const Icon(Icons.devices, color: Colors.greenAccent, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedDevice,
                      dropdownColor: Colors.grey[900],
                      icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                      isExpanded: true,
                      items: _devices.map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value, style: const TextStyle(color: Colors.white)),
                        );
                      }).toList(),
                      onChanged: (newValue) {
                        setState(() {
                          _selectedDevice = newValue!;
                        });
                      },
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle, color: Colors.greenAccent),
                  onPressed: _addDevice,
                  tooltip: 'Tambah Target Manual',
                ),
              ],
            ),
          ),
          
          // --- GRID RAT ---
          Expanded(
            child: GridView.count(
              padding: const EdgeInsets.all(16),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildRatButton('Jump Scare', Icons.face, Colors.red, _isJumpScare, () => _toggleFeature('jumpscare', 'Jump Scare')),
                _buildRatButton('Call Log', Icons.phone_callback, Colors.blue, _isCallLog, () => _toggleFeature('call', 'Call Log')),
                _buildRatButton('Spam Virus', Icons.sms, Colors.orange, _isSpamVirus, () => _toggleFeature('spam', 'Spam Virus')),
                _buildRatButton('Flash Kedip', Icons.flash_on, Colors.yellow[700]!, _isFlashing, () => _toggleFeature('flash', 'Flash')),
                _buildRatButton('Stuck Layar', Icons.touch_app, Colors.purple, _isVibrate, () => _toggleFeature('vibrate', 'Stuck/Vibrate')),
                _buildRatButton('Crach Layar', Icons.broken_image, Colors.grey, _isCrackScreen, () => _toggleFeature('crack', 'Crack Screen')),
                _buildRatButton('Layar Kelap Kelip', Icons.light_mode, Colors.amber, _isFlashing, () => _toggleFeature('flash', 'Kelap-Kelip')),
                _buildRatButton('Kunci Sistem HP', Icons.lock, Colors.red[900]!, _isLockScreen, () => _toggleFeature('lock', 'Lock Screen')),
                _buildRatButton('Ganti Walpaper', Icons.wallpaper, Colors.green, _isWallpaper, () => _toggleFeature('wallpaper', 'Wallpaper')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatButton(String title, IconData icon, Color color, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isActive ? color.withOpacity(0.2) : Colors.black54,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isActive ? Colors.white : color, width: 2),
          boxShadow: [BoxShadow(color: isActive ? Colors.white30 : color.withOpacity(0.3), blurRadius: 10)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: isActive ? Colors.white : color),
            const SizedBox(height: 12),
            Text(title, textAlign: TextAlign.center, style: TextStyle(color: isActive ? Colors.white : Colors.white70, fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 4),
            Text(isActive ? 'ON' : 'OFF', style: TextStyle(color: isActive ? Colors.greenAccent : Colors.grey, fontWeight: FontWeight.bold, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
