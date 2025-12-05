import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/coupons_and_tax/widget/animated_switch.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/profile/bloc/profile_bloc.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

DioClient client = sl<DioClient>();

class SpeacialistToggleList extends HookWidget {
  const SpeacialistToggleList({super.key});

  static const List<String> defaultSpecialties = [
    'Order From Home',
    'Stitch & Deliver In 24 Hrs',
    'Plus+ Size Specialist',
  ];

  @override
  Widget build(BuildContext context) {
    final tablet = useListenable(isTablet);
    final client = useMemoized<DioClient>(() => sl<DioClient>());
    final initialSpecialist = context.select<GlobalDataCubit, List<String>>(
      (cubit) => cubit.loginModel?.user?.specialist ?? [],
    );

    final _speacialityList = useState<List<String>>([
      ...defaultSpecialties,
      ...initialSpecialist.where((item) => !defaultSpecialties.contains(item)),
    ]);

    final _ownedSpeacilist = useState<List<String>>(initialSpecialist);
    // Track loading state per specialty item
    final _loadingItems = useState<Set<String>>(<String>{});

    // Memoized callback to prevent unnecessary rebuilds
    final addListToStorage = useCallback((String value) async {
      // Add this item to loading set
      _loadingItems.value = {..._loadingItems.value, value};

      final newList = _ownedSpeacilist.value.contains(value)
          ? _ownedSpeacilist.value.where((item) => item != value).toList()
          : [..._ownedSpeacilist.value, value];

      _ownedSpeacilist.value = newList;

      try {
        if (newList.isNotEmpty) {
          final data = FormData.fromMap({
            'specialist': newList.join(","),
          });

          await client.put(
            "${ApiUrls.storeProfile}${context.read<GlobalDataCubit>().loginModel!.user!.storeId}",
            data: data,
          );

          if (context.mounted) {
            BlocProvider.of<ProfileBloc>(context).add(
              StoreDetailsEvent(context: context),
            );
          }
        }
      } catch (e) {
        // Revert the change on error
        _ownedSpeacilist.value = _ownedSpeacilist.value.contains(value)
            ? _ownedSpeacilist.value.where((item) => item != value).toList()
            : [..._ownedSpeacilist.value, value];

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text('Failed to update specialty: ${e.toString()}')),
          );
        }
      } finally {
        if (context.mounted) {
          // Remove this item from loading set
          _loadingItems.value =
              _loadingItems.value.where((item) => item != value).toSet();
        }
      }
    }, []);

    // Memoized callback for add specialty dialog
    final showAddSpecialtyDialog = useCallback(() {
      showDialog(
        context: context,
        builder: (context) => AddSpecialtyDialog(
          existingSpecialties: _speacialityList.value,
          onSpecialtiesAdded: (newSpecialties) {
            _speacialityList.value = [
              ..._speacialityList.value,
              ...newSpecialties
            ];
          },
        ),
      );
    }, [_speacialityList.value]);

    return SizedBox(
      width: double.maxFinite,
      height: tablet.value ? 700.h : 670.h,
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30.h),
            Container(
              width: double.maxFinite,
              margin: EdgeInsets.symmetric(horizontal: 24.w),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
              decoration: BoxDecoration(
                border: Border.all(color: Color(0xffe8e6ea)),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        backgroundColor:
                            AppColor.pinkButton.withValues(alpha: 0.2),
                        radius: 40.r,
                        child: Center(
                          child: ReusableImage(
                            assetsImageName: PngImages.your_speaciality,
                            reusableImageType: ReusableImageType.Assets,
                            width: 40.w,
                            height: 40.w,
                            boxFit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width: 20.w),
                      ReusableText(
                        text: "Your Specialty",
                        fontFamily: AppFont.poppins,
                        fontSize: 20.sp,
                        maxLines: 2,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  SizedBox(height: 40.h),
                  _SpecialtyListView(
                    specialties: _speacialityList.value,
                    ownedSpecialties: _ownedSpeacilist.value,
                    loadingItems: _loadingItems.value,
                    onToggle: addListToStorage,
                    isTablet: tablet.value,
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  SizedBox(height: 20.h),
                  ReusableButton(
                    onPressed: _loadingItems.value.isEmpty
                        ? showAddSpecialtyDialog
                        : null,
                    text: "Add Your Specialty",
                    width: double.maxFinite,
                    hight: 50.h,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Separate StatelessWidget to optimize rebuilds
class _SpecialtyListView extends StatelessWidget {
  final List<String> specialties;
  final List<String> ownedSpecialties;
  final Set<String> loadingItems;
  final Function(String) onToggle;
  final bool isTablet;

  const _SpecialtyListView({
    required this.specialties,
    required this.ownedSpecialties,
    required this.loadingItems,
    required this.onToggle,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: specialties.length,
      separatorBuilder: (context, index) => SizedBox(height: 20.h),
      itemBuilder: (context, index) {
        final specialty = specialties[index];

        return _SpecialtyItem(
          key: ValueKey(specialty), // Add key to prevent flickering
          specialty: specialty,
          isOwned: ownedSpecialties.contains(specialty),
          onToggle: () => onToggle(specialty),
          isTablet: isTablet,
        );
      },
    );
  }
}

// Separate StatelessWidget for individual items to prevent unnecessary rebuilds
class _SpecialtyItem extends StatelessWidget {
  final String specialty;
  final bool isOwned;
  final VoidCallback onToggle;
  final bool isTablet;

  const _SpecialtyItem({
    super.key,
    required this.specialty,
    required this.isOwned,
    required this.onToggle,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: 12.w, vertical: isTablet ? 20.h : 16.h),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(width: 1.w, color: Color(0xffb8b8b8).withAlpha(41)),
        boxShadow: [
          BoxShadow(
            blurRadius: 60.r,
            spreadRadius: 0,
            color: AppColor.black.withAlpha(5),
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 220.w,
            child: ReusableText(
              text: specialty,
              fontFamily: AppFont.poppins,
              fontSize: isTablet ? 18.sp : 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          ResuableSwitch(
            isActive: isOwned,
            activeColor: Colors.green,
            borderWidth: 1.w,
            width: 60.w,
            height: 30.h,
            thumbWidth: 20.w,
            thumbHeight: 20.w,
            inactiveColor: AppColor.black,
            showIcon: false,
            onChanged: (_) => onToggle(),
          ),
        ],
      ),
    );
  }
}

// Separate StatefulWidget for the dialog to properly manage TextEditingControllers
class AddSpecialtyDialog extends StatefulWidget {
  final List<String> existingSpecialties;
  final Function(List<String>) onSpecialtiesAdded;

  const AddSpecialtyDialog({
    super.key,
    required this.existingSpecialties,
    required this.onSpecialtiesAdded,
  });

  @override
  State<AddSpecialtyDialog> createState() => _AddSpecialtyDialogState();
}

class _AddSpecialtyDialogState extends State<AddSpecialtyDialog> {
  late final TextEditingController _firstController;
  final List<TextEditingController> _additionalControllers = [];
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _firstController = TextEditingController();
  }

  @override
  void dispose() {
    _firstController.dispose();
    for (final controller in _additionalControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _addNewField() {
    if (_additionalControllers.any((c) => c.text.isEmpty) ||
        _firstController.text.isEmpty) {
      setState(() {
        _errorMessage = 'Please fill above field before adding a new one.';
      });
      return;
    }

    setState(() {
      _errorMessage = '';
      _additionalControllers.add(TextEditingController());
    });
  }

  void _submitSpecialties() {
    final allControllers = [_firstController, ..._additionalControllers];
    final newSpecialties = allControllers
        .map((c) => c.text.trim())
        .where((t) => t.isNotEmpty)
        .toList();

    final newSet = newSpecialties.toSet();
    if (newSet.length != newSpecialties.length) {
      setState(() {
        _errorMessage = 'Duplicate specialties in input fields.';
      });
      return;
    }

    final existingSet = widget.existingSpecialties.toSet();
    final duplicates = newSet.intersection(existingSet);
    if (duplicates.isNotEmpty) {
      setState(() {
        _errorMessage = '"${duplicates.first}" already exists.';
      });
      return;
    }

    if (newSpecialties.isEmpty) {
      setState(() {
        _errorMessage = 'Please add at least one specialty.';
      });
      return;
    }

    widget.onSpecialtiesAdded(newSpecialties);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(32.r),
      ),
      child: Container(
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
                    text: "Add Specialty",
                    fontFamily: AppFont.poppins,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff242424),
                  ),
                  ReusableCloseIcon(
                    onTap: () => Navigator.pop(context),
                    iconColor: AppColor.pinkButton,
                    size: 24.sp,
                  ),
                ],
              ),
              if (_errorMessage.isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(bottom: 10.h),
                  child: Text(
                    _errorMessage,
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              SizedBox(height: 20.h),
              ReusableTextField(
                isLabelExcluded: true,
                controller: _firstController,
                enableBorderColor: Colors.black.withAlpha(20),
                disabledBorderColor: Colors.black.withAlpha(20),
                focusedBorderColor: AppColor.pinkButton,
                boderRadius: 8.w,
                hintText: 'Add Your Specialty',
                hintStyle: TextStyle(
                  fontWeight: FontWeight.w400,
                  color: Color(0xff8c8c8c),
                  fontFamily: AppFont.poppins,
                  fontSize: 14.sp,
                ),
              ),
              ..._additionalControllers.map((controller) => Padding(
                    padding: EdgeInsets.only(top: 10.h),
                    child: ReusableTextField(
                      isLabelExcluded: true,
                      controller: controller,
                      enableBorderColor: Colors.black.withAlpha(20),
                      disabledBorderColor: Colors.black.withAlpha(20),
                      focusedBorderColor: AppColor.pinkButton,
                      boderRadius: 8.w,
                      hintText: 'Add Your Specialty',
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Color(0xff8c8c8c),
                        fontFamily: AppFont.poppins,
                        fontSize: 14.sp,
                      ),
                    ),
                  )),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(
                    child: ReusableButton(
                      onPressed: _addNewField,
                      hight: 40.h,
                      text: 'Add',
                      prefixIcon: Icon(Icons.add, color: AppColor.white),
                    ),
                  ),
                  SizedBox(width: 20.w),
                  Expanded(
                    child: ReusableButton(
                      onPressed: _submitSpecialties,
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
  }
}
