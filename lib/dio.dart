import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hava_durumu_app/models/foto_model.dart';

class Diokullanimi extends StatelessWidget {
  const Diokullanimi({super.key});

  Future<List<Photo>> getPhotos() async {
    try {
      final dio = Dio();
      const url = 'https://jsonplaceholder.typicode.com/photos';
      final response = await dio.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final List<Photo> photoList = data
            .map((element) => Photo.fromJson(element))
            .toList();
        return photoList;
      } else {
        throw Exception('Failed to load photos: ${response.statusCode}');
      }
    } on DioException catch (e) {
      return Future.error(e.message ?? 'Bir hata oluştu');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Photo>>(
      future: getPhotos(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Hata: ${snapshot.error}'));
        } else if (snapshot.hasData) {
          var photoList = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: photoList.length,
            itemBuilder: (context, index) {
              var photo = photoList[index];
              return Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        child: Text(
                          photo.albumId?.toString() ?? '?',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      title: Text(
                        photo.title ?? '',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(12),
                      ),
                      child: Image.network(
                        photo.thumbnailUrl ?? '',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 200,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey.shade300,
                            height: 200,
                            child: const Center(
                              child: Icon(Icons.broken_image),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        } else {
          return const Center(child: Text('Veri bulunamadı'));
        }
      },
    );
  }
}
