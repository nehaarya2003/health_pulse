import 'package:google_generative_ai/google_generative_ai.dart';
import '../../../../core/config/app_config.dart';

class GeminiDataSource {
  // If you get a "model not found" error, open aistudio.google.com,
  // check the current Flash model name, and change it here.
  static const String _modelName = 'gemini-2.5-flash';

  final String apiKey;

  GeminiDataSource({String? apiKey})
      : apiKey = apiKey ?? AppConfig.geminiApiKey;

  bool get isConfigured => apiKey.isNotEmpty;

  Future<String> generate(String prompt) async {
    final model = GenerativeModel(
      model: _modelName,
      apiKey: apiKey,
      generationConfig: GenerationConfig(temperature: 0.6),
      systemInstruction: Content.system(
        'You are a friendly wellness coach inside a health tracking app. '
            'You give general wellness information only. You never diagnose '
            'conditions and never replace a doctor. Be calm, specific and brief.',
      ),
    );

    final response = await model
        .generateContent([Content.text(prompt)])
        .timeout(const Duration(seconds: 25));

    final text = response.text?.trim();
    if (text == null || text.isEmpty) {
      throw Exception('Empty response from Gemini');
    }
    return text;
  }
}