import 'package:spotify_app/models/category_model.dart';

class CategoryOperation {
  CategoryOperation._();
  static List<CategoryModel> categoryOperation() {
    return <CategoryModel>[
      CategoryModel(
        name: 'Top Songs',
        imgeUrl:
            'https://miniflakey.com/wp-content/uploads/2023/05/TopSongs_AppIcon.png',
      ),
      CategoryModel(
        name: 'MJ Hits',
        imgeUrl:
            'https://is1-ssl.mzstatic.com/image/thumb/Purple71/v4/d1/ba/85/d1ba8582-972e-7e02-6f3b-cc47adfc055f/source/256x256bb.jpg',
      ),
      CategoryModel(
        name: 'Africa Songs',
        imgeUrl:
            'https://images.stockcake.com/public/3/b/9/3b9b0e00-ac2a-49d0-986f-fc44cd06a5d6_medium/joyful-drummer-celebrating-stockcake.jpg',
      ),
      CategoryModel(
        name: 'Sound of Salam',
        imgeUrl:
            'https://source.boomplaymusic.com/group10/M00/02/03/4bfa99fc9d2a4b1f9c16569d39a93902H3000W3000_320_320.jpg',
      ),
    ];
  }
}
