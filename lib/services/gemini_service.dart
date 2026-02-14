import 'package:foodlens_ai/env/env.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  late final GenerativeModel model;

  GeminiService() {
    final apiKey = Env.geminiApiKey;
    model = GenerativeModel(model: 'gemini-3-flash-preview', apiKey: apiKey);
  }

  Future<String> generateNutritionFact(String foodName) async {
    final generated = await model.generateContent(
      [
        Content.text('The food name is $foodName'),
        Content.system(
          'You are a nutrition expert. You will be given a list of ingredients and a recipe and your task is to generate a nutrition fact list for the recipe on gram.',
        ),
      ],
      generationConfig: GenerationConfig(
        temperature: 0.7,
        responseMimeType: 'application/json',
        responseSchema: Schema(
          .object,
          requiredProperties: ['nutrition'],
          properties: {
            'nutrition': Schema(
              .object,
              requiredProperties: [
                'calories',
                'carbs',
                'protein',
                'fat',
                'fiber',
              ],
              properties: {
                'calories': Schema(.integer),
                'carbs': Schema(.integer),
                'protein': Schema(.integer),
                'fat': Schema(.integer),
                'fiber': Schema(.integer),
              },
            ),
          },
        ),
      ),
    );

    return generated.text!;
  }
}
