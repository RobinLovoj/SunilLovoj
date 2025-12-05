import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:lovoj/app/custom_hook/form_key_hook.dart';
import 'package:lovoj/app/aap_validations/validation_mixin.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/item_menu.dart';
import 'package:lovoj/app/aap_widgets/popover_dropdown/popover_dropdown.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_date_picker/reusable_date_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_design.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_svg_images/svg_images.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/use_geolocation/use_geo_location.dart';
import 'package:lovoj/fabric/presentation/add_fabric/steps/add_fabric_roll_step.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/localization/app_localization.dart';
import 'package:lovoj/root/api_status_enum/api_status_enum.dart';
import 'package:lovoj/worker/add_worker/state_management/event/worker_edit_event.dart';
import 'package:lovoj/worker/add_worker/state_management/state/worker_edit.state.dart';
import 'package:lovoj/worker/bloc/worker_bloc.dart';
import 'package:lovoj/worker/listed_user/model/worker.dart';
import 'package:lovoj/worker/state/worker_state.dart';

class EditUserPage extends HookWidget with ValidationMixin {
  final Workers? worker;

  EditUserPage({
    super.key,
    this.worker,
  });

  @override
  Widget build(BuildContext context) {
    final formKey = useFormKey();
    final nameController = useTextEditingController();
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final addressController = useTextEditingController();
    final joiningDateController = useTextEditingController();
    final salaryController = useTextEditingController();
    var storeType = useState<String>('designer');

    var _form = useState<Workers>(Workers());
    Future<void> _getCurrentLocation() async {
      late Position _currentPosition;
      try {
        LocationPermission permission = await Geolocator.requestPermission();

        if (permission == LocationPermission.denied) {
          return;
        }
        Position? position = await GeoLocationInstance().getCurrentPosition(context);
        if (position == null) return;
        _currentPosition = position;

        List<Placemark> placemarks = await placemarkFromCoordinates(
          _currentPosition.latitude,
          _currentPosition.longitude,
        );

        Placemark placemark = placemarks.first;
        String completeAddress = "${placemark.name ?? ''}, "
            "${placemark.subLocality ?? ''}, "
            "${placemark.locality ?? ''}, "
            "${placemark.subAdministrativeArea ?? ''}, "
            "${placemark.administrativeArea ?? ''}, "
            "${placemark.country ?? ''}, "
            "${placemark.postalCode ?? ''}";
        addressController.text = completeAddress;
      } catch (e) {
        print(e);
      }
    }

    useEffect(() {
      storeType.value = context.read<GlobalDataCubit>().loginModel!.user != null
          ? context.read<GlobalDataCubit>().loginModel!.user?.storeType?.trim().toLowerCase() ?? 'designer'
          : context.read<GlobalDataCubit>().loginModel!.worker?.storeType?.trim().toLowerCase() ?? 'designer';
      _form.value = Workers.fromJson((worker ?? Workers()).toJson());
      nameController.text = worker?.name ?? '';
      emailController.text = worker?.email ?? '';
      addressController.text = worker?.address ?? '';
      joiningDateController.text = worker?.joiningDate != 'null'
          ? DateFormat("yyyy-MM-dd").format(DateTime.parse(worker!.joiningDate.toString()))
          : 'Enter Join Date';
      salaryController.text = worker?.salary != 'null' ? worker!.salary.toString() : 'Enter Salary';

      return () {};
    }, []);

    var role = useCallback(() {
      switch (_form.value.role) {
        case 'manager':
          return 'Manager';
        case 'mastertailor':
          return 'Master Tailor';
        case 'helper':
          return 'Helper';
        case 'embroidery':
          return 'Embroidery';
        case 'QC':
          return storeType.value == "fabric" ? "QC/Packaging" : 'Quality Control';
        case 'stitching':
          return 'Stitching';
        case 'cutter':
          return 'Cutter';
        case 'sales':
          return 'Sales';
        case 'delivered':
          return 'Delivered';
        default:
          return _form.value.role;
      }
    }, [_form.value.role]);
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: ReusableAppBar(
        leading: ReusablebackButton(),
        title: ReusableText(
          text: 'Edit Users',
          fontFamily: AppFont.poppins,
          fontSize: 18.sp,
          fontWeight: FontWeight.w400,
          color: Color(0xFF000000),
        ),
      ),
      body: SafeArea(
          child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 30.h,
                ),
                Container(
                  width: double.maxFinite,
                  height: 150.h,
                  child: Stack(
                    children: [
                      // Background container
                      Positioned.fill(
                        bottom: 40,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color(0xffE6E6E6),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(15),
                              topRight: Radius.circular(15),
                            ),
                          ),
                        ),
                      ),
                      // Profile image and camera icon
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 100.h,
                          alignment: Alignment.bottomCenter,
                          child: Stack(
                            children: [
                              // Profile image
                              ClipRRect(
                                borderRadius: BorderRadius.circular(83.r),
                                child: ReusableImage(
                                  imagePath: _form.value.workerProfileImage,
                                  height: 100.h,
                                  imageUrl: _form.value.workerProfileImage ?? '',
                                  assetsImageName: PngImages.avatar,
                                  width: 100.w,
                                  boxFit: BoxFit.cover,
                                  gaplessPlayback: true,
                                  reusableImageType: _form.value.workerProfileImage != null &&
                                          (_form.value.workerProfileImage!.startsWith('http') ||
                                              _form.value.workerProfileImage!.startsWith("'https"))
                                      ? ReusableImageType.Network
                                      : _form.value.workerProfileImage == null
                                          ? ReusableImageType.Assets
                                          : ReusableImageType.File,
                                ),
                              ),
                              // Camera icon
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: InkWell(
                                  onTap: () {
                                    ReusableImagePicker().imagePicker(context: context, isPDF: false).then((file) {
                                      _form.value.workerProfileImage = file;
                                      _form.notifyListeners();
                                    }).catchError((e) {
                                      print("Error capturing image $e");
                                    });
                                  },
                                  child: Container(
                                    width: 35,
                                    height: 35,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(100),
                                      color: Colors.white,
                                    ),
                                    child: ReusableSvg(imageName: SvgImages.camera),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
                ReusableTextField(
                  controller: nameController,
                  hintText: "Enter Name",
                  hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                  validator: (p0) => isEmptyText(text: p0),
                  inputType: TextInputType.name,
                  maxLine: 1,
                  isLabelExcluded: true,
                  color: AppColor.pinkButton,
                  hintStyle: TextStyle(
                    fontSize: 14.sp,
                    color: Color(0xff2c3a4b).withValues(alpha: 0.5),
                    fontWeight: FontWeight.w400,
                    fontFamily: AppFont.poppins,
                  ),
                  boderRadius: 12.w,
                  border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.w,
                        color: Color(0xffE7E7F6),
                      ),
                      borderRadius: BorderRadius.circular(12.w)),
                  excludedLabelText: "Name",
                  excludedLabelStyle: TextStyle(
                    color: Color(0xff000000),
                    fontSize: 14.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w500,
                  ),
                  onChanged: (value) {
                    _form.value.name = value;
                    _form.notifyListeners();
                  },
                ),
                SizedBox(
                  height: 23.h,
                ),
                ReusableTextField(
                  controller: emailController,
                  onChanged: (value) {
                    _form.value.email = value;
                    _form.notifyListeners();
                  },
                  prefixIcon: Icon(
                    Icons.email,
                    color: Color(0xffA4A4A4),
                    size: 24.sp,
                  ),
                  hintText: "Enter Email Address",
                  hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                  validationType: TextFormFieldInputValidationType.Email,
                  validator: (p0) => isEmailValid(email: p0),
                  keyboard: TextInputType.emailAddress,
                  maxLine: 1,
                  isLabelExcluded: true,
                  color: AppColor.pinkButton,
                  hintStyle: TextStyle(
                    fontSize: 14.sp,
                    color: Color(0xff2c3a4b).withValues(alpha: 0.5),
                    fontWeight: FontWeight.w400,
                    fontFamily: AppFont.poppins,
                  ),
                  boderRadius: 12.w,
                  border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.w,
                        color: Color(0xffE7E7F6),
                      ),
                      borderRadius: BorderRadius.circular(12.w)),
                  excludedLabelText: "Email",
                  excludedLabelStyle: TextStyle(
                    color: Color(0xff000000),
                    fontSize: 14.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(
                  height: 23.h,
                ),
                ReusableTextField(
                  controller: passwordController,
                  onChanged: (value) {
                    _form.value.password = value;
                    _form.notifyListeners();
                  },
                  keyboard: TextInputType.visiblePassword,
                  prefixIcon: Icon(
                    Icons.lock,
                    color: Color(0xffA4A4A4),
                    size: 24.sp,
                  ),
                  validationType: TextFormFieldInputValidationType.Email,
                  hintText: "Enter New Password",
                  hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                  maxLine: 1,
                  isLabelExcluded: true,
                  color: AppColor.pinkButton,
                  hintStyle: TextStyle(
                    fontSize: 14.sp,
                    color: Color(0xff2c3a4b).withValues(alpha: 0.5),
                    fontWeight: FontWeight.w400,
                    fontFamily: AppFont.poppins,
                  ),
                  boderRadius: 12.w,
                  border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.w,
                        color: Color(0xffE7E7F6),
                      ),
                      borderRadius: BorderRadius.circular(12.w)),
                  excludedLabelText: "Password",
                  excludedLabelStyle: TextStyle(
                    color: Color(0xff000000),
                    fontSize: 14.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                ReusableText(
                  text: 'Joining Date',
                  fontFamily: AppFont.poppins,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF000000),
                ),
                SizedBox(
                  height: 8.h,
                ),
                ReusableDatePicker(
                  borderStyle: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                      borderSide: BorderSide(
                        color: Colors.black.withAlpha(70),
                      )),
                  height: 47.h,
                  dateFormat: 'dd-MM-yyyy',
                  borderColor: Colors.black.withAlpha(70),
                  controller: joiningDateController,
                  onDateChange: (date) {
                    joiningDateController.text = date;
                    _form.value.joiningDate = date;
                    _form.notifyListeners();
                  },
                  onDateChangeComplete: () {},
                ),
                SizedBox(
                  height: 15.h,
                ),
                ReusableText(
                  text: 'Role',
                  fontFamily: AppFont.poppins,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF000000),
                ),
                SizedBox(
                  height: 8.h,
                ),
                PopOverDropDown(
                  itemHeight: 45.h,
                  itemMenuWidth: 340.w,
                  height: 47.h,
                  itemMenuHeight: storeType.value == 'fabric' ? 45.h * 5 : 45.h * 6,
                  borderDecoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      10.r,
                    ),
                    border: Border.all(
                      width: 1.w,
                      color: Colors.black.withAlpha(70),
                    ),
                  ),
                  horizontalMargin: 0,
                  items: (storeType.value == 'fabric'
                          ? <String>['Manager', 'PO', 'Cutter', 'QC/Packaging', 'Delivery']
                          : <String>[
                              'Cutter',
                              'Master Tailor',
                              'Helper',
                              'Embroidery',
                              'Quality Control',
                              'Stitching',
                            ])
                      .map(
                        (e) => PopOverMenuItem(
                          value: e,
                          subTitle: '',
                          title: getTranslated(e.toLowerCase().replaceAll(" ", ""), context),
                        ),
                      )
                      .toList(),
                  selectedColor: AppColor.pinkButton,
                  selectedTextColor: Colors.white,
                  value: role()?.toTitleCase(),
                  onChange: (_role) {
                    _form.value.role = _role.toLowerCase().replaceAll(" ", "") != "qualitycontrol" &&
                            _role.toLowerCase().replaceAll(" ", "") != "qc/packaging"
                        ? _role.toLowerCase().replaceAll(" ", "")
                        : "QC";
                    _form.notifyListeners();
                  },
                ),
                SizedBox(
                  height: 15.h,
                ),
                ReusableText(
                  text: 'Location',
                  fontFamily: AppFont.poppins,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF000000),
                ),
                SizedBox(
                  height: 8.h,
                ),
                PopOverDropDown(
                  itemHeight: 45.h,
                  itemMenuWidth: 340.w,
                  height: 47.h,
                  borderDecoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      10.r,
                    ),
                    border: Border.all(
                      width: 1.w,
                      color: Colors.black.withAlpha(70),
                    ),
                  ),
                  horizontalMargin: 0,
                  items: wareHouseLocations
                      .map(
                        (e) => PopOverMenuItem(
                          value: e,
                          subTitle: '',
                          title: e,
                        ),
                      )
                      .toList(),
                  selectedColor: AppColor.pinkButton,
                  selectedTextColor: Colors.white,
                  value: _form.value.location ?? '',
                  onChange: (value) {
                    _form.value.location = value;
                    _form.notifyListeners();
                  },
                ),
                SizedBox(
                  height: 15.h,
                ),
                ReusableTextField(
                  controller: salaryController,
                  onChanged: (value) {
                    _form.value.salary = value;
                    _form.notifyListeners();
                  },
                  hintText: "Enter Salary",
                  hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                  maxLine: 1,
                  isLabelExcluded: true,
                  validationType: TextFormFieldInputValidationType.Email,
                  keyboard: TextInputType.number,
                  color: AppColor.pinkButton,
                  hintStyle: TextStyle(
                    fontSize: 14.sp,
                    color: Color(0xff2c3a4b).withValues(alpha: 0.5),
                    fontWeight: FontWeight.w400,
                    fontFamily: AppFont.poppins,
                  ),
                  boderRadius: 12.w,
                  border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.w,
                        color: Color(0xffE7E7F6),
                      ),
                      borderRadius: BorderRadius.circular(12.w)),
                  excludedLabelText: "Salary",
                  excludedLabelStyle: TextStyle(
                    color: Color(0xff000000),
                    fontSize: 14.sp,
                    fontFamily: AppFont.poppins,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ReusableText(
                      text: 'Address',
                      textStyle: TextStyle(
                        color: Color(0xff000000),
                        fontSize: 14.sp,
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    IconButton(
                        onPressed: () {
                          _getCurrentLocation();
                        },
                        icon: Icon(Icons.location_on))
                  ],
                ),
                ReusableTextField(
                  controller: addressController,
                  onChanged: (value) {
                    _form.value.address = value;
                    _form.notifyListeners();
                  },
                  hintText: "Address",
                  hintColor: Color(0xff2C3A4B).withValues(alpha: 0.5),
                  maxLine: 5,
                  color: AppColor.pinkButton,
                  hintStyle: TextStyle(
                    fontSize: 14.sp,
                    color: Color(0xff2c3a4b).withValues(alpha: 0.5),
                    fontWeight: FontWeight.w400,
                    fontFamily: AppFont.poppins,
                  ),
                  boderRadius: 12.w,
                  border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.w,
                        color: Color(0xffE7E7F6),
                      ),
                      borderRadius: BorderRadius.circular(12.w)),
                ),
                SizedBox(
                  height: 30.h,
                ),
                ReusableText(
                  text: 'ID Proof',
                  fontFamily: AppFont.poppins,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF000000),
                ),
                SizedBox(
                  height: 10.h,
                ),
                ReusableText(
                  text: 'Adhar Card',
                  fontFamily: AppFont.poppins,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF000000),
                ),
                SizedBox(
                  height: 8.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 1,
                      child: ReusableImageDesign(
                        height: 98.h,
                        text: 'Front',
                        image: _form.value.aadharCardFront,
                        isNetwork: _form.value.aadharCardFront != null &&
                            (_form.value.aadharCardFront!.startsWith('http') ||
                                _form.value.aadharCardFront!.startsWith('https')),
                        onChanged: (file) {
                          _form.value.aadharCardFront = file;
                          _form.notifyListeners();
                        },
                        closeOnTap: () {
                          _form.value.aadharCardFront = null;
                          _form.notifyListeners();
                        },
                      ),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Expanded(
                      flex: 1,
                      child: ReusableImageDesign(
                        height: 98.h,
                        text: 'Back',
                        image: _form.value.aadharCardBack,
                        isNetwork: _form.value.aadharCardBack != null &&
                            (_form.value.aadharCardBack!.startsWith('http') ||
                                _form.value.aadharCardBack!.startsWith('https')),
                        onChanged: (file) {
                          _form.value.aadharCardBack = file;
                          _form.notifyListeners();
                        },
                        closeOnTap: () {
                          _form.value.aadharCardBack = null;
                          _form.notifyListeners();
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 20.h,
                ),
                ReusableText(
                  text: 'Pan Card',
                  fontFamily: AppFont.poppins,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF000000),
                ),
                SizedBox(
                  height: 8.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 1,
                      child: ReusableImageDesign(
                        height: 150.h,
                        text: 'Pan Card',
                        image: _form.value.panCardFront,
                        isNetwork: _form.value.panCardFront != null &&
                            (_form.value.panCardFront!.startsWith('http') ||
                                _form.value.panCardFront!.startsWith('https')),
                        onChanged: (file) {
                          _form.value.panCardFront = file;
                          _form.notifyListeners();
                        },
                        closeOnTap: () {
                          _form.value.panCardFront = null;
                          _form.notifyListeners();
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 20.h,
                ),
                ReusableText(
                  text: 'Employment Documents',
                  fontFamily: AppFont.poppins,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF000000),
                ),
                SizedBox(
                  height: 8.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 1,
                      child: ReusableImageDesign(
                        height: 98.h,
                        text: 'Document',
                        image: _form.value.employmentDocumentPdf1,
                        isNetwork: _form.value.employmentDocumentPdf1 != null &&
                            (_form.value.employmentDocumentPdf1!.startsWith('http') ||
                                _form.value.employmentDocumentPdf1!.startsWith('https')),
                        onChanged: (file) {
                          _form.value.employmentDocumentPdf1 = file;
                          _form.notifyListeners();
                        },
                        closeOnTap: () {
                          _form.value.employmentDocumentPdf1 = null;
                          _form.notifyListeners();
                        },
                      ),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Expanded(
                      flex: 1,
                      child: ReusableImageDesign(
                        height: 98.h,
                        text: 'Document',
                        image: _form.value.employmentDocumentPdf2,
                        isNetwork: _form.value.employmentDocumentPdf2 != null &&
                            (_form.value.employmentDocumentPdf2!.startsWith('http') ||
                                _form.value.employmentDocumentPdf2!.startsWith('https')),
                        onChanged: (file) {
                          _form.value.employmentDocumentPdf2 = file;
                          _form.notifyListeners();
                        },
                        closeOnTap: () {
                          _form.value.employmentDocumentPdf2 = null;
                          _form.notifyListeners();
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 20.h,
                ),
                ReusableText(
                  text: 'Other Documents',
                  fontFamily: AppFont.poppins,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF000000),
                ),
                SizedBox(
                  height: 8.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Container(
                        height: 98.h,
                        margin: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(
                            Radius.circular(10),
                          ),
                          border: Border.all(
                            width: 1.w,
                            color: Color(0xffA4A4A4),
                          ),
                        ),
                        child: InkWell(
                            onTap: () {
                              ReusableImagePicker().imagePicker(context: context).then((imagePath) {
                                if (imagePath != null) {
                                  _form.value.otherDocument1 = imagePath;
                                  _form.notifyListeners();
                                }
                              });
                            },
                            child: _form.value.otherDocument1 == null
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ReusableSvg(
                                        imageName: SvgImages.camera,
                                        fit: BoxFit.none,
                                      ),
                                      SizedBox(
                                        height: 2.h,
                                      ),
                                      ReusableText(
                                        text: "Document",
                                        color: Color(0xff636363),
                                        fontFamily: AppFont.roboto,
                                        fontSize: 14.sp,
                                      ),
                                    ],
                                  )
                                : Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      ReusableImage(
                                        reusableImageType: _form.value.otherDocument1 != null &&
                                                (_form.value.otherDocument1!.startsWith('http') ||
                                                    _form.value.otherDocument1!.startsWith('https'))
                                            ? ReusableImageType.Network
                                            : ReusableImageType.File,
                                        imagePath: _form.value.otherDocument1,
                                        imageUrl: _form.value.otherDocument1,
                                        boxFit: BoxFit.cover,
                                      ),
                                      Positioned(
                                        right: 5,
                                        top: 5,
                                        child: ReusableCloseIcon(
                                          onTap: () {
                                            _form.value.otherDocument1 = null;
                                            _form.notifyListeners();
                                          },
                                        ),
                                      ),
                                    ],
                                  )),
                      ),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        height: 98.h,
                        margin: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(
                            Radius.circular(10),
                          ),
                          border: Border.all(
                            width: 1.w,
                            color: Color(0xffA4A4A4),
                          ),
                        ),
                        child: InkWell(
                            onTap: () {
                              ReusableImagePicker().imagePicker(context: context).then((imagePath) {
                                if (imagePath != null) {
                                  _form.value.otherDocument2 = imagePath;
                                  _form.notifyListeners();
                                }
                              });
                            },
                            child: _form.value.otherDocument2 == null
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ReusableSvg(
                                        imageName: SvgImages.camera,
                                        fit: BoxFit.none,
                                      ),
                                      SizedBox(
                                        height: 2.h,
                                      ),
                                      ReusableText(
                                        text: "Document",
                                        color: Color(0xff636363),
                                        fontFamily: AppFont.roboto,
                                        fontSize: 14.sp,
                                      ),
                                    ],
                                  )
                                : Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      ReusableImage(
                                        reusableImageType: _form.value.otherDocument2 != null &&
                                                (_form.value.otherDocument2!.startsWith('http') ||
                                                    _form.value.otherDocument2!.startsWith('https'))
                                            ? ReusableImageType.Network
                                            : ReusableImageType.File,
                                        imagePath: _form.value.otherDocument2,
                                        imageUrl: _form.value.otherDocument2,
                                        boxFit: BoxFit.cover,
                                      ),
                                      Positioned(
                                        right: 5,
                                        top: 5,
                                        child: ReusableCloseIcon(
                                          onTap: () {
                                            _form.value.otherDocument2 = null;
                                            _form.notifyListeners();
                                          },
                                        ),
                                      ),
                                    ],
                                  )),
                      ),
                    ),
                  ],
                ),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    mainAxisExtent: 120,
                  ),
                  itemCount: _form.value.otherDocument1?.length ?? 0,
                  itemBuilder: (BuildContext context, int gridIndex) {
                    return HookBuilder(builder: (context) {
                      var _isLoadOther = useState<bool>(false);
                      return Container(
                          height: 98.h,
                          decoration: BoxDecoration(
                            border: Border.all(color: Color(0xffCBCBCB)),
                            borderRadius: BorderRadius.all(
                              Radius.circular(6),
                            ),
                          ),
                          child: _isLoadOther.value
                              ? Container(
                                  height: 20.h,
                                  width: 20.w,
                                  child: Center(
                                    child: ReusableCircularProgress.circularProgressIndicator(),
                                  ),
                                )
                              : _form.value.otherDocument1![gridIndex] == 'No'
                                  ? GestureDetector(
                                      onTap: () {
                                        ReusableImagePicker().imagePicker(context: context).then((image) {
                                          _form.value.otherDocument1 = image;
                                          _form.notifyListeners();
                                        }).catchError((e) {
                                          print("Error capturing image $e");
                                        });
                                      },
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          ReusableSvg(
                                            imageName: SvgImages.camera,
                                            fit: BoxFit.none,
                                          ),
                                          SizedBox(
                                            height: 2.h,
                                          ),
                                          ReusableText(
                                            text: "Other Documents",
                                            color: Color(0xff636363),
                                            fontFamily: AppFont.roboto,
                                            fontSize: 14.sp,
                                          ),
                                        ],
                                      ),
                                    )
                                  : Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        ClipRRect(
                                            child: ReusableImage(
                                          reusableImageType: ReusableImageType.Network,
                                          imageUrl: _form.value.otherDocument1![gridIndex],
                                          boxFit: BoxFit.cover,
                                        )),
                                        Positioned(
                                          right: 5,
                                          top: 5,
                                          child: InkWell(
                                            onTap: () {
                                              _form.value.otherDocument1 = 'No';
                                              _form.notifyListeners();
                                            },
                                            child: Icon(
                                              AntDesign.closecircle,
                                              size: 14.sp,
                                              color: AppColor.pinkButton,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ));
                    });
                  },
                ),
                SizedBox(
                  height: 33.h,
                ),
                BlocConsumer<WorkerBloc, WorkerState>(
                  listener: (context, state) {},
                  builder: (context, state) {
                    return Center(
                      child: ReusableButton(
                        elevation: WidgetStatePropertyAll(0),
                        shadowColor: WidgetStatePropertyAll(Colors.transparent),
                        borderRadius: 12.w,
                        hight: 43.h,
                        width: 156.w,
                        isBoxDecoration: false,
                        fontSize: 16.sp,
                        isLoading: state is WorkerEditLoadinState,
                        fontFamily: AppFont.poppins,
                        fontWeight: FontWeight.w600,
                        onPressed: () {
                          if (formKey.currentState?.validate() == true) {
                            BlocProvider.of<WorkerBloc>(context).add(WorkerEditEvent(
                              context: context,
                              worker: _form.value,
                            ));
                          }
                        },
                        text: "Update",
                        style: TextStyle(
                          fontFamily: AppFont.poppins,
                          fontWeight: FontWeight.w600,
                          color: AppColor.white,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      )),
    );
  }
}
