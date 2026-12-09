import 'dart:io';
import 'package:ankh_advisor/components/Constants.dart';
import 'package:ankh_advisor/models/fliter_model.dart';
import 'package:ankh_advisor/models/home_data_model.dart';
import 'package:ankh_advisor/models/land_marks_model.dart';
import 'package:ankh_advisor/models/reviews_model.dart';
import 'package:ankh_advisor/serves/sample_data.dart';
import 'package:dio/dio.dart';

Dio dio = Dio(BaseOptions(
  connectTimeout: const Duration(seconds: 10),
  receiveTimeout: const Duration(seconds: 15),
));


Future<void> getModelUrl() async {
  if (!useLiveBackend) {
    modelUrl = '';
    return;
  }
  Dio dio = Dio();
  Response response = await dio.get(
    'https://landmarks-proejct.onrender.com/api/v1/llm',
  );
  modelUrl = response.data['url'];
  print('modellllll $modelUrl');
}

Future<HomeLandMarksModel> fetchMostRecentData() async {
  if (!useLiveBackend) {
    return sampleHomeData();
  }
  try {
    var response = await dio.get(
        'https://landmarks-proejct.onrender.com/api/v1/landmarks?sort=createdAt');
    //print(response.data['data'][0]['name']);
    return HomeLandMarksModel.fromJson(response.data);
  } catch (e) {
    print('Request error: $e');
    return sampleHomeData();
  }
}

Future<HomeLandMarksModel> fetchRecommendedData() async {
  if (!useLiveBackend) {
    return sampleHomeData();
  }
  try {
    var response = await dio.get(
        'https://landmarks-proejct.onrender.com/api/v1/landmarks?sort=likes');
    //print(response.data['data'][0]['name']);
    return HomeLandMarksModel.fromJson(response.data);
  } catch (e) {
    print('Request error: $e');
    return sampleHomeData();
  }
}

Future<LandMarksModel> fetchData({required String endPoint, String? id}) async {
  if (!useLiveBackend) {
    return sampleLandMark(id ?? '');
  }
  try {
    var response = await dio
        .get('https://landmarks-proejct.onrender.com/api/v1/$endPoint/$id');
    //print(response.data['data'][0]['name']);
    return LandMarksModel.fromJson(response.data);
  } catch (e) {
    print('Request error: $e');
    return sampleLandMark(id ?? '');
  }
}


Future<List<CityModel>> fetchFilter({required String endPoint}) async {
  if (!useLiveBackend) {
    return endPoint == 'cities' ? sampleCities() : sampleTags();
  }
  try {
    Response response = await dio.get('https://landmarks-proejct.onrender.com/api/v1/$endPoint');
    List<dynamic> jsonData = response.data;
    List<CityModel> cities = jsonData.map((item) => CityModel.fromJson(item)).toList();
    return cities;
  } catch (e) {
    print('Request error: $e');
    return endPoint == 'cities' ? sampleCities() : sampleTags();
  }
}

Future<HomeLandMarksModel> getSearch(String search) async {
  if (!useLiveBackend) {
    return sampleHomeData(search: search);
  }
  try {
    var response = await dio.get(
        'https://landmarks-proejct.onrender.com/api/v1/landmarks?search=$search');
    //print(response.data['data'][0]['name']);
    return HomeLandMarksModel.fromJson(response.data);
  } catch (e) {
    print('Request error: $e');
    return sampleHomeData(search: search);
  }
}

Future<HomeLandMarksModel> fetchResultFilter({required String endPoint, required String id}) async {
  if (!useLiveBackend) {
    return sampleHomeData(
      cityId: endPoint == 'tags' ? null : id,
      tagId: endPoint == 'tags' ? id : null,
    );
  }
  try {
    var response = await dio.get(
        'https://landmarks-proejct.onrender.com/api/v1/landmarks?$endPoint=$id');
    //print(response.data['data'][0]['name']);
    return HomeLandMarksModel.fromJson(response.data);
  } catch (e) {
    print('Request error: $e');
    return sampleHomeData(
      cityId: endPoint == 'tags' ? null : id,
      tagId: endPoint == 'tags' ? id : null,
    );
  }
}

