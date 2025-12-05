import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';

class QuickOrderSetupList {
  final String title;
  final Widget image;

  QuickOrderSetupList({required this.title, required this.image});
}

List<QuickOrderSetupList> quickOrderList = [
  QuickOrderSetupList(
    title: 'Set Order Number',
    image: ReusableSvg(
      imageName: SvgImages.add_product_svg,
    ),
  ),
  QuickOrderSetupList(
    title: 'Add Product',
    image: ReusableSvg(
      imageName: SvgImages.add_product_svg,
    ),
  ),
  // QuickOrderSetupList(
  //   title: 'Measurements Setup',
  //   image: ReusableSvg(
  //     imageName: SvgImages.mesaurment_setup_svg,
  //   ),
  // ),
  // QuickOrderSetupList(
  //   title: 'Button Setup',
  //   image: ReusableSvg(
  //     imageName: SvgImages.button_setup_svg,
  //   ),
  // ),
  // QuickOrderSetupList(
  //   title: 'Embroidery Setup',
  //   image: ReusableSvg(
  //     imageName: SvgImages.embroideryImg,
  //   ),
  // ),
  // QuickOrderSetupList(
  //   title: 'Thread Setup',
  //   image: ReusableSvg(
  //     imageName: SvgImages.thread_setup_svg,
  //   ),
  // ),
];

List<String> femaleCategories = [
  'Formal Suits',
  'Tuxedo',
  'Blazer',
  'Kurti',
  'Shirt',
  'Formal Blouses',
  'Formal Skirt',
  'Formal Pants',
  'Ceremonial Suits',
  'Sarees',
  'Anarkali Suit',
  'Lehenga',
  'Blouse',
  'Gown',
  'Pants',
  'Skirt',
  'Casual Shirt',
  'Top',
  'Dress',
  'Sweatshirt',
  'Abaya',
  'Casual Pants',
  'Trouser',
  'Jeans',
  'Casual Skirt',
  'Shots',
];
List<String> maleCategories = [
  'Suits',
  'Tuxedo',
  'Blazers',
  'Vest',
  'Shirt',
  'Pant',
  'Ceremonial Suits',
  'Ceremonial Tuxedo',
  'Ceremonial Shirt',
  'Sherwani Set',
  'Nehru Jacket',
  'Kurtas Set',
  'T-Shirt',
  'Casual Shirt',
  'Polo Shirt',
  'Trousers',
  'Casual Pants',
  'Jeans',
  'Sweatshirt',
  'Joggers',
  'Shots',
];

List<String> formalmenCategories = [
  'Suits',
  'Tuxedo',
  'Blazers',
  'Vest',
  'Shirt',
  'Pant',
];
List<String> formalwomenCategories = [
  'Formal Suits',
  'Tuxedo',
  'Blazer',
  'Kurti',
  'Shirt',
  'Formal Blouses',
  'Formal Skirt',
  'Formal Pants',
];

List<String> ceremonimenCategories = [
  'Ceremonial Suits',
  'Ceremonial Tuxedo',
  'Ceremonial Shirt',
  'Sherwani Set',
  'Nehru Jacket',
  'Kurtas Set',
];
List<String> ceremoniwomenCategories = [
  'Ceremonial Suits',
  'Sarees',
  'Anarkali Suit',
  'Lehenga',
  'Blouse',
  'Gown',
  'Pants',
  'Skirt',
];

List<String> casualmenCategories = [
  'T-Shirt',
  'Casual Shirt',
  'Polo Shirt',
  'Trousers',
  'Casual Pants',
  'Jeans',
  'Sweatshirt',
  'Joggers',
  'Shots',
];

List<String> casualwomenCategories = [
  'Casual Shirt',
  'Top',
  'Dress',
  'Sweatshirt',
  'Abaya',
  'Casual Pants',
  'Trouser',
  'Jeans',
  'Casual Skirt',
  'Shots',
];

class ProductCategory {
  final String title;
  final List<CategoryStyle> style;

  ProductCategory({required this.title, required this.style});
}

List<ProductCategory> styles = [
  ProductCategory(title: 'Collar Styles', style: collarStyle),
  ProductCategory(title: 'Cuffs Styles', style: cuffStyle),
  ProductCategory(title: 'Sleeves Styles', style: sleevesStyle),
  ProductCategory(title: 'Hemline', style: hemlineStyle),
  ProductCategory(title: 'Fit Preference', style: fitStyle),
  ProductCategory(title: 'Placket', style: packetStyle),
  ProductCategory(title: 'Pockets', style: pocketStyle),
  ProductCategory(title: 'Yoke Styles', style: yokeStyle),
  ProductCategory(title: 'Back Styles', style: backStyle),
];

class CategoryStyle {
  final String title;
  final String imageUrl;
  final double imageWidth;
  final double imageHeight;

  CategoryStyle({required this.title, required this.imageUrl, this.imageWidth = 80, this.imageHeight = 80});
}

List<CategoryStyle> collarStyle = [
  CategoryStyle(
    title: 'Cutaway',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698300221010.png',
    imageWidth: 80.w,
    imageHeight: 56.h,
  ),
  CategoryStyle(
    title: 'Semi-Cutaway',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698300262289.png',
    imageWidth: 80.w,
    imageHeight: 56.h,
  ),
  CategoryStyle(
    title: 'Two Button classic',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698300300191.png',
    imageWidth: 80.w,
    imageHeight: 56.h,
  ),
  CategoryStyle(
    title: 'Mandarin',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698300340329.png',
    imageWidth: 80.w,
    imageHeight: 56.h,
  ),
];

List<CategoryStyle> cuffStyle = [
  CategoryStyle(
    title: 'One Button Notched',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698300729408.png',
    imageWidth: 62.w,
    imageHeight: 42.h,
  ),
  CategoryStyle(
    title: 'Button Rounded',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698300760876.png',
    imageWidth: 62.w,
    imageHeight: 42.h,
  ),
  CategoryStyle(
    title: 'Convertible Cuff',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698300790215.png',
    imageWidth: 62.w,
    imageHeight: 42.h,
  ),
  CategoryStyle(
    title: 'Two Button Notched',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698300820221.png',
    imageWidth: 62.w,
    imageHeight: 42.h,
  ),
];

