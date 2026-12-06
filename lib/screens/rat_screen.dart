import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:wallpaper_manager_flutter/wallpaper_manager_flutter.dart';
import 'dart:async';
import 'dart:math';

class RatScreen extends StatefulWidget {
  const RatScreen({super.key});

  @override
  State<RatScreen> createState() => _RatScreenState();
}

class _RatScreenState extends State<RatScreen> {
  bool _isFlashing = false;
  Timer? _timer;
  final AudioPlayer _audioPlayer = AudioPlayer();

  void _triggerJumpscare() async {
    // Mainkan suara jumpscare
    await _audioPlayer.play(UrlSource('https://www.soundjay.com/halloween/sounds/scary-scream-1.mp3'));
    
    // Tampilkan gambar jumpscare full screen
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
                  image: NetworkImage('https://i.pinimg.com/originals/71/2b/1b/712b1b1b1b1b1b1b1b1b1b1b1b1b1b1b.jpg'), // Placeholder gambar seram
                  fit: BoxFit.cover,
                )
              ),
            ),
          ),
        ),
      );
      // Tutup otomatis setelah 3 detik
      Timer(const Duration(seconds: 3), () {
        if (mounted) Navigator.of(context).pop();
      });
    }
  }

  void _triggerFlash() {
    setState(() {
      _isFlashing = !_isFlashing;
    });
    if (_isFlashing) {
      _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
        if (mounted) {
          setState(() {
            _isFlashing = !_isFlashing;
          });
        }
      });
    } else {
      _timer?.cancel();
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
                image: NetworkImage('https://cdn.pixabay.com/photo/2016/11/29/05/45/cracked-1868068_1280.jpg'), // Gambar layar pecah
                fit: BoxFit.cover,
              )
            ),
          ),
        ),
      ),
    );
  }

  void _triggerLockScreen() {
    // Intent untuk mengunci layar (butuh akses Device Admin di implementasi asli)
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
    try {
      final int location = WallpaperManagerFlutter.HOME_SCREEN;
      // URL gambar baru
      const String wallpaperUrl = 'https://i.pinimg.com/originals/8e/1a/2c/8e1a2c7e5b5f6c4e3f4d5e6f7a8b9c0d.jpg'; 
      // Catatan: wallpaper_manager_flutter di Android 9 butuh file path, bukan URL. 
      // Di production, unduh dulu filenya, lalu set. Di sini kita set via Intent.
      await WallpaperManagerFlutter().setWallpaperUrl(wallpaperUrl, location);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Wallpaper berhasil diubah')));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Gagal ganti wallpaper: $e')));
      }
    }
  }

  void _triggerVibrate() async {
    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(duration: 5000);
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
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _buildRatButton('Jump Scare', Icons.face, Colors.red, _triggerJumpscare),
          _buildRatButton('Call Log', Icons.phone_callback, Colors.blue, () {
            // Logika ambil call log butuh plugin call_log dan izin
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mengambil Call Log... (Butuh Izin)')));
          }),
          _buildRatButton('Spam Virus', Icons.sms, Colors.orange, () {
            // Logika spam SMS butuh plugin flutter_sms dan izin
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mengirim Spam SMS... (Butuh Izin)')));
          }),
          _buildRatButton('Flash Kedip', Icons.flash_on, Colors.yellow[700]!, _triggerFlash),
          _buildRatButton('Stuck Layar', Icons.touch_app, Colors.purple, _triggerVibrate),
          _buildRatButton('Crach Layar', Icons.broken_image, Colors.grey, _triggerCrackScreen),
          _buildRatButton('Layar Kelap Kelip', Icons.light_mode, Colors.amber, _triggerFlash),
          _buildRatButton('Kunci Sistem HP', Icons.lock, Colors.red[900]!, _triggerLockScreen),
          _buildRatButton('Ganti Walpaper', Icons.wallpaper, Colors.green, _changeWallpaper),
        ],
      ),
    );
  }

  Widget _buildRatButton(String title, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black54,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color, width: 2),
          boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 10)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 12),
            Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