Future<dynamic> postImage({required File? image}) async {
  if (!useLiveBackend) {
    return '';
  }
  Dio dio = Dio();

  if (image == null) {
    throw Exception('No file selected');
  }
  FormData formData = FormData.fromMap({
    'file': await MultipartFile.fromFile(image.path),
  });


  try {
    Response response = await dio.post(
      '$modelUrl/predict',
      data: formData,
      options: Options(
        headers: {
          'Content-Type': 'multipart/form-data',
        },
      ),
    );

    print(response.data);

    return response.data;

    // if (response.statusCode == 200) {
    //   return PredictedClass.fromJson(response.data);
    // } else {
    //   throw Exception('Failed to post message');
    // }
  } catch (e) {
    throw Exception('Failed to post message: $e');
  }

}

Future<dynamic> postInfo({required String className}) async {
  if (!useLiveBackend) {
    return sampleChatReply;
  }
  Dio dio = Dio();


  if (className.isEmpty) {
    throw Exception('No file selected');
  }

    Response response = await dio.post(
      '$modelUrl/chat',
      data : {'class_name' : className,},
    );

    print(response.data.toString());
    return response.data;


}

Future<dynamic> postTextQ({String? className = '',required String question}) async {
  if (!useLiveBackend) {
    return sampleChatReply;
  }
  Dio dio = Dio();
  // if (className!.isEmpty) {
  //   throw Exception('No file selected');
  // }
    Response response = await dio.post(
      '$modelUrl/chat',
      data : {
          'class_name' : className,
          'user_question' : question,
      },
    );
    print(response.data.toString());
    return response.data;
}

Future<dynamic> toggleLike({required String id,required String token}) async {
  Dio dio = Dio();



  Response response = await dio.patch(
     'https://landmarks-proejct.onrender.com/api/v1/likes',
    data : {
       'landmark' : id,
    },
    options: Options(
      headers: {
        "Authorization": "Bearer $token"
      },
    ),
  );

  print(response.data.toString());
  return response.data;


}


Future<dynamic> postReview({required String landMark,required int starsNumber, required String message,required String token}) async {
  Dio dio = Dio();
  print('$landMark $starsNumber $message' );

  Response response = await dio.post(
     'https://landmarks-proejct.onrender.com/api/v1/reviews',
    data : {
      "landmark":landMark,
      "stars":starsNumber,
      "message":message
    },
    options: Options(
      headers: {
        "Authorization": "Bearer $token"
      },
    ),
  );

  //print(response.data.toString());
  return response.data;


}


Future<List<Review>> fetchReviews({required String id}) async {
  if (!useLiveBackend) {
    return sampleReviews(landmarkId: id);
  }
  try {
    Dio dio = Dio();
    Response response = await dio.get('https://landmarks-proejct.onrender.com/api/v1/reviews/$id');
    List<dynamic> jsonData = response.data;
    List<Review> reviews = jsonData.map((item) => Review.fromJson(item)).toList();
    return reviews;
  } catch (e) {
    print('Request error: $e');
    return sampleReviews(landmarkId: id);
  }
}




Future<List<dynamic>> getAllLikes({required String token}) async {
  if (!useLiveBackend) {
    return [];
  }
  Dio dio = Dio();

  Response response = await dio.get(
    'https://landmarks-proejct.onrender.com/api/v1/likes',
    options: Options(
      headers: {
        "Authorization": "Bearer $token"
      },
    ),
  );

  print(response.data.toString());
  return response.data;
}


Future<List<dynamic>> getSuggestQuestion() async {
  if (!useLiveBackend) {
    return sampleQuestions();
  }
  Dio dio = Dio();

  Response response = await dio.get(
    '$modelUrl/suggest',
  );

  //print(response.data);
  return response.data;
}


Future<List<String>> getClassesNames() async {
  if (!useLiveBackend) {
    return sampleClasses();
  }
  Dio dio = Dio();

  Response response = await dio.get(
    '$modelUrl/classes',
  );

  //print(response.data);
  return response.data;
}




