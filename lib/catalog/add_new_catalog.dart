import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/catalog/widget/catalog_image_upload/catalog_image_upload.dart';

class AddNewCatalogPage extends HookWidget {
  const AddNewCatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    final catalogList = useState<List<String>>([]);

    void _addSpeciality(BuildContext context, ValueNotifier<List<String>> catalogList) {
      showDialog(
        barrierDismissible: true,
        context: context,
        builder: (_) {
          return HookBuilder(builder: (context) {
            final specialtyControllers = useState<List<TextEditingController>>([TextEditingController()]);

            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32.r),
              ),
              child: AnimatedContainer(
                duration: Duration.zero,
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 1),
                  borderRadius: BorderRadius.circular(32.r),
                ),
                width: 380.w,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ReusableText(
                            text: "Add Catalog",
                            fontFamily: AppFont.poppins,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                            color: Color(0xff242424),
                          ),
                          ReusableCloseIcon(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            iconColor: AppColor.pinkButton,
                            size: 24.sp,
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          for (int i = 0; i < specialtyControllers.value.length; i++)
                            ReusableTextField(
                              isLabelExcluded: true,
                              controller: specialtyControllers.value[i],
                              enableBorderColor: Colors.black.withAlpha(20),
                              disabledBorderColor: Colors.black.withAlpha(20),
                              focusedBorderColor: AppColor.pinkButton,
                              boderRadius: 8.w,
                              hintText: 'Enter Catalog Name',
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.w400,
                                color: Color(0xff8c8c8c),
                                fontFamily: AppFont.poppins,
                                fontSize: 14.sp,
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        children: [
                          Expanded(
                            child: ReusableButton(
                              onPressed: () {
                                specialtyControllers.value = [...specialtyControllers.value, TextEditingController()];
                              },
                              hight: 40.h,
                              text: 'Add',
                              prefixIcon: Icon(Icons.add, color: AppColor.white),
                            ),
                          ),
                          SizedBox(
                            width: 20.w,
                          ),
                          Expanded(
                            child: ReusableButton(
                              onPressed: () {
                                final newSpecialties = specialtyControllers.value.map((controller) => controller.text.trim()).where((text) => text.isNotEmpty).toList();

                                if (newSpecialties.isNotEmpty) {
                                  catalogList.value = [
                                    ...catalogList.value,
                                    ...newSpecialties,
                                  ];
                                }

                                Navigator.pop(context);
                              },
                              text: "Submit",
                              hight: 40.h,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          });
        },
      );
    }

    void _deleteCatalog(BuildContext context, ValueNotifier<List<String>> catalogList, ValueNotifier<List<CatalogItem>> catalogDetailsList, int index) {
      showDialog(
          barrierDismissible: true,
          context: context,
          builder: (_) {
            return HookBuilder(builder: (context) {
              return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(32.r),
                ),
                child: Container(
                  width: 380.w,
                  padding: EdgeInsets.all(24.h),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ReusableText(
                            text: "Delete Catalog",
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColor.black,
                          ),
                          InkWell(
                            child: Icon(
                              AntDesign.closecircle,
                              color: AppColor.pinkButton,
                              size: 24.sp,
                            ),
                            onTap: () {
                              Navigator.pop(context);
                            },
                          )
                        ],
                      ),
                      SizedBox(height: 20.h),
                      ReusableText(
                        text: "Are you sure you want to delete this catalog?",
                        fontFamily: AppFont.poppins,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff242424),
                        maxLines: 2,
                        textAlign: TextAlign.start,
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        children: [
                          Expanded(
                            child: ReusableButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              text: "No",
                              hight: 40.h,
                            ),
                          ),
                          SizedBox(width: 20.w),
                          Expanded(
                            child: ReusableButton(
                              onPressed: () {
                                catalogDetailsList.value.removeAt(index);
                                catalogDetailsList.value = [...catalogDetailsList.value];
                                Navigator.pop(context);
                              },
                              text: "Yes",
                              hight: 40.h,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            });
          });
    }

    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Add New Catalog",
          textStyle: TextStyle(
            fontSize: 18.sp,
            color: Colors.black,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w400,
          ),
        ),
        leading: ReusablebackButton(),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            ReusableButton(
              isBoxDecoration: true,
              spreadRadius: 0,
              blurRadius: 60,
              elevation: WidgetStatePropertyAll(0),
              boxShadowColor: Color.fromARGB(30, 246, 3, 208),
              onPressed: () => _addSpeciality(context, catalogList),
              text: "Add New Catalog",
            ),
            SizedBox(height: 20.h),
            Expanded(
              child: ListView.separated(
                physics: ScrollPhysics(),
                shrinkWrap: true,
                separatorBuilder: (context, index) => SizedBox(
                  height: 20.h,
                ),
                itemCount: catalogList.value.length,
                itemBuilder: (context, index) {
                  return HookBuilder(
                    builder: (context) {
                      final catalogDetailsList = useState<List<CatalogItem>>([]);
                      final _animationController = useAnimationController(duration: Duration(milliseconds: 300), initialValue: 0);
                      var catalogListDetails = useState<bool>(false);

                      return Theme(
                          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                            width: double.maxFinite,
                            decoration: BoxDecoration(border: Border.all(color: Color(0xffCBCBCB), width: 1.w), borderRadius: BorderRadius.circular(12.w)),
                            child: ExpansionTile(
                              initiallyExpanded: false,
                              onExpansionChanged: (value) {
                                catalogListDetails.value = !catalogListDetails.value;
                                if (catalogListDetails.value) {
                                  _animationController.forward();
                                } else {
                                  _animationController.reverse();
                                }
                              },
                              title: ReusableText(
                                text: catalogList.value[index],
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff0E0E0E),
                                fontFamily: AppFont.poppins,
                              ),
                              trailing: AnimatedBuilder(
                                animation: _animationController,
                                builder: (context, child) => Transform.rotate(
                                  angle: _animationController.value * 1.5,
                                  child: Icon(
                                    Icons.arrow_forward_ios,
                                    color: AppColor.pinkText,
                                    size: 22,
                                  ),
                                ),
                              ),
                              children: [
                                Container(
                                  width: double.maxFinite,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 10.h),
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12.w),
                                          border: catalogDetailsList.value.isNotEmpty
                                              ? Border.all(color: Color(0xffCBCBCB), width: 1.w)
                                              : Border.all(
                                                  color: Colors.transparent,
                                                ),
                                        ),
                                        child: ListView.separated(
                                          shrinkWrap: true,
                                          physics: NeverScrollableScrollPhysics(),
                                          separatorBuilder: (context, index) => SizedBox(height: 10.h),
                                          itemCount: catalogDetailsList.value.length,
                                          itemBuilder: (context, index) {
                                            final item = catalogDetailsList.value[index];
                                            return Row(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Expanded(
                                                    child: Row(
                                                  children: [
                                                    Container(
                                                      width: 110.w,
                                                      height: 110.h,
                                                      decoration: BoxDecoration(
                                                        image: DecorationImage(
                                                          fit: BoxFit.cover,
                                                          image: CachedNetworkImageProvider(item.imageUrl),
                                                        ),
                                                        borderRadius: BorderRadius.circular(12.w),
                                                      ),
                                                    ),
                                                    SizedBox(width: 20.w),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        ReusableText(
                                                          text: 'Price',
                                                          textStyle: TextStyle(
                                                            fontSize: 18.sp,
                                                            fontWeight: FontWeight.w600,
                                                            color: Colors.black,
                                                          ),
                                                        ),
                                                        SizedBox(height: 5.h),
                                                        ReusableText(
                                                          text: item.price,
                                                          textStyle: TextStyle(
                                                            fontSize: 16.sp,
                                                            fontWeight: FontWeight.w500,
                                                            color: Colors.black,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                )),
                                                GestureDetector(
                                                  onTap: () {
                                                    _deleteCatalog(context, catalogList, catalogDetailsList, index);
                                                  },
                                                  child: Icon(
                                                    Icons.delete,
                                                    color: AppColor.pinkText,
                                                  ),
                                                )
                                              ],
                                            );
                                          },
                                        ),
                                      ),
                                      SizedBox(height: 20.h),
                                      Center(
                                        child: ReusableButton(
                                          onPressed: () {
                                            catalogImageUpload(
                                              context: context,
                                              imageitle: 'Add New Catalog',
                                              hinttext1: 'Catalog Price',
                                              lable1: 'Catalog Price',
                                              onSave: (form) {
                                                final newItem = CatalogItem(
                                                  imageUrl: form.subCatImage.toString(),
                                                  price: form.subCatNumber.toString(),
                                                );

                                                catalogDetailsList.value = [...catalogDetailsList.value, newItem];
                                              },
                                            ).show();
                                          },
                                          hight: 40.h,
                                          width: 143.w,
                                          text: 'Add Item',
                                          prefixIcon: Icon(Icons.add, color: AppColor.white),
                                        ),
                                      ),
                                      SizedBox(height: 20.h),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ));
                    },
                  );
                },
              ),
            ),
         
          ],
        ),
      ),
    );
  }
}

class CatalogItem {
  final String imageUrl;
  final String price;

  CatalogItem({required this.imageUrl, required this.price});
}
