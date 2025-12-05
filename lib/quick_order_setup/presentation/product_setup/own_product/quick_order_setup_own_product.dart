import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/resuable_Dailog/reusable_dailog.dart';
import 'package:lovoj/app/reusable_empty_product/reusable_empty_box.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/hidden_drawer/bloc/drawer_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_bloc.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_event.dart';
import 'package:lovoj/quick_order_setup/bloc/quick_order_setup_state.dart';
import 'package:lovoj/quick_order_setup/model/product/product_add_request.dart';
import 'package:lovoj/quick_order_setup/model/product/product_get_response.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class QuickOrderAddOwnProductPage extends HookWidget {
  QuickOrderAddOwnProductPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var _products = useState<QuickOrderSetupGetProductResponse>(QuickOrderSetupGetProductResponse());
    final tablet = useListenable(isTablet);
    useEffect(() {
      if (context.read<GlobalDataCubit>().loginModel != null &&
          context.read<GlobalDataCubit>().loginModel!.user != null) {
        BlocProvider.of<QuickOrderSetupBloc>(context).add(
          QuickOrderSetupGetProductEvent(
            storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId ?? '',
            own: true,
          ),
        );
      }

      return () {};
    }, []);

    return Scaffold(
      backgroundColor: Color(0xffFAFAFA),
      appBar: ReusableAppBar(
        title: ReusableText(
          text: "Add Your Own Product",
          textStyle: TextStyle(
            fontSize: tablet.value ? 20.sp : 16.sp,
            color: Colors.black,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: ReusablebackButton(),
        actions: [
          GestureDetector(
            onTap: () {
              context.pop();
              context.pop();
              context.pop();

              BlocProvider.of<DrawerCubit>(context).changepageCubit(0);
            },
            child: Container(
              width: 36.w,
              child: ReusableSvg(
                imageName: SvgImages.home_outlined,
                fit: BoxFit.none,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              // Back To Setting
              context.pop();
              context.pop();
              context.pop();
            },
            child: Container(
              width: 36.w,
              child: ReusableSvg(
                imageName: SvgImages.drawerSettings,
                fit: BoxFit.none,
              ),
            ),
          ),
          SizedBox(
            width: 20.w,
          ),
        ],
      ),
      body: SafeArea(
          child: BlocConsumer<QuickOrderSetupBloc, QuickOrderSetupState>(
        listener: (context, state) {
          if (state is QuickOrderSetupGetProductState && state.products.data != null) {
            _products.value = state.products;
            _products.notifyListeners();
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Container(
              width: double.maxFinite,
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ReusableButton(
                    onPressed: () {
                      GoRouter.of(context)
                          .push(AppRouteName.quickOrderSetupAdd)
                          .whenComplete(() => BlocProvider.of<QuickOrderSetupBloc>(context).add(
                                QuickOrderSetupGetProductEvent(
                                  storeId: context.read<GlobalDataCubit>().loginModel!.user!.storeId ?? '',
                                  own: true,
                                ),
                              ));
                    },
                    elevation: WidgetStatePropertyAll(0),
                    text: '+  Add Your Own Product',
                    textColor: Colors.white,
                    fontFamily: AppFont.poppins,
                    fontSize: tablet.value ? 18.sp : 16.sp,
                    fontWeight: FontWeight.w600,
                    boxShadowColor: Color(0xffF603D0).withAlpha(30),
                    isBoxDecoration: true,
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                  Container(
                    width: double.maxFinite,
                    alignment: Alignment.topLeft,
                    child: ReusableText(
                      text: "Your Product Collections",
                      fontSize: tablet.value ? 18.sp : 16.sp,
                      fontFamily: AppFont.poppins,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                  state is QuickOrderSetupProductLoadingState
                      ? Center(
                          child: CircularProgressIndicator(
                            color: AppColor.pinkButton,
                          ),
                        )
                      : _products.value.data != null && _products.value.data!.isNotEmpty
                          ? ListView.separated(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                var item = _products.value.data![index];
                                return Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(24.w),
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 20,
                                        offset: Offset(0, 4),
                                        color: AppColor.black.withValues(alpha: 0.2),
                                      ),
                                    ],
                                  ),
                                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                                  child: Column(
                                    children: [
                                      Container(
                                        width: double.maxFinite,
                                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            ReusableText(
                                              text: (item.gender!.categories![0].name).toString().toTitleCase(),
                                              color: Colors.black,
                                              fontFamily: AppFont.poppins,
                                              fontSize: tablet.value ? 20.sp : 18.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            SizedBox(
                                              height: tablet.value ? 26.h : 10.h,
                                            ),
                                            Center(
                                              child: Container(
                                                width: tablet.value ? 550.w : 340.w,
                                                child: ReusableImage(
                                                  reusableImageType: ReusableImageType.Network,
                                                  imageUrl: item.productImage,
                                                  boxFit: BoxFit.cover,
                                                  width: tablet.value ? 550.w : 420.w,
                                                  height: tablet.value ? 420.w : 310.w,
                                                ),
                                                height: tablet.value ? 420.w : 310.w,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: tablet.value ? 26.h : 10.h,
                                      ),
                                      Container(
                                        alignment: AlignmentDirectional.bottomCenter,
                                        width: double.maxFinite,
                                        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              flex: 5,
                                              child: ReusableButton(
                                                onPressed: () {
                                                  final data = QuickOrderSetupProductRequest(
                                                      isOwn: true,
                                                      name: item.name,
                                                      productImage: item.productImage,
                                                      gender: Gender(name: item.gender!.name, categories: [
                                                        Category(
                                                          name: item.gender!.categories![0].name,
                                                          subcategories: item.gender!.categories![0].subcategories!
                                                              .map((e) => Subcategory(
                                                                  name: e.name,
                                                                  subCatImage: e.subCatImage,
                                                                  subCatNumber: e.subCatNumber,
                                                                  styles: e.styles!
                                                                      .map((eS) => Style(
                                                                            catStyleName: eS.catStyleName,
                                                                            catStyleNumber: eS.catStyleNumber,
                                                                            flag: eS.flag ?? false,
                                                                            styleImage: eS.styleImage,
                                                                          ))
                                                                      .toList()))
                                                              .toList(),
                                                        )
                                                      ]));

                                                  GoRouter.of(context)
                                                      .push("${AppRouteName.quickOrderSetupAdd}?isEdit=true",
                                                          extra: data)
                                                      .whenComplete(
                                                          () => BlocProvider.of<QuickOrderSetupBloc>(context).add(
                                                                QuickOrderSetupGetProductEvent(
                                                                  storeId: context
                                                                          .read<GlobalDataCubit>()
                                                                          .loginModel!
                                                                          .user!
                                                                          .storeId ??
                                                                      '',
                                                                  own: true,
                                                                ),
                                                              ));
                                                },
                                                isBoxDecoration: false,
                                                elevation: WidgetStatePropertyAll(0),
                                                borderSideColor: Colors.black.withValues(alpha: 0.4),
                                                buttonBackgroundColor: Colors.white,
                                                text: 'Edit',
                                                textColor: Colors.black.withValues(alpha: 0.4),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 15.w,
                                            ),
                                            Expanded(
                                              flex: 5,
                                              child: ReusableButton(
                                                isBoxDecoration: true,
                                                isLoading: state is QuickOrderSetupLoadingState,
                                                elevation: WidgetStatePropertyAll(0),
                                                onPressed: () {
                                                  ReusableDailog(
                                                      context: context,
                                                      alertActions: [
                                                        ReusableButton(
                                                          onPressed: () {
                                                            Navigator.pop(context);
                                                          },
                                                          width: 80.w,
                                                          hight: 36.h,
                                                          buttonBackgroundColor: Colors.white,
                                                          borderSideColor: AppColor.pinkButton,
                                                          fontSize: 14.sp,
                                                          textColor: AppColor.black,
                                                          text: "No",
                                                        ),
                                                        HookBuilder(builder: (context) {
                                                          var _isDeleting = useState<bool>(false);
                                                          return ReusableButton(
                                                            onPressed: () {
                                                              _isDeleting.value = true;
                                                              _isDeleting.notifyListeners();
                                                              BlocProvider.of<QuickOrderSetupBloc>(context).add(
                                                                QuickOrderSetupDeleteProductEvent(
                                                                  productId: item.id!,
                                                                ),
                                                              );
                                                              _isDeleting.value = false;
                                                              _isDeleting.notifyListeners();
                                                              _products.value.data!.removeAt(index);
                                                              _products.notifyListeners();
                                                              GoRouter.of(context).pop();
                                                            },
                                                            isLoading: _isDeleting.value,
                                                            width: 80.w,
                                                            hight: 36.h,
                                                            fontSize: 14.sp,
                                                            text: "Yes",
                                                          );
                                                        }),
                                                      ],
                                                      titlePadding: EdgeInsets.all(15),
                                                      alertTitle: Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          ReusableText(
                                                            text: "Delete Product",
                                                            fontSize: 16.sp,
                                                            fontWeight: FontWeight.w500,
                                                            color: AppColor.black,
                                                          ),
                                                          InkWell(
                                                            child: Icon(
                                                              AntDesign.closecircle,
                                                              color: AppColor.pinkButton,
                                                            ),
                                                            onTap: () {
                                                              Navigator.pop(context);
                                                            },
                                                          )
                                                        ],
                                                      ),
                                                      borderRadius: 12.r,
                                                      barrierDismiss: true,
                                                      alertContent: ReusableText(
                                                        text:
                                                            "Are you sure you want to delete this product?\nBy Deleting you will loose this product forever",
                                                        fontSize: 14.sp,
                                                        maxLines: 6,
                                                        fontWeight: FontWeight.w400,
                                                        color: Color.fromARGB(255, 143, 143, 143),
                                                      )).alert();
                                                },
                                                text: 'Delete',
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                );
                              },
                              separatorBuilder: (context, index) => SizedBox(
                                height: 20.h,
                              ),
                              itemCount: _products.value.data?.length ?? 0,
                            )
                          : Center(
                              child: ReusableEmptyBox(
                                productTitle: 'To add new Product click on Add Button Above.',
                                productname: "You haven't added any products to your collection yet!",
                              ),
                            ),
                ],
              ),
            ),
          );
        },
      )),
    );
  }
}
