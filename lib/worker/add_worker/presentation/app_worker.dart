import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/custom_dropdown/reusable_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_function/debouncer/debouncer.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/data_constant/data_constant.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/worker/add_worker/model/woker_data_rstore.dart';
import 'package:lovoj/worker/add_worker/state_management/event/worker_signup_worker_event.dart';
import 'package:lovoj/worker/add_worker/state_management/state/worker_sign_up_worker_state.dart';
import 'package:lovoj/worker/bloc/worker_bloc.dart';
import 'package:lovoj/worker/listed_user/state_managemant/listed_worker_event.dart';
import 'package:lovoj/worker/state/worker_state.dart';

import '../../../app/aap_widgets/reusable_button/reusable_button.dart';
import '../../../app/aap_widgets/reusable_image/reusable_svg.dart';

class AddWorkerPage extends StatefulWidget with ValidationMixin {
  AddWorkerPage({super.key});

  @override
  State<AddWorkerPage> createState() => _AddWorkerPageState();
}

class _AddWorkerPageState extends State<AddWorkerPage> {
  final ValueNotifier<String> _role = ValueNotifier<String>('Manager');
  List<Map<String, dynamic>> workerData = [];
  final ValueNotifier<String> _imagePath = ValueNotifier<String>('NO');

  TextEditingController _email = TextEditingController();

  final TextEditingController _name = TextEditingController();
  Debounced _debounce = Debounced();
  final TextEditingController _password = TextEditingController();

