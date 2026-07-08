import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

class DetectionPage extends StatefulWidget {
  const DetectionPage({super.key});

  @override
  State<DetectionPage> createState() => _DetectionPageState();
}

class _DetectionPageState extends State<DetectionPage> {
  Interpreter? _interpreter;
  List<String>? _labels;
  File? _image;
  Map<String, double>? _result;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  @override
  void dispose() {
    _interpreter?.close();
    super.dispose();
  }

  // Fungsi untuk memuat model dan label
  Future<void> _loadModel() async {
    try {
      _interpreter = await Interpreter.fromAsset('assets/ml/model.tflite');
      final labelsData = await DefaultAssetBundle.of(context).loadString('assets/ml/labels.txt');
      _labels = labelsData.split('\n');
    } catch (e) {
      print("Gagal memuat model: $e");
    }
  }

  // Fungsi untuk memilih gambar
  Future<void> _pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: source);

    if (pickedFile == null) return;

    final imageFile = File(pickedFile.path);
    setState(() {
      _image = imageFile;
      _result = null;
    });

    _predict(imageFile);
  }
  
  // Fungsi untuk prediksi
  Future<void> _predict(File imageFile) async {
    if (_interpreter == null || _labels == null) return;

    setState(() {
      _isLoading = true;
    });

    // 1. Proses Gambar
    final imageBytes = imageFile.readAsBytesSync();
    final image = img.decodeImage(imageBytes)!;
    final resizedImage = img.copyResize(image, width: 224, height: 224);
    
    var input = List.generate(1, (index) => List.generate(224, (index) => List.generate(224, (index) => [0.0, 0.0, 0.0])));
    for (var y = 0; y < 224; y++) {
      for (var x = 0; x < 224; x++) {
        final pixel = resizedImage.getPixel(x, y);
        input[0][y][x][0] = (pixel.r - 127.5) / 127.5;
        input[0][y][x][1] = (pixel.g - 127.5) / 127.5;
        input[0][y][x][2] = (pixel.b - 127.5) / 127.5;
      }
    }

    // 2. Siapkan Output
    var output = List.generate(1, (index) => List.filled(_labels!.length, 0.0));

    // 3. Jalankan Model
    _interpreter!.run(input, output);

    // 4. Proses Hasil
    final results = output[0];
    
    setState(() {
      _result = {
        for (var i = 0; i < _labels!.length; i++) _labels![i]: results[i]
      };
      _isLoading = false;
    });
  }

  // Fungsi untuk membersihkan
  void _clear() {
    setState(() {
      _image = null;
      _result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mulai Deteksi', style: TextStyle(color: Color(0xFF075F23), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (_image == null)
                _buildInitialUI()
              else
                _buildResultUI(),
              
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Kamera'),
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF075F23), foregroundColor: Colors.white),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Galeri'),
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF83AF91), foregroundColor: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInitialUI() {
    return const Column(
      children: [
        Icon(Icons.image_search, size: 150, color: Colors.grey),
        SizedBox(height: 20),
        Text('Pilih gambar untuk memulai deteksi', style: TextStyle(fontSize: 18, color: Colors.grey)),
      ],
    );
  }

  Widget _buildResultUI() {
    String topLabel = "";
    double topScore = 0.0;
    if (_result != null) {
      _result!.forEach((label, score) {
        if (score > topScore) {
          topScore = score;
          topLabel = label;
        }
      });
    }

    return Column(
      children: [
        Image.file(_image!, height: 300, width: 300, fit: BoxFit.cover),
        const SizedBox(height: 20),
        if (_isLoading)
          const CircularProgressIndicator()
        else if (_result != null)
          Card(
            elevation: 4,
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Text('Hasil Deteksi:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(
                    topLabel,
                    style: const TextStyle(fontSize: 22, color: Color(0xFF075F23), fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Tingkat Kepercayaan: ${(topScore * 100).toStringAsFixed(1)}%',
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
          )
        else
          const Text('Tidak dapat mengenali penyakit.'),
        const SizedBox(height: 10),
        TextButton.icon(
          onPressed: _clear,
          icon: const Icon(Icons.refresh),
          label: const Text('Deteksi Ulang'),
        )
      ],
    );
  }
}