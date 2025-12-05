import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_routes_name/app_route_name.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/extension/next_focus_textfield.dart';
import 'package:lovoj/fabric/bloc/add_fabric_bloc.dart';
import 'package:lovoj/fabric/mock_data/mock_data.dart';
import 'package:lovoj/fabric/model/add_fabric_request_modal.dart';
import 'package:lovoj/fabric/widget/stepper/add_fabric_stepper.dart';
import 'package:lovoj/global_data/cubit/global_data_cubit.dart';
import 'package:lovoj/root/root_presentation/root_page.dart';

class AddFabricPage extends HookWidget {
  final String? id;
  AddFabricPage({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    var _selectedStep = useState<int>(0);
    var _isLoading = useState<bool>(false);
    final _scrollController = useScrollController();
    var _form = useListenable(addFabricForm);
    final tablet = useListenable(isTablet);
    bool isFieldValid(int index, AddFabricRequestModal fields) {
      switch (index) {
        case 0:
          return fields.fabricCategory != null &&
              fields.fabDashNumber != null &&
              fields.fabDashNumber!.isNotEmpty &&
              fields.fabImage != null &&
              fields.fabImage!.isNotEmpty &&
              fields.fabName != null &&
              fields.fabName!.isNotEmpty;
        case 1:
          return true;
        case 2:
          return fields.perMeterPrice != null &&
              fields.perMeterPrice!.isNotEmpty &&
              fields.rollInfo != null &&
              fields.rollInfo!.every(
                (e) =>
                    e.rollLength != null &&
                    e.rollLength!.isNotEmpty &&
                    e.racknumber != null &&
                    e.racknumber!.isNotEmpty,
              );
        default:
          return false;
      }
    }

    useEffect(() {
      Future.microtask(() {
        debugPrint("Fabric Id ${id}");
      });
      return () {};
    }, const []);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ReusableAppBar(
          title: ReusableText(
            text: "Add Fabric",
            fontSize: tablet.value ? 22.sp : 20.sp,
            fontFamily: AppFont.roboto,
            fontWeight: FontWeight.w400,
          ),
          leading: ValueListenableBuilder(
              valueListenable: _selectedStep,
              builder: (context, step, child) {
                return ReusablebackButton(
                  onPress: () {
                    if (step <= (addFabSteps.length - 1) && step > 0 && _isLoading.value == false) {
                      _selectedStep.value--;
                      return;
                    }
                    BlocProvider.of<AddFabricBloc>(context).add(FabricGallaryEvent(
                      storeNumber: context.read<GlobalDataCubit>().storeNumber,
                    ));
                    if (context.canPop()) {
                      context.pop();
                    } else {
                      context.go(AppRouteName.defaultRoute);
                    }
                  },
                );
              })),
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          physics: _selectedStep.value == 0 ? NeverScrollableScrollPhysics() : ClampingScrollPhysics(),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 27.w, vertical: 12.h),
            child: ValueListenableBuilder<int>(
              valueListenable: _selectedStep,
              builder: (BuildContext context, step, Widget? child) {
                return AddFabricStepper(
                  // isTablet: tablet.value,
                  addFabSteps: addFabSteps,
                  currentStep: step,
                  isLoading: _isLoading.value,
                  onContinue: () {
                    if (isFieldValid(step, _form.value) == true) {
                      if (step < (addFabSteps.length - 1)) {
                        if (step == 2) {
                          if (_form.value.rollInfo != null) {
                            debugPrint("Step Add Roll ${_form.value.isCopy}");
                            _form.value.shopType = context.read<GlobalDataCubit>().loginModel!.user!.name ?? '';
                            _form.value.storeId = context.read<GlobalDataCubit>().loginModel!.user!.storeId ?? '';
                            _form.value.fabricSupplierContact =
                                context.read<GlobalDataCubit>().loginModel!.user!.mobileNumber ?? '';
                            _form.value.createdBy = context.read<GlobalDataCubit>().userName ?? '';
                            String totalRoll =
                                _form.value.rollInfo!.sumByDouble((e) => double.parse(e.rollLength!)).toString();
                            String toalRollPrice =
                                (_form.value.rollInfo!.length * double.parse(_form.value.perMeterPrice!)).toString();
                            _form.value.totalRollsLength = totalRoll;
                            _form.value.totalRollsPrice = toalRollPrice;
                            _form.notifyListeners();
                            _isLoading.value = true;
                            BlocProvider.of<AddFabricBloc>(context)
                                .addFabricRoll(_form.value, id: id ?? '')
                                .then((res) {
                              if (res['success'] == true) {
                                debugPrint(" Saving Fabric");
                                _isLoading.value = false;
                                _selectedStep.value++;
                                debugPrint("QR CODE--> ${res['qr']}");
                                _form.value.qrCode = res['qr'];
                                _form.notifyListeners();
                                _scrollController.animateTo(0,
                                    duration: Duration(microseconds: 1000), curve: Curves.bounceIn);
                              } else {
                                _isLoading.value = false;
                                debugPrint("Erro Saving Fabric ${res['message']}");
                              }
                            }).catchError((e) {
                              _isLoading.value = false;
                              debugPrint("Erro Saving Fabric");
                            });
                          } else {
                            ReusableSnackbar(message: "Please Add Fabric Rolls", isDefault: false, isError: true)
                                .showSnackMessage();
                          }
                        } else {
                          debugPrint("Step Changes");
                          _selectedStep.value++;
                          _scrollController.animateTo(0,
                              duration: Duration(microseconds: 1000), curve: Curves.bounceIn);
                        }
                      }
                    } else {
                      if (step == 0) {
                        ReusableSnackbar(
                          message: 'Please Fill Fabric Details',
                          isDefault: false,
                          isError: true,
                        ).showSnackMessage();
                      } else if (step == 1) {
                        ReusableSnackbar(
                          message: 'Please Fill Fabric Category etc.',
                          isDefault: false,
                          isError: true,
                        ).showSnackMessage();
                      } else {
                        ReusableSnackbar(
                          message: 'Please Add Fabric Rolls',
                          isDefault: false,
                          isError: true,
                        ).showSnackMessage();
                      }
                    }
                  },
                  onPrevious: () {
                    if (step <= (addFabSteps.length - 1) && step > 0 && _isLoading.value == false) {
                      _selectedStep.value--;
                    }
                  },
                  onHomeTap: () {
                    _form.value = AddFabricRequestModal();
                    _form.notifyListeners();
                    GoRouter.of(context).go(
                      '${AppRouteName.homeRouteName}/:${context.read<GlobalDataCubit>().loginModel?.user?.storeType}}',
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