  final _formkey = GlobalKey<FormState>();

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  WorkerDataRestoreModel data = WorkerDataRestoreModel();
  getData() async {}

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      key: _scaffoldKey,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: ReusableAppBar(
          title: ReusableText(
            text: getTranslated('storeidnumber', context),
            fontSize: 18.sp,
            fontFamily: AppFont.poppins,
            fontWeight: FontWeight.w500,
          ),
          leading: ReusablebackButton(
            onPress: () {
              BlocProvider.of<WorkerBloc>(context).add(ListedWorkerEvent());
              if (context.canPop()) {
                context.pop();
              } else {
                context.go(AppRouteName.defaultRoute);
              }
            },
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(5.h),
            child: Form(
              key: _formkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 10.h,
                  ),
                  ValueListenableBuilder(
                      valueListenable: _imagePath,
                      builder: (context, value, child) {
                        return Stack(
                          children: [
                            InkWell(
                              onTap: () {},
                              child: _imagePath.value == 'NO'
                                  ? ReusableImage(
                                      imageUrl: AppConstData.defaultImageUrl,
                                    )
                                  : ReusableImage(
                                      imagePath: _imagePath.value,
                                      reusableImageType: ReusableImageType.File,
                                      borderRadius: BorderRadius.circular(32),
                                      height: 100,
                                      width: 100,
                                    ),
                            ),
                            Positioned(
                                bottom: 10,
                                right: 5,
                                // left: 10,
                                child: ReusableSvg(
                                  onTap: () {
                                    ReusableImagePicker()
                                        .imagePicker(context: context)
                                      .then((fileImage) => _imagePath.value = fileImage!);
                                  },
                                  height: 35.h,
                                  width: 35.w,
                                  imageName: SvgImages.editUser,
                                  fit: BoxFit.fitHeight,
                                ))
                          ],
                        );
                      }),
                  Padding(
                    padding: EdgeInsets.only(right: 14.w),
                    child: Center(
                      child: Text(
                        getTranslated('enterdetailsnewuser', context),
                        style: TextStyle(
                            fontFamily: AppFont.poppins,
                            fontSize: 25.sp,
                            color: Color(0xff000000),
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 23.h,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 4.h),
                        child: ReusableText(
                            text: getTranslated('name', context),
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w500,
                            color: Color(0xffA4A4A4),
                            fontSize: 14.sp),
                      ),
                      SizedBox(height: 7.h),
                      SizedBox(
                        width: 342.w,
                        height: 58.h,
                        child: ReusableTextField(
                          boderRadius: 15,
                          color: AppColor.pinkButton,
                          controller: _name,

                          hintText: getTranslated('enter_your_name', context),
                          // validator: (p0) => isEmailValid(email: p0),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 4.h),
                        child: ReusableText(
                            text: getTranslated('email', context),
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w500,
                            color: Color(0xffA4A4A4),
                            fontSize: 14.sp),
                      ),
                      SizedBox(height: 7.h),
                      SizedBox(
                        width: 342.w,
                        height: 58.h,
                        child: ReusableTextField(
                          boderRadius: 15,
                          color: AppColor.pinkButton,
                          controller: _email,
                          onChanged: (p0) {
                            _debounce.run(() {
                              saveEmailCache(p0, 1);
                            });
                          },
                          hintText: getTranslated('enter_your_email', context),
                          validator: (p0) => widget.isEmailValid(email: p0),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 4.h),
                        child: ReusableText(
                            text: getTranslated('password', context),
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w500,
                            color: Color(0xffA4A4A4),
                            fontSize: 14.sp),
                      ),
                      SizedBox(height: 7.h),
                      SizedBox(
                        width: 342.w,
                        height: 50.h,
                        child: ReusableTextField(
                          validator: (p0) => widget.isEmptyText(text: p0),
                          controller: _password,
                          boderRadius: 15,
                          inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                          color: AppColor.pinkButton,
                          cursorColor: AppColor.pinkButton,
                          obscureText: false,
                          hintText: getTranslated('enter_your_password', context),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 30.h),
                        child: ReusableText(
                            text: getTranslated('role', context),
                            fontFamily: AppFont.poppins,
                            fontWeight: FontWeight.w500,
                            color: Color(0xffA4A4A4),
                            fontSize: 14.sp),
                      ),
                      SizedBox(height: 7.h),
                      Center(
                        child: SizedBox(
                          width: 342.w,
                          height: 47.h,
                          child: ReusableDropdown(
                            validator: (p0) => widget.isEmptyText(text: p0),
                            suffixIcon: const Icon(
                              Icons.arrow_drop_down,
                              size: 15,
                            ),
                            hintText: _role.value.toCapitalized(),
                            onChanged: (p0) {
                              _role.value = p0?.toLowerCase() ?? 'Manager';
                            },
                            boderRadius: 12.h,
                            hintColor: Color(0XFF4F4F4F),
                            color: AppColor.pinkButton,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.h),
                              borderSide: BorderSide(color: AppColor.pinkButton),
                            ),
                            items: <String>[
                              'Manager',
                              'Sales',
                              'Cutter',
                              'Trims',
                              'Accessories',
                              'Stitching',
                              'Quality Control',
                              'Delivery',
                            ]
                                .map((e) => DropdownMenuItem<String>(
                                      value: e,
                                      child: ReusableText(
                                        text: getTranslated(e.toLowerCase().trim(), context),
                                        color: AppColor.black,
                                      ),
                                    ))
                                .toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  BlocBuilder<WorkerBloc, WorkerState>(
                    builder: (context, state) {
                      if (state is WorkerSignUpWorkerState) {
                        return ReusableButton(
                          isBoxDecoration: true,
                          onPressed: () {
                            if (_formkey.currentState?.validate() ?? false) {
                              BlocProvider.of<WorkerBloc>(context).add(WorkerSignUpWorkerEvent().copyWith(
                                  context: context,
                                  email: _email.text,
                                  name: _name.text,
                                  password: _password.text,
                                  imagePath: _imagePath.value,
                                  role: _role.value.toString(),
                                  token: context.read<GlobalDataCubit>().token));
                            }
                          },
                          text: getTranslated('adduser', context),
                          style: TextStyle(fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w700),
                        );
                      }
                      if (state is WorkerSignUpLoadingState) {
                        return ReusableButton(
                          isLoading: true,
                          isBoxDecoration: true,
                          onPressed: null,
                          text: getTranslated('adduser', context),
                          style: TextStyle(fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w700),
                        );
                      }
                      return ReusableButton(
                        isBoxDecoration: true,
                        onPressed: () async {
                          if (_formkey.currentState?.validate() ?? false) {
                            BlocProvider.of<WorkerBloc>(context).add(WorkerSignUpWorkerEvent().copyWith(
                                context: context,
                                email: _email.text,
                                name: _name.text,
                                password: _password.text,
                                imagePath: _imagePath.value.toString(),
                                role: _role.value.toString(),
                                token: context.read<GlobalDataCubit>().token));
                          }
                        },
                        text: getTranslated('adduser', context),
                        style: TextStyle(fontFamily: AppFont.poppins, fontSize: 16.sp, fontWeight: FontWeight.w700),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  saveEmailCache(
    String email,
    int id,
  ) async {
    if (email.isNotEmpty) {}
  }
}
