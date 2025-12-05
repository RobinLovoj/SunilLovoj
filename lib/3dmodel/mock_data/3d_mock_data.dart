import 'package:lovoj/app/app_png_images/png_images.dart';

class PopularCategoryItemTemp {
  final String name;
  final String image;
  PopularCategoryItemTemp({
    required this.name,
    required this.image,
  });
}

List<PopularCategoryItemTemp> menCategories = [
  PopularCategoryItemTemp(
    name: 'Shirt',
    image: PngImages.MEN_SHIRT,
  ),
  PopularCategoryItemTemp(
    name: 'Bandhgala\nSuit',
    image: PngImages.BANDHAGALA_SUITs,
  ),
  PopularCategoryItemTemp(
    name: 'Suits',
    image: PngImages.SUIT,
  ),
  PopularCategoryItemTemp(
    name: 'Half\nJacket',
    image: PngImages.HALF_JACKET,
  ),
  PopularCategoryItemTemp(
    name: 'Trench\nCoat',
    image: PngImages.OVERCOAT,
  ),
  PopularCategoryItemTemp(
    name: 'Abayas',
    image: PngImages.MEN_ABAYAS,
  ),
 
  PopularCategoryItemTemp(
    name: 'Polo\nT-Shirt',
    image: PngImages.MEN_POLO_TSHIRT,
  ),
  PopularCategoryItemTemp(
    name: 'Hawaiian\nShirt',
    image: PngImages.MEN_HAWALIIAN_SHIRT,
  ),
  PopularCategoryItemTemp(
    name: 'Field Jacket',
    image: PngImages.MEN_FIEL_JACKET,
  ),
  PopularCategoryItemTemp(
    name: 'Waist Coat',
    image: PngImages.MEN_WAIST_COAT,
  ),
  PopularCategoryItemTemp(
    name: 'Sherwani',
    image: PngImages.MEN_SHERWANI,
  ),
   PopularCategoryItemTemp(
    name: 'Trousers',
    image: PngImages.TROUSER,
  ),
   PopularCategoryItemTemp(
    name: 'Casual\nTrousers',
    image: PngImages.CASUAL_TROUSER,
  ),
  //  PopularCategoryItemTemp(
  //   name: 'Hoodie',
  //   image: PngImages.HOODEI,
  // ),
   PopularCategoryItemTemp(
    name: 'Joggers',
    image: PngImages.JOGGERS,
  ),
  PopularCategoryItemTemp(
    name: 'Wool Coat',
    image: PngImages.WOOL_COAT,
  ),
  // PopularCategoryItemTemp(
  //   name: 'Sweatshirt',
  //   image: PngImages.SWEAT_SHIRT,
  // ),
  
];
List<PopularCategoryItemTemp> womenCategories = [
  PopularCategoryItemTemp(
    name: 'Kurti',
    image: PngImages.KURTI,
  ),
  PopularCategoryItemTemp(
    name: 'Trench\nCoat',
    image: PngImages.OVERCOAT,
  ),
  PopularCategoryItemTemp(
    name: 'Suits',
    image: PngImages.SUIT,
  ),
  PopularCategoryItemTemp(
    name: 'Shirt',
    image: PngImages.SHIRT,
  ),
  PopularCategoryItemTemp(
    name: 'One Piece\nDress',
    image: PngImages.ONE_PIECE,
  ),
  PopularCategoryItemTemp(
    name: 'Abayas',
    image: PngImages.WOMEN_ABAYAS,
  ),
  PopularCategoryItemTemp(
    name: 'Skirt',
    image: PngImages.WOMEN_SKIRT,
  ),
  
  PopularCategoryItemTemp(
    name: 'Anarkali\nSuit',
    image: PngImages.WOMEN_ANARKALI,
  ),
  PopularCategoryItemTemp(
    name: 'Gown',
    image: PngImages.WOMEN_GOWN,
  ),
 
  PopularCategoryItemTemp(
    name: 'Trench Coat',
    image: PngImages.WOMEN_TRENCH_COAT,
  ),
  PopularCategoryItemTemp(
    name: 'Top',
    image: PngImages.WOMEN_TOP,
  ),
  PopularCategoryItemTemp(
    name: 'Sarees',
    image: PngImages.WOMEN_SAREE,
  ),
  PopularCategoryItemTemp(
    name: 'Palazzo',
    image: PngImages.WOMEN_PALAZZO,
  ),
  PopularCategoryItemTemp(
    name: 'Draped\nTop',
    image: PngImages.WOMEN_DRAPED_TOP,
  ),
   PopularCategoryItemTemp(
    name: 'Draped\nDress',
    image: PngImages.WOMEN_DRAPED_DRESS,
  ),
   PopularCategoryItemTemp(
    name: 'Kaftan',
    image: PngImages.WOMEN_KAFTAN,
  ),
   PopularCategoryItemTemp(
    name: 'Lehenga',
    image: PngImages.WOMEN_LEHENGA,
  ),
];

enum FabricE {
  Shirt,
  Suits,
  Bandhgala_Suit,
  Half_Jacket,
  Trench_Coat,
  Abayas,
  Polo_T_Shirt,
  Hawaiian_Shirt,
  Field_Jacket,
  Waist_Coat,
  Sherwani,
  Trousers,
  Casual_Trousers,
  // Hoodie,
  Joggers,
  Wool_Coat,
  // Sweatshirt,


  Kurti,
  Women_Shirt,
  Women_Suit,
  Women_Trench_Coat,
  One_Piece_Dress,
  Women_Abayas,
  Skirt,
  Women_Anarkali_Suit,
  Gown,
  Top,
  Sarees,
  Palazzo,
  Draped_Top,
  Draped_Dress,
  Kaftan,
  Lehenga,

  Other
}
