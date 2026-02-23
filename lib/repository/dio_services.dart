import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class OpenRouterService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://openrouter.ai/api/v1',
      headers: {
        'Authorization': dotenv.env['API_URL'],
        'Content-Type': 'application/json',
      },
    ),
  );

  Future<String> getWorkoutFeedback(String prompt) async {
    try {
      final response = await _dio.post(
        '/chat/completions',
        data: {
          'model':
              'google/gemini-2.0-flash-001', // You can use any supported model
          'messages': [
            {
              'role': 'system',
              'content':
                  'You are a professional fitness coach. Provide a 1-sentence summary and 3 bullet points for improvement and keep the feedback short and precise.',
            },
            {'role': 'user', 'content': prompt},
          ],
        },
      );
      // print("AI Response Status: ${response.statusCode}");
      // print("AI Raw Data: ${response.data}");

      return response.data['choices'][0]['message']['content'];
    } on DioException catch (e) {
      // print("Dio Error: ${e.type} - ${e.message}");
      // print("Response Data: ${e.response?.data}");
      return 'Error getting feedback: ${e.message}';
    }
  }
}