List<CategoryStyle> hemlineStyle = [
  CategoryStyle(
    title: 'Classic',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698301160732.png',
    imageWidth: 80.w,
    imageHeight: 80.h,
  ),
  CategoryStyle(
    title: 'Rounded',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698301186803.png',
    imageWidth: 80.w,
    imageHeight: 80.h,
  ),
  CategoryStyle(
    title: 'Shirttail',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698301210799.png',
    imageWidth: 80.w,
    imageHeight: 80.h,
  ),
];

List<CategoryStyle> fitStyle = [
  CategoryStyle(
    title: 'Regular Fit',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698301285921.png',
    imageWidth: 110.w,
    imageHeight: 76.h,
  ),
  CategoryStyle(
    title: 'Relaxed Fit',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698301311941.png',
    imageWidth: 110.w,
    imageHeight: 76.h,
  ),
  CategoryStyle(
    title: 'Slim Fit',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698301558485.png',
    imageWidth: 110.w,
    imageHeight: 76.h,
  ),
];
List<CategoryStyle> sleevesStyle = [
  CategoryStyle(
    title: 'Long Sleeves',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698301632925.png',
    imageWidth: 46.w,
    imageHeight: 85.h,
  ),
  CategoryStyle(
    title: 'Short Sleeves',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698301663331.png',
    imageWidth: 46.w,
    imageHeight: 85.h,
  ),
];

List<CategoryStyle> packetStyle = [
  CategoryStyle(
    title: 'Covered Placket',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698301749133.png',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  CategoryStyle(
    title: 'Pleated Tuxedo Placket',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698301776653.png',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  CategoryStyle(
    title: 'French Front Placket',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698301801468.png',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  CategoryStyle(
    title: 'Wide Front Front Placket',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698301828108.png',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
];

List<CategoryStyle> pocketStyle = [
  CategoryStyle(
    title: 'Box Pleat Flap',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698301971278.png',
    imageWidth: 80.w,
    imageHeight: 80.h,
  ),
  CategoryStyle(
    title: 'Box Pleat',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698301997653.png',
    imageWidth: 80.w,
    imageHeight: 80.h,
  ),
];
List<CategoryStyle> yokeStyle = [
  CategoryStyle(
    title: 'Split Yoke',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698302304474.png',
    imageWidth: 80.w,
    imageHeight: 65.h,
  ),
  CategoryStyle(
    title: 'Normal Yokes',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698302330692.png',
    imageWidth: 80.w,
    imageHeight: 65.h,
  ),
];

List<CategoryStyle> backStyle = [
  CategoryStyle(
    title: 'Centre Pleat',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698302419594.png',
    imageWidth: 95.w,
    imageHeight: 65.h,
  ),
  CategoryStyle(
    title: 'Darted Back',
    imageUrl: 'https://lovoj.s3.amazonaws.com/uploads/SubCategoryImageFiles/1698302444541.png',
    imageWidth: 95.w,
    imageHeight: 65.h,
  ),
];

// Measurments Style
class Mesaurment {
  final String title;
  final String imageUrl;
  final double imageWidth;
  final double imageHeight;

  Mesaurment({required this.title, required this.imageUrl, this.imageWidth = 80, this.imageHeight = 80});
}

List<Mesaurment> femaleStyle = [
  Mesaurment(
    title: 'Neck',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/a524/23c2/4cf109f64109f7be5064b628401f071f?Expires=1699833600&Signature=RXz9RTg0Jf2Tdc-fvB82Qcapirr3gVuEKN~KY9YImHXvbNHz8i5CM5LeMq5edxemCWwUv2rMmaAcYnzIh9jnnHkUY28HG1XWUYyOiveQzfas16RNW8Zu6nAO5V~9kS7v2i-RMv9~aD~sX9Lty3ZNVME6hZVy1IQtHLjrMBHXP1fYN7yD1DSUnZdgL2ieorhMsAU3USK6N5~~aURv7mZXkBkDJ2grfFn6h2u79m1uoPmGDyvzSyN5HIovW8TfwJSVtrAuV-B8Q7oHEhO3apMNG1IYeKq4j3Ax1fvwem7adoIH9lf8yPOG4gKWaGnuZTyzTGEacY81I2p3-vt2O9jffA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  Mesaurment(
    title: 'Half Shoulder',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/35db/79b5/8dbc967e89817b370bf0ab26c3a12623?Expires=1699833600&Signature=iu3j3w5cvm5Hy7tIVMUE5NGU4h7OWem1fn9V-6mI9KM2yHfjJALyQVF2L1Bv6L6t6IwH6ElP83UskPc8tBzQHYVzIShAUTqtIgI9zhuWZjtAqxAb5Q6xNN~SRgd5UEZNzKmxcT9So2ccJmafoZEhvIa2mS268NtDEEk2qaoaeXb5J-FPMwuY~Ype7tEBpEofxD5AUzlU-1tnlng7y3C1K0pSPnz8zZpSetoGujNaGGTT9yzyShAptYnGD-VhCRVvktuBBAuUSOKhfdOuDnVkFoFrNdzgN3c6HSWk7ltHWjV9fQV0VsXh506Ngt9iJL6eZtJ~7peZZeljndLx5RUrzw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  Mesaurment(
    title: 'Full Shoulder',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/e228/7cba/3ae79f8b5691fd1552ab4f57ebe7f138?Expires=1699833600&Signature=mp6fh8pZWBIX3xSve9XNKucWW4VaJ08CVhglo4wnC69p~-8f483FYFgHJMCdCCKn2asvqU8DdzBtb5Uev1PhmuI0ytJFUy~OXh7Bg6Z6iNo~UpCwSLOZRPy6s23AvAMVQvJ2c6m~vpZ39hK9sxnMlGYepZ4x5-69~cZ3sHhwm0~dw7liOT-jiKieF4IPXjG-RP-sup6ikGa7Y3WGQROtnx92kc3HJ4GV0bhYPogUZTQRY2BMVHA02TuK8u4~5x1qM0kWyb5d375XzolAEmjW~kVTwGEhT8aDQaswQd8ltIPytggy0c5El7XW60seZVzGKV22iJNfNqPwcspKWGD-qg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  Mesaurment(
    title: 'Armscye',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/f3de/0ffb/9b5ec608ed6fdef952a9b96de78e248e?Expires=1699833600&Signature=DD8ysL27Gt4-MVoOs9nhJ3W4ebhpOEXYnbte~VjzDZO6WlDO9FI5NZ2skUp1jL7w4iMYQ-rmAEbtenh8zYIcKxf7QNR4c6oofpg-12fPELeWkwUfSpO5YA9fLRq-S-9Veuj7Xrs9TNBcaz78~ZYB5Kts5Zwy2Z2~NXMpZY2PJ72~gAEflhjxjqL8IH~b9ii4aLIYvyLu3cM28MXHVyKaU-0MX0pwIWzheyPvQ8P5KgtL4qDu~k84zH1-5p15RCKwFVmPmJl~KlxthkJsiI1R047OiNdIioTMoJnHr2q1yPhc3B0pnrQHePFDymgE0anxJLHHzmXgduxPwG3ssULqOw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  Mesaurment(
    title: 'Overarm',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/b788/7c1b/977b3d680d44b9323b6e678f367c6975?Expires=1699833600&Signature=WC6mFElMP7Z~p9X7btFrcqPf9uL-jphA4dTmsaN7C3WxNmEOH90RGGSaHA9LgWssK1EdOXtsOjVC3J4ZhrEr7xJWsoVnM9QZMoyAn93SQSImjE~ONnPzonsvSt8LYVFES51hUgvMz4KK0HjmDdiy5juVOVabK204pvayNEGd~uY7efXkCeLuY4i66NtIMH9HVRr95Tt~Xx60gs2QPSgLUFkM56SR82h7XjKX8Hy9ImIxCWrl1u5~4kD19pgro2tJBmLMPf~TGC5B3KyZprvXncu7FPMim8HeKC9U09-1xjoCzhD6wyqbOsL9lqeN5hwEhWRowZiHp5ehyfcB1WtPZg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  Mesaurment(
    title: 'Chest',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/ef0d/6290/c77f0be500189577795b2665d733fb28?Expires=1699833600&Signature=en861goZ53J6SzSgZkXexMB3ZgCDP1wZRftmXnM2KfOamFsF6e6zFPD8x4~SaaVSiNKWBBdxkxERBQFzVQKWKk235ZH7H-QPl88uXWqRapZZBIFjG6Vv47ii-26sMKwPg9oRifDa4uchSt3WphqwKdPkChAKior-vgcc29wJEx1Qz0IHYxj9KtaXjN5KSYokPKvP4nMYjBDfCMukpbAWCcWvo3YB7jbAPKn29FDJDQW~gRHx0zRMpZGjfw5btXVePW5glt-wBjhcp-Y6R0ltr0xiRJp5kPAKW2ybVUCcx45Z-jLDoL68lFfJNRpQQAR-cYaZjA33aFQaTYpRrpWNbQ__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  Mesaurment(
    title: 'Front Jacket ',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/9b03/d4f6/a9935ce4851cd6936829b6a5a88cef87?Expires=1699833600&Signature=hukE64s8S9c73UYDkiinFo3ZmfGud4~8F6zf5NgOCw4iTDeeLzjN7dW68DZhAQHM6yXddAsqXGwaYeFbl0sM2lFDfAcdXWCwe1Epz1ruscaqKPdVIspTP3HUyNguWUwFNAwy-nuaC4zAAiGyXMQkNN9EhFm6jNu6SECvsjAADc-PHQ0UzjghEWgt1xDXdr7Qiwvp5wtusrYAw-KIDkyA0XdsyyT-Upjq7V~Ie6Uhn1WC71NwX0pnab6EGuxXn56Fd1rnB1NhxaFXTQgMq5AtvgO2cg8TLvo1KEMM7~5xPgo77svCqUCwCrYNrY3TMfzbraYnO5RFTVQikdx1hlQStA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  Mesaurment(
    title: 'Sleeve',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/e5cd/eca8/308c310ab50769337602915f6447f8a8?Expires=1699833600&Signature=OGgRRfTpOYuHLTAD7eNueKLpqN1N~6Zs4Al7sNKxbTc~z8O2~ExmGQMZ9qVHe2e4YPvlbIvR~JAR2539Fp-rDPQHysR6HPrUu68nOvBP5b1QjtUShvltfPIrzXwBLnrynGPb4okX7UqgDt6jYUJxRty-9rjwj5iCTRyg~GiQTl1j88F3yYDgVTQSQgClVQ9gzNXSqmys4QNSYFcJSSyL0B~9SBG92x58F5rrypC0MJM8K~Vs6hutRrJtI8jqqBr9swnP8YMVUQnaoQlmNgX4a6-bHkZCC8ckVXW6Ly7AhPSFmSUGAnSunfh5xkqooQXBhUgca8niqFM-OEsPzIc-Ug__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
];

List<Mesaurment> MaleStyle = [
  Mesaurment(
    title: 'Neck',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/71fa/0275/eabe9863e007d686cc32d652afa84c47?Expires=1699833600&Signature=DvOe5u9EGj23buYrQ3lkUcsi86aNIoRCwAVluFic-KDjUyS4F9eJ7feoCjWNnK4vF6xyCW55hUke7O5Btc2Q4kMoaaBf5cAVHdtUMRuzfiMWM8MLtQDauf1jkqeV4ztlvQzkWcR1hxSOs3BWzAGgvyXQQkwyk8am5yXkMa3gfBLfZ6k~XGZuAHcpTii3Unk3JefepJ82eZ~JLEfwTSjOA2g4mFrqQ0O5QaBWGfhjsy2YIcQF4L38ep0-vnzwcXnSBbLq3i448X~Yox76yLg~TttPVvdHlnbOQnLy3pbTj42nyvlmCCbn8m2rKXg76k9SXe7IBn8oDY5FFr3jnvcL3g__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  Mesaurment(
    title: 'Half Shoulder',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/eaea/f4c7/e9dbd85f9a3591a9050dbdef62d17fa7?Expires=1699833600&Signature=NV7TT9JE5Ca4Xy0M7Opv8CR21eR1ck-r3CIaKJANrhfaG4YQyMJ1CcqDa6T4b74-pyfiBIdVL4HWjsrBV-1hp9Ise1d6GD1VTxqrHjUqPJ94NWqw5S2CbzDIvfplSw3gyTiVnVXrihdMUTf6sjSNGVtHChIAqb4bgPyIDYBuFpn997JGdsQkEU2GruMB8qY2yNfAo4dMWkdTVg4t1qCODm0KRwllcbuZSyDv19Mudi2JGA~eOHuaAHwgsoZzltYd4MC3BYFHmHo3aIzrpAamtNrmRyEvAwRxVMntKY2rPqWoYTWw0wQvLcx8KnWmg0Aez68hLv63aUYto96Vb2bZSw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  Mesaurment(
    title: 'Full Shoulder',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/e09f/fcc3/271b419f71f0ba9b8f4154f83e471214?Expires=1699833600&Signature=WC05io7GAfYbdQKL9Famg9t6k-Nf1cfq6VU40an6BDK~vHpJ3zihTxZb0o2Q7iMebBCLUmMmHT-LNqfhh0HgsKen~iaB5dq1tZawp2TEeV8Hol73y3i9QE9cY9gRoJyVqTzENBXYHHqorDyRp7CZKMTrmTv4Vhnzv3NeNy-dycNZ2~T~QwyWVTnkZXIstg3mBtE8hlDEHBSNjc6919N4xJg1ZWctuWoekBGnYfVv-e927vYCCXPx8wXppXzZZLjN4kBv04eJ0bv4p~XtUgG8tWl9zVVO5fKdeqrSgRGR0X823xc6vEF7EDmrV1pKQWwQnbu1D2WR8Lz6zP7uLu2AQg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  Mesaurment(
    title: 'Armscye',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/29b0/7002/59470311ff7077e6ba7ae32cff5b95fa?Expires=1699833600&Signature=aTl2CAGPc3rpCNpPoevwTOBuujbF~6VU9kIDqaEYowF7~Tq~e6L7gFVfLqfrsf5wi5pUPHglBfP08b2vRgMl9wpC91IRcZhQZeweyGT9vE-CifUmt~lYNS23mJDMhOxrs1Zj~Nc5x2~-or66~y8lYEWB~lxrC4nRqScPGDces2BL6zy-v36uWPdEkjufXRo5FWsHp0hthfYEWAVfh3XZTfSZhHVSGF5PFRTAtQDHYt2qoIFtksyWFUZyrCoWz5fxyoCa36G-IzQPomfDSrOshczjPh-uGYxbxawp7RX8pKxEqSFsksMvQxT~Dre9I9~RDAnMGkn7Er4ez34cJkNEgg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  Mesaurment(
    title: 'Overarm',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/5e6e/5230/a2407aba399322df5e519d5a3d8d6f3b?Expires=1699833600&Signature=AMw5buNKEROv1R-8m5IYmEQUWu-nOsHAtZxzBn5T-k9fD9BBOifDxwiChMrTQiZoztPZs8v07dT5jRD7FdzKExXYEknvgRA6iTj5cpGDdSwQI9VH2U2xEkB4MgIeg0f-DdkEYmDz0O6vJchMSaKuHYOIWYY84CmEL7Y7yW5~JltcZmkIGFJSKUjLMEqfHENVXVDleeeHsOBH9GLm0KSbrnkKt0wKvEoiTHBMs9TnWUoInHaNvyZvYMWTjq58oDonCggzVinc82RRr6ZG4wVFVjKKcsG7UjOyluEa5Ydr-b4zPsJhpq9HQ-pGAq4Cw4t0PdHdefslFWJldt11w3nx7g__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  Mesaurment(
    title: 'Chest',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/daba/e3c1/b05d480a26f9d5933d4cf80f32b96a0e?Expires=1699833600&Signature=Qfl0Ox4IPpopXwcQnLIhZPX4ZbZSQyqxXA4-ACMu-74HCFEfbfYXY8s-PwgnoCgrlr30JpW7Xjfbm1E~GXU~KOs0GxaWD0RGh7pj3VCkQ~SN41ZolJ2NyzAV2zSEmiUbmBgMYOXLDOCg6YRUJ2A2NYXcA07VChbyrNyILqIGM36X1BNt7y4jJn5RIsEi7yOIkQ9mxBT-KqJuunYxB6-za4oyus3a-STXxDzpKG~amj4etdauTBwKqf4pbcRagW-2KYmuJMxceP0pFdburlMvk7JOOoJ73gI8Yx3srF-chu5U9ooFkfQVitH5jnO42x0n~0-dr7cuMwaFRTTSCFMp-w__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  Mesaurment(
    title: 'Front Jacket ',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/b89c/f416/b5d129da4df96c77104fa4e368d8fe5d?Expires=1699833600&Signature=dkOLzkrwjkKZ0Ie2TFCsOkc0Z~HyDsnFzaiY9jXt3YqNyB9elV4s7Q8IS4m~-aYKEzsFIMpnlKiFLpmSOrou-aSunCJp2JKVa1fzAZ074yhSWgMLJlTw8yaSASsWrh5q8lcK96j6xzeTghzkx3D0aSQhIOXGjfExrazQ-G9EPvNS8xJjMnmfY5HZ09z1ui-M1dWYCkO6XJJ4hBMDC9j5aeLxcLTSGKyBHrT1fBLaW7ImNzSMLEbl1Di1c7Ji3a9RrCiT-rbLBhpntTYrR282AKjPvhGURj4~P572NvjIObyr4eaXlfY7WBMaP6DX4wQ1g21N3tyZtJxwAEy2I3xh8w__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
  Mesaurment(
    title: 'Sleeve',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/07e5/f67e/775b6e19e879a0fcc9cd167fb9c31520?Expires=1699833600&Signature=ohpKuBQX45oYz2ZzAaXWdA9JixMKiN40llmSUycGzCoR2gPkypaZUHUXtjjA2tdiLMLx4rP3VD5VlKOEuKj0p79WGFon6oDeja~KKZb2reSiaQB0m~nAPIZhXb4FX3P6jwCwYgGOEAlRctJQyWdWEVP8kdx98NgHXCyUK~ZheqpsAh0STc1r5v~cGBjq1dEt7Pm5xSXg5akjl1qxpqY-U~JxqFDJ9AGRNPfCGTO5PchIQfYjjOkqRTOIiq~cb7nMY3LscBxjpCPEqrBWoroxFJHItWwujF5Y7eoLbBNNnj9cRtOPezmtw39kFrcb~QDOG-Ww55G3gXxjyTPTn8~~aw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 60.w,
    imageHeight: 60.sp,
  ),
];

//Button SetUp List

class ButtonSetupList {
  final String title;
  final String imageUrl;
  final double imageWidth;
  final double imageHeight;

  ButtonSetupList({required this.title, required this.imageUrl, this.imageWidth = 50, this.imageHeight = 48});
}

List<ButtonSetupList> buttonSetupList = [
  ButtonSetupList(
    title: 'Kelly Green',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/6ec9/3e69/039fba4a9030630f873ae1766937d37c?Expires=1700438400&Signature=q5tk4pF6acRferOT2lU7Z1Ykw72DSploekYGivwMJmZQGZp4YOcbI-mM6b-vTy~1UAINyvSh~Fx-07bfEhgBYBV9pTz60UcWlBr2iSsKVm73wbhz8UXO0vClTYCs1tZ71C3cHyB1iG65fRfy0qLA9rQNB1JIhT0h9ixIDcoQzsUW-qrvFn5-XlT3Z4F46rcpxQzD6nITYajxT2kJgm8A5zToiJbeKC0Lr1gHnkiJbtfuaEKMHrLMzoOzfSW7xr8-nLmQHVzB1ECEMdpwGnToVi7T5zx875AElRzBlds7986dcZcwKqSWScAyOsgzuOyhODKB52bqquCVbeJ63vc1vA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 50.w,
    imageHeight: 48.sp,
  ),
  ButtonSetupList(
    title: 'Dark Blue',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/f435/696b/5771d5b1497dd825e94a27ecd6b43ff9?Expires=1700438400&Signature=M2jvQ-78MR~f1oXzXhFyp9Yo53c3dRCyQYcCaICCx~zGS0nt0vSeuV4cpZvBhdMRXqtLo0Z9hLAjSwcwCt77qW-YiIopmxW7iaPP3nZ0kjFV9ScfJeXmeoV6oXez~oU-Ibi6r11CAwnbphbIWvlHwiuoNKcYGbF4WTzVxauiD~Exk1FrT-Q4GtNbEnlskGZa8CWOGdv84~vwfF6xi31XrurKJ0fa5Sm4MM48hWJ3S-E6mmiv~NwEa0zTq7I5IZCeF8pwktnlGJMzZybqUvNuoHGbKML-ao0JB8dYSW8A9XhEwRBnG3-dpenIsMtJRMhnf38Jq6QKyLpzzjhUGMiu~g__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 50.w,
    imageHeight: 48.sp,
  ),
  ButtonSetupList(
    title: 'Lite Green',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/2334/007e/a7be0aa20d960b91168b052a706824d3?Expires=1700438400&Signature=fdn~1rCUbfCN4mCuE~I9zyQ-4SCrooszWHHaxeEWSs-Zp6xUsFTKyYAN16zMEfJhuApEBv~sYCoop9OzawQyZrKPIcsBXg5mrHlhWakLvZ31AUk3aRKbEKjCK85uFOluLKsGUMzHfMzqWo4TOST3rpUOUmWjLB2iszWjpcvPj7xFuETI~Af2KQRLm0HHukwopRZZTMF93Roj1ZM1k7BniX6CAoaZ29J7GtVxW5aQWyTvl2ISLKMDlFDaH6VsQedBQNzgJ0MXQ3EdE3iCwjX4Khadrp05FV8FBlMzs0kj1MKVFnbHwN9J1HkCy5rDE4fMHNNYR0xLtAXK1j524Vvw-A__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 50.w,
    imageHeight: 48.sp,
  ),
  ButtonSetupList(
    title: 'Lite Blue',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/5ed2/5e42/6bd50d55dabdbfecfc487c5932d7dda6?Expires=1700438400&Signature=Ei8pSSN2NxDhbUPXqTrsIMzk8sNeqSX7XbbQ-GyirjZEl9AeOzKWUi8sC9FeA8TvXy6wYT6DASbLHWp-bJ6lxGmNT0nsopNjC9KMrd0jgwTEBl6MAfmRBkW5j4bE5rx9ZdlTjBj99gLXn3mzKnmpir1ULVO7jCNWkodVfTn5aVWbowsYtJaszexEjGjHcbgAfcJUA79iYYinulyhpKYlvpqkJ-XEMjofQ1RRPlIUImWnpHvx5fW7GRGtGuFk-ORYNK~nqjfQIBqVzXJWDmXIgOSAZzg9aJO5EySi0wV7QickpH2wC6BczHtWya1f3bh81Y-2LwIDlX0tXb6zjOzm0w__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 50.w,
    imageHeight: 48.sp,
  ),
  ButtonSetupList(
    title: 'Purple',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/7e9e/7397/cbe8a0c00030e88de6d0704707f5fd69?Expires=1700438400&Signature=aSY9x~jFEUQWC3kNKklKa9i0kXKGALPNEFK1a-WJDKaYvAsaZxHd9oFhpI-C3MhZQWyFcJaXWIW8Lx44Hr55jv-nXHEQAnUjge4f-Y-8wsG2ZSJpOs19tKVwTUaAYzX6e8erWMZGjvJ9DA5atUrDB0WwnRnAqQcy-O1qPKqFNsOdxIbBSYLsLNjKvlvFqHULEC7QlcVa~R4bpF7mHvGysajoYdMRPJrKH11oecTX6LKuM0Qk5cfd68NBZuWoIAW9dsYS8-MwwwimmL~vjwy8M5Cn9J0RN9k0b9ILPQZT-HKqs0oHj-RfVrwTO3xurtwTId67dm0mA~94jC3nIq7iKg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 50.w,
    imageHeight: 48.sp,
  ),
  ButtonSetupList(
    title: 'Red',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/b929/f180/5191140d1006a0818018439de36be41b?Expires=1700438400&Signature=Bfi0sjXqOjjZQTZpfdSKIn8bHaqoBoc7lcm7cUvQc33v6me-MLgO7icgRVCFH-2dSElI07c83Jz8VhFT3w7fgzTfRVU0H1pR7fXuhKpIh4APrgqZ8ePQ0Oc2gSockQKuNvlNJ78wWA1F2d6nHn0SYOmFmkp36R48da5Uct3eUX13ViQZSmer7ns953g9-ePqToWnMVXTzMKFB-NoQRccxRGPqRchK-DC6wEKNIQCNZuLIE-8EdrFkoLpGRO6tAShel2oCLi0xIdtvm-KjUfm0EOCdjmtVj723E1F5kPnjWSrrlJrOTqXgl4f4iHCz8F15Re00or3yXOThMEt49ONAg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 50.w,
    imageHeight: 48.sp,
  ),
  ButtonSetupList(
    title: 'Yellow',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/c06c/bcde/5361f78a90a1d8225941581938784b8a?Expires=1700438400&Signature=BdpD2gLnA8Tz~z9DsZ6ZmwZxeJUDCINE4xy5oUUnm6~AZrXjx1yPuyqGUEOaD81p6XXqXr7zuO1MP6L4gsWpkRXCfqvQB3Z8-37q2XxfvnFKfW28VUAozfNDjsSrc~jltGl-Cl0zWU2RxwjM2zvn5rU3qa6Cy-4WtqbT6JP~pa8dQRHsc8qEXJ3K-CTAr8DTaHec-XMTju68d-Gs1r-uNDAQdTU3vEH97vkquVxmrVaxFbpGjj8WTiW9Q0OzLCo58vzflgp2YMV8agu-nZl9uRJIk1wmq3pGh9UwgLjAcG-u~j9fIOm~P6EtNJetaiy5QHsuu3UA5JB7hAiKgSzVZQ__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 50.w,
    imageHeight: 48.sp,
  ),
  ButtonSetupList(
    title: 'Dark Orange',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/e7c7/7793/42132eaa42fe378966257f5f388125d9?Expires=1700438400&Signature=SqQLha~Nzqmr~0UpO7L8OtcXmm4rmWGS1KSQeR0wdP0txdlcjoP4peD78QEbU1UtubVDCPPCYZAEYrIeanWScHqz0afkf~wW3EHmAsADZ-zAvZbf3s4YJnvJiDd-uU6OFzSI0LR5b1796gNYMy6-zKCLnuo-auu8fVpKQ3TP2KYdmAgksp-xiATVYzB8qTZW1Lj6YGccBquoq8jZt7pCW-1HOQmQvklZ1I84x4wvfllj~RcIT5gAyGzaRD21InIDswPY6uqmi5tFWcyedE~SrXJsnBT8vru8Mm3JWJsKC~qVQCNDfJ1dd0r6G8UyJoqbvuQg~GibzhcmgsxMo3duOw__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 50.w,
    imageHeight: 48.sp,
  ),
];

List<ButtonSetupList> buttonHoleSetupList = [
  ButtonSetupList(
    title: 'Green',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/1a06/67d8/952f3f1d496e52bff8484f81e752d739?Expires=1700438400&Signature=cvVW9B7AuWMmUVWudCxN2WGxIkOJ0vrWGEidkLSVhUzpfKUQEOwuPAApXIw3-N1v-JjwGItdlAVnxQSdTfjOKTJDM7rYUkEOjLVX4urVEFakrDdjmu1LWU0cjddD~2ihwYaqYINlAlzA6PC9xAoDEh1SHZs9Kw4qYjr~NNnraIgu5vf-Ws~p40GT1AnR9ryRkNMuxSFR14hKOvowjkR7mwkg6foqWQxMKY8HALA3w~nxJPtCrnz8-YVD2~HuX~8U8cz1R44nhRJlTUfntxJaQCMVZ0cojZH6fyhplfqMjVnEf-HyYasoXFHdEN7rN3cbAX58QZKFENYQ6O6Gcza~kg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 77.w,
    imageHeight: 42.sp,
  ),
  ButtonSetupList(
    title: 'Red',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/c43a/ccdd/4fddd156fdca6aad6d25823b74e7a9e2?Expires=1700438400&Signature=R2Syzdbl-a9Ek50ot1IKLpAmYynFszy~vYZ~DOh8xB0Nq8P1yKAUlI~nq4PvEa-S1HMaSPq~CosPsHApC5hyUQjYRqRRAWcrXwPm85aB9hU8pOyU79V38nxIAvx2vdVba-cN6prEXi8Qt2h1En-07081i4Gr~rbcf6egOqngqQy6zsYJ~aAVqp5Os41oKDME530oca6dc9kTCS1fkfWj~MkxkUqUf1t6sfar4n6D4TtBAteXprDRDI4IihlzOra1lXO375H14EFeNOl2TXNG8wMHvsfPJ5xaHPWodOkMUM9uKrWpXfonLVGTbA0fyyIeQXTvtor-ml0b4aUM2aJH3Q__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 77.w,
    imageHeight: 42.sp,
  ),
  ButtonSetupList(
    title: 'Yellow',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/a4b3/f723/0400faf95ae8dccd511c57174e2801e8?Expires=1700438400&Signature=EHDBMNKTMJPyH8ez1oQIoUu~Sw4sAnK6s1beVHqqHXF4GdIpd3sQIkGe0gpoy~mqT1qrwlIkSN7Kn~OuFvqdavp9PihMxQYGGOtrTy6353kGQreYWzLNufdxublzN8rstsqwb9SaDYXukodXGxi7e8muFTRf3tUh-RqFT7ofHEa8DEHXwkqZbF0grzVjcOYqTizH3EWDvz3OeKgQ-f099bh9qBNcRe-Y~ye64nCHuEwloO8suwS-~MwYwTtsEBZGXSlLYicxJ42qGHWlwUYEXXMP5vj5KsaJxQu~UKaE29iOtGb3NbalzrY7xklAfxTJjtmc~b0QrnuhadO3YxoRgg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 77.w,
    imageHeight: 42.sp,
  ),
  ButtonSetupList(
    title: 'Dark Blue',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/955b/39fc/b535a6dcd1a2916a9abb7d881067bf21?Expires=1700438400&Signature=BoSpssz3WhyFsF6Ro3fx~JFKhQ1HLlGUbytSAn51537g4AIUEXzRRbhpIfxDWgzNj-1GxfuxdcUOinQ4wXNNw5bvjKbe-XQMtt8oEczEgmpVcE3qGrJhBqMbMpZ3OJsn6XkuJsFs-4GfdYBrCUEphzSDL3GkOmkVUudWH9QK2uAlsLNTV84inFOpHZocHGh7Y8GjlCT-hbfUnMApvqtrk4pXz0oY14pPcGL3-Q7yIan1ijTMDH4Iyds4BNYWKO34tTUkgvH8H7omAEAvBsspDatiFy-KbSg-vvV0jjKmoEGQD9O1p-npUleR4l~N7i0Tecog5MFnGDFDGY4I~E51jA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 77.w,
    imageHeight: 42.sp,
  ),
  ButtonSetupList(
    title: 'Purple',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/f7b7/ef93/6aa4da52324a27db385c500a2b5cbeb8?Expires=1700438400&Signature=n5TZDPvBzYEzrqqLCidgDa3RvHmDr-fsdpikN1iKPmA~~8faPxCvVsAWEuU3WdW4YK1YOD1S8Gok-0Pngy8XFB4Ime8bEnVV8O5tFvpsmJncubKYgiDF0MD3VB5dy2JokTTwD7gqdqZ6yinJNImwLg~iRizgjUEAcXMRgxvKliENwsaAuPjHPzJuTLQaLxiHwhm-MbAo9nuA4lYWHV4KIarTXLCfGJ3JpmTiuPoU0defFJBsEwEg1Dke~ecR2KTH1j0pK5V3Q6ITu2VmEaiYZNnBFZbzJ6WbvodfBVXuPGh7Yuy~uzv9j0mpCHpjNhoPkhwKbMmpmZ40LFWsw749ag__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 77.w,
    imageHeight: 42.sp,
  ),
  ButtonSetupList(
    title: 'Mantis',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/932d/b196/06be1a027f529fbbb40b9539ba705545?Expires=1700438400&Signature=kNrVUza7QfAWtKEn84tvXif92XaWD9liw4TU2esUKi-jGfwTzEdLID-fZ2iAi96-QGIBO0cWufXf10pDkkMbLJbkE0ecer~bba0LHBCeVt72muvaJqauOg32UaTDT6UTD0vM5u1eCPN3o-pxegpKb31J5B1oX0foVJmJQCxRkv4kLpHPFk792vLRACPrXrBLZSoJRc954XHucM-JnEqlJ1J~aHB-Ac0IW08iS3g39B42sEcJKPyx6BHiXuubSwhrRKKy9aPrLyQibCHV4KXEjJwN6QwMEoqbel9sMhqGAOB-e~NViEf1Bknt3IqdUY18C2Bli6GxQ7GVvPopUdQSLg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 77.w,
    imageHeight: 42.sp,
  ),
  ButtonSetupList(
    title: 'LiteBlue',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/36c8/7930/5a581d0ae0d39fb61a5a81c61e078de7?Expires=1700438400&Signature=oNsALSd~W7kOZ3JIXXhgcNCUszv7GSwYFQFIFdGncH7y8NpGmVnzPuHWTWq6qPQ6iCeDDmp980~38~iPMpEQiXIgz9abxUVMr6IO0Ushg6a8RtXcTEDFLWSRS1CmRmTq22TGb5Jg-VtPBzBj1Bk5i21ckX1luZJDpl49F7XQC6eTQyhAMkWOoETyV~2vXcVIwwa76pQmieNByKchEJYtvmwp~hMlZBijNYRO30hDashGpRojiQJtlxU1wi~ru2YqHCpQ5u9txBtb6qLudJCqLErqkvWC1abl0pj28uE~uB4B5v1ETj95J1W-Nv77Qd9eQbODpXRWi3z8ow50oizzUA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 77.w,
    imageHeight: 42.sp,
  ),
];

// Font SetUp List

class EmbroideryButtonHolesColorList {
  final String title;
  final String imageUrl;
  final double imageWidth;
  final double imageHeight;

  EmbroideryButtonHolesColorList(
      {required this.title, required this.imageUrl, this.imageWidth = 50, this.imageHeight = 48});
}

List<EmbroideryButtonHolesColorList> embroideryButtonHolesColorList = [
  EmbroideryButtonHolesColorList(
    title: 'Green',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/a8a8/6290/5a18a03e02dff84c660708b9097f418b?Expires=1700438400&Signature=DsjVtxpCD37LKvGms8sGtJnyegqoSKW6WydmRshr0SgvRof2ak4OjcrHkqfmMmLvM~MzpTgujbj4aXjjBaT68ZlTpmNEsWMb~TAeV2BLqU2CItOn16qKyzmcPQcmdnbxaoOuTrLaV8T7EocQaW49bprlq1ZGi1j9Vncr3OMCNxGY2Q7gszQ5gOrPeIe6Cf~jDcI6D0HsHk4tIlvcX8LVg8hUYWCRMzNM4G05Hv-PZiKevFVrT0z3lVZbQZ5FbszncCHW6p~jmP7uRrn-M-p72zMCgwdjg99IAAeSkruOmSnNmyNym6mGYgb4h1KYRrH2YbqmqKXkhadLhrqHtUJNNA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 50.w,
    imageHeight: 50.sp,
  ),
  EmbroideryButtonHolesColorList(
    title: 'Orange',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/a25e/5204/c1c13826ff1d358b3719c37aacea9ea0?Expires=1700438400&Signature=EVVJmIJv4jIsYUlH14ypRVIC75-s16o8o-yRggs9Jl6kzijGdr4BYeQqIh9Z3ut83C2A8VgzhIUbzVWMNh6nAzWth~i6pHONK9TDYI4D53firH3ESrpY2kplvnoyhICJwE8k65QGkjckFoQvH3xH2Txn63yEUnRT0b2~Edv6ITyFtSK63EeUJnN-GaWaoV9LxS4uwDIg~lrz3eFE5K1gTAyaFDSp1Gu9gK8M3CEQcPJs1vcni2J-JDgt04L5H2bXq~5TPmtB8PQLVq1TMSMp7sdFZWKfMk2eCFgeFhqSLkhNs3NLwo0zIfB6P-vppsM45FcXiWaaOzvCneZ25yjSsg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 50.w,
    imageHeight: 50.sp,
  ),
  EmbroideryButtonHolesColorList(
    title: 'Dark Green',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/5075/5cc2/d22f71382f6302d204c7d5e8c54eb6ec?Expires=1700438400&Signature=C2reaqmujsoFR47UjcA9zR4Ibqzh4kuh8hYs3Niz-87YrJ1RyvmKv4C67xzbtkxVJaiGinqiS6HCGZqOh61t5NzDoOgEq4pxt51xKRY7TsAHfSWwpL~zo0~wN2PQNqivlvU1YxAkcTh8EEaHH~9gnPlAcxgWROjZOJWfkix1xZhWOBE44kSzsOPFoa47Wb2cbLzIcanKs3Kaa1txU7hpj1QJbVD98xEEeIMB0AtJJIOlPkwcm4zzzzsD9ggEPgIoSQnPnQT3qPN1-Cryl7VeTJRuCXiVOH0UR8o8nnQgHQxWEiMqlq2EyG~OhFbCL7P9CS0EqMoCj25pkH8yuS8yVQ__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 50.w,
    imageHeight: 50.sp,
  ),
  EmbroideryButtonHolesColorList(
    title: 'Falu Red',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/cd09/2fcf/72f44520e9acec6d2a54c87e32a2fd73?Expires=1700438400&Signature=bPtRpJS6sP6wfYgopDBjXhSBB~ud9h~Vn5Yig5Rk0YjxeAduvr1WRDlr6dST8A-5-MBGgCuoVHaNgkiMr~5r4NovMkykY8lvGSdllus-mrn8TdohXVJtUEzRUMqO5N-WaCs~nWWcLdeGhps~FhbHvAjZgWfz9cxcMRAQKY0JnJiaokaUAIs5ELdk-NKoLvTEfhokqQFdBwPykpV3gBypqeC~JJKgLn27GIdmLWzmyDfjD01cpvkd~DzZ8PWb8qgZQ-txz~hVf33WxvZue8rJaFg~do1RJbxQ~UYekww5iLo1v-4sHW~x4v5v-OeLUnXuSHiBXqsjdHMoTUZ5de3qKg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 50.w,
    imageHeight: 50.sp,
  ),
  EmbroideryButtonHolesColorList(
    title: 'Orange',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/a25e/5204/c1c13826ff1d358b3719c37aacea9ea0?Expires=1700438400&Signature=EVVJmIJv4jIsYUlH14ypRVIC75-s16o8o-yRggs9Jl6kzijGdr4BYeQqIh9Z3ut83C2A8VgzhIUbzVWMNh6nAzWth~i6pHONK9TDYI4D53firH3ESrpY2kplvnoyhICJwE8k65QGkjckFoQvH3xH2Txn63yEUnRT0b2~Edv6ITyFtSK63EeUJnN-GaWaoV9LxS4uwDIg~lrz3eFE5K1gTAyaFDSp1Gu9gK8M3CEQcPJs1vcni2J-JDgt04L5H2bXq~5TPmtB8PQLVq1TMSMp7sdFZWKfMk2eCFgeFhqSLkhNs3NLwo0zIfB6P-vppsM45FcXiWaaOzvCneZ25yjSsg__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 50.w,
    imageHeight: 50.sp,
  ),
  EmbroideryButtonHolesColorList(
    title: 'Light Green',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/a8a8/6290/5a18a03e02dff84c660708b9097f418b?Expires=1700438400&Signature=DsjVtxpCD37LKvGms8sGtJnyegqoSKW6WydmRshr0SgvRof2ak4OjcrHkqfmMmLvM~MzpTgujbj4aXjjBaT68ZlTpmNEsWMb~TAeV2BLqU2CItOn16qKyzmcPQcmdnbxaoOuTrLaV8T7EocQaW49bprlq1ZGi1j9Vncr3OMCNxGY2Q7gszQ5gOrPeIe6Cf~jDcI6D0HsHk4tIlvcX8LVg8hUYWCRMzNM4G05Hv-PZiKevFVrT0z3lVZbQZ5FbszncCHW6p~jmP7uRrn-M-p72zMCgwdjg99IAAeSkruOmSnNmyNym6mGYgb4h1KYRrH2YbqmqKXkhadLhrqHtUJNNA__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 50.w,
    imageHeight: 50.sp,
  ),
  EmbroideryButtonHolesColorList(
    title: 'Dark Green',
    imageUrl:
        'https://s3-alpha-sig.figma.com/img/5075/5cc2/d22f71382f6302d204c7d5e8c54eb6ec?Expires=1700438400&Signature=C2reaqmujsoFR47UjcA9zR4Ibqzh4kuh8hYs3Niz-87YrJ1RyvmKv4C67xzbtkxVJaiGinqiS6HCGZqOh61t5NzDoOgEq4pxt51xKRY7TsAHfSWwpL~zo0~wN2PQNqivlvU1YxAkcTh8EEaHH~9gnPlAcxgWROjZOJWfkix1xZhWOBE44kSzsOPFoa47Wb2cbLzIcanKs3Kaa1txU7hpj1QJbVD98xEEeIMB0AtJJIOlPkwcm4zzzzsD9ggEPgIoSQnPnQT3qPN1-Cryl7VeTJRuCXiVOH0UR8o8nnQgHQxWEiMqlq2EyG~OhFbCL7P9CS0EqMoCj25pkH8yuS8yVQ__&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4',
    imageWidth: 50.w,
    imageHeight: 50.sp,
  ),
];

class ButtonHolesColor {
  Color? color;
  String name;

  ButtonHolesColor({
    required this.color,
    required this.name,
  });
}

List<ButtonHolesColor> buttonHolesColorList = [
  ButtonHolesColor(color: Colors.amber, name: 'Amber'),
  ButtonHolesColor(color: Colors.red, name: 'Red'),
  ButtonHolesColor(color: Colors.blue, name: 'Blue'),
  ButtonHolesColor(color: Colors.green, name: 'Green'),
  ButtonHolesColor(color: Colors.orange, name: 'Orange'),
  ButtonHolesColor(color: Colors.pink, name: 'Pink'),
  ButtonHolesColor(color: Colors.purple, name: 'Purple'),
  ButtonHolesColor(color: Colors.yellow, name: 'Yellow'),
  ButtonHolesColor(color: Colors.grey, name: 'Grey'),
  ButtonHolesColor(color: Colors.indigo, name: 'Indigo'),
  ButtonHolesColor(color: Colors.lime, name: 'Lime'),
];

class ThreadColor {
  Color? color;
  String name;

  ThreadColor({
    required this.color,
    required this.name,
  });
}

List<ThreadColor> threadColorList = [
  ThreadColor(color: Colors.amber, name: 'Amber'),
  ThreadColor(color: Colors.red, name: 'Red'),
  ThreadColor(color: Colors.blue, name: 'Blue'),
  ThreadColor(color: Colors.green, name: 'Green'),
  ThreadColor(color: Colors.orange, name: 'Orange'),
  ThreadColor(color: Colors.pink, name: 'Pink'),
  ThreadColor(color: Colors.purple, name: 'Purple'),
  ThreadColor(color: Colors.yellow, name: 'Yellow'),
  ThreadColor(color: Colors.grey, name: 'Grey'),
  ThreadColor(color: Colors.indigo, name: 'Indigo'),
  ThreadColor(color: Colors.lime, name: 'Lime'),
];
