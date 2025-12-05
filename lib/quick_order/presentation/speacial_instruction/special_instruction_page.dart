import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/model/speacial_instruction/add_Instruction.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/alteration/alteration_product_card.dart';
import 'package:lovoj/quick_order/widget/product_list_item_card_widget.dart';
import 'package:lovoj/quick_order/widget/special_instruction/special_instruction_card.dart';

class SpecialInstrictionPage extends HookWidget {
  final String index;
  final String type;
  final bool is3DOrder;

  SpecialInstrictionPage({
    required this.index,
    required this.type,
    this.is3DOrder = false,
  });

  @override
  Widget build(BuildContext context) {
    final isSaving = useState<bool>(false);
    var _speacialInstruction = useState<AddSpecialInstruction>(
      AddSpecialInstruction(
        customerId: QuickOrderFormState().order.value.orderCustomer!.id!,
        products: [
          Product1(
              name: type == 'product'
                  ? QuickOrderFormState().order.value.orderProduct![int.parse(index)].category
                  : QuickOrderFormState().order.value.orderAlteration![int.parse(index)].alterProductName,
              productId: type == 'product'
                  ? QuickOrderFormState().order.value.orderProduct![int.parse(index)].id
                  : QuickOrderFormState().order.value.orderAlteration![int.parse(index)].id,
              specialInstructions: [])
        ],
      ),
    );

    void addNewTask() {
      if (_speacialInstruction.value.products != null &&
          _speacialInstruction.value.products!.isNotEmpty &&
          _speacialInstruction.value.products!.first.specialInstructions != null) {
        _speacialInstruction.value.products!.first.specialInstructions!.add(SpecialInstruction(
          instructionHandNotes: [],
          instructionNotes: [],
          instructionPhoto: [],
          instructionVoice: [],
        ));
        _speacialInstruction.notifyListeners();
      }
    }

    bool isListChanged() {
      bool isChanges = false;
      var specialInstructions = _speacialInstruction.value.products?.first.specialInstructions;

      if (specialInstructions != null) {
        List<OrdereProductSpeacialInstruction> list1 = type == 'product'
            ? (QuickOrderFormState().order.value.orderProduct![int.parse(index)].ordereProductSpeacialInstruction ?? [])
            : (QuickOrderFormState().order.value.orderAlteration![int.parse(index)].alterProductSpeacialInstruction ??
                []);
        List<SpecialInstruction> list2 = specialInstructions;

        if (list1.length != list2.length) {
          if (list1.length == 0 && list2.length == 1) {
            SpecialInstruction item = list2.first;
            if ((item.instructionHandNotes != null && item.instructionHandNotes!.isNotEmpty) ||
                (item.instructionPhoto != null && item.instructionPhoto!.isNotEmpty) ||
                (item.instructionVoice != null && item.instructionVoice!.isNotEmpty) ||
                (item.instructionNotes != null && item.instructionNotes!.isNotEmpty)) {
              debugPrint("${item.toJson()}");
              isChanges = true;
            } else {
              isChanges = false;
            }
          } else {
            isChanges = true;
          }
        } else {
          for (var i = 0; i < list1.length; i++) {
            if (list1[i].pictures != null && list2[i].instructionPhoto != null) {
              debugPrint("${list1[i].pictures?.length} -- ${list2[i].instructionPhoto?.length}");
              if (list1[i].pictures!.length != list2[i].instructionPhoto!.length) {
                isChanges = true;
                break;
              }
            }
            debugPrint("${list1[i].notes?.length} -- ${list2[i].instructionHandNotes?.length}");
            if (list1[i].notes != null && list2[i].instructionHandNotes != null) {
              if (list1[i].notes!.length != list2[i].instructionHandNotes!.length) {
                isChanges = true;
                break;
              }
            }
            debugPrint("${list1[i].voiceNotes?.length} -- ${list2[i].instructionVoice?.length}");

            if (list1[i].voiceNotes != null && list2[i].instructionVoice != null) {
              if (list1[i].voiceNotes!.length != list2[i].instructionVoice!.length) {
                isChanges = true;
                break;
              }
            }
            if (list1[i].drawings != null && list2[i].instructionNotes != null) {
              if (list1[i].drawings!.length != list2[i].instructionNotes!.length) {
                isChanges = true;
                break;
              }
            }
          }
        }
      }

      return isChanges;
    }

    void discardCallback() {
      bool hasChanges = isListChanged();
      if (hasChanges) {
        showCupertinoDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext ctx) => CupertinoAlertDialog(
            title: Text("Save Changes"),
            content: Text('Do you want to Save the Changes...'),
            actions: <CupertinoDialogAction>[
              CupertinoDialogAction(
                onPressed: () {
                  context.pop();
                  context.pop();
                },
                child: Text('No'),
              ),
              CupertinoDialogAction(
                isDefaultAction: true,
                onPressed: () {
                  if (_speacialInstruction.value.products != null &&
                      _speacialInstruction.value.products!.isNotEmpty &&
                      _speacialInstruction.value.products!.first.specialInstructions!.any((e) =>
                          e.instructionHandNotes!.isNotEmpty ||
                          e.instructionVoice!.isNotEmpty ||
                          e.instructionPhoto!.isNotEmpty ||
                          e.instructionNotes!.isNotEmpty)) {
                    BlocProvider.of<QuickOrderBloc>(context).add(
                      QuickOrderAddSpecialNotesEvent(
                        context: context,
                        type: type,
                        instructions: _speacialInstruction.value,
                      ),
                    );
                  } else {
                    BlocProvider.of<QuickOrderBloc>(context).add(
                      QuickOrderAddSpecialNotesEvent(
                        context: context,
                        type: type,
                        instructions: AddSpecialInstruction(
                          customerId: QuickOrderFormState().order.value.orderCustomer!.id!,
                          products: [
                            Product1(
                              name: type == 'product'
                                  ? QuickOrderFormState().order.value.orderProduct![int.parse(index)].category
                                  : QuickOrderFormState()
                                      .order
                                      .value
                                      .orderAlteration![int.parse(index)]
                                      .alterProductName,
                              productId: type == 'product'
                                  ? QuickOrderFormState().order.value.orderProduct![int.parse(index)].id
                                  : QuickOrderFormState().order.value.orderAlteration![int.parse(index)].id,
                              specialInstructions: [],
                            )
                          ],
                        ),
                      ),
                    );
                  }
                  context.pop();
                },
                child: Text('Yes'),
              ),
            ],
          ),
        );
      } else {
        context.pop();
      }
    }

    void removeDailog({String? title, String? message, required VoidCallback onYes}) {
      showCupertinoDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) => CupertinoAlertDialog(
          title: Text(title ?? "Delete "),
          content: Text(message ?? 'Are you sure you want to delete this.'),
          actions: <CupertinoDialogAction>[
            CupertinoDialogAction(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () {
                onYes();
                _speacialInstruction.notifyListeners();
                Navigator.of(context).pop();
              },
              child: Text('Yes'),
            ),
          ],
        ),
      );
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        addNewTask();
        if (type == 'product') {
          var _p = QuickOrderFormState().order.value.orderProduct![int.parse(index)];
          if (_p.ordereProductSpeacialInstruction != null &&
              _p.ordereProductSpeacialInstruction!.isNotEmpty &&
              _speacialInstruction.value.products != null &&
              _speacialInstruction.value.products!.isNotEmpty) {
            _speacialInstruction.value.products!.first.specialInstructions = _p.ordereProductSpeacialInstruction!
                .map((e) => SpecialInstruction(
                      instructionHandNotes: e.notes != null ? List<String>.from(e.notes!) : [],
                      instructionPhoto: e.pictures != null ? List<String>.from(e.pictures!) : [],
                      instructionVoice: e.voiceNotes != null ? List<String>.from(e.voiceNotes!) : [],
                      instructionNotes: e.drawings != null ? List<String>.from(e.drawings!) : [],
                    ))
                .toList();
            _speacialInstruction.notifyListeners();
          }
        } else {
          var _p = QuickOrderFormState().order.value.orderAlteration![int.parse(index)];
          if (_p.alterProductSpeacialInstruction != null &&
              _p.alterProductSpeacialInstruction!.isNotEmpty &&
              _speacialInstruction.value.products != null &&
              _speacialInstruction.value.products!.isNotEmpty) {
            _speacialInstruction.value.products!.first.specialInstructions = _p.alterProductSpeacialInstruction!
                .map((e) => SpecialInstruction(
                      instructionHandNotes: e.notes != null ? List<String>.from(e.notes!) : [],
                      instructionPhoto: e.pictures != null ? List<String>.from(e.pictures!) : [],
                      instructionVoice: e.voiceNotes != null ? List<String>.from(e.voiceNotes!) : [],
                      instructionNotes: e.drawings != null ? List<String>.from(e.drawings!) : [],
                    ))
                .toList();
            _speacialInstruction.notifyListeners();
          }
        }
      });
      return () {};
    }, []);

    var isInstructionPresent = useCallback(() {
      return (_speacialInstruction.value.products?.length ?? 0) > 0 &&
          (_speacialInstruction.value.products!.first.specialInstructions
                      ?.where((e) =>
                          (e.instructionHandNotes?.length ?? 0) > 0 ||
                          (e.instructionPhoto?.length ?? 0) > 0 ||
                          (e.instructionNotes?.length ?? 0) > 0 ||
                          (e.instructionVoice?.length ?? 0) > 0)
                      .length ??
                  0) >
              0;
    }, [_speacialInstruction.value]);

    void handleItemRemove(int index) {
      if (_speacialInstruction.value.products!.first.specialInstructions != null &&
          _speacialInstruction.value.products!.first.specialInstructions!.isNotEmpty &&
          _speacialInstruction.value.products!.first.specialInstructions!.length > 1) {
        _speacialInstruction.value.products!.first.specialInstructions!.removeAt(index);
        _speacialInstruction.notifyListeners();
      } else {
        _speacialInstruction.value.products!.first.specialInstructions![index].instructionHandNotes!.clear();
        _speacialInstruction.value.products!.first.specialInstructions![index].instructionPhoto!.clear();
        _speacialInstruction.value.products!.first.specialInstructions![index].instructionVoice!.clear();
        _speacialInstruction.notifyListeners();
      }
      Navigator.of(context).pop();
    }

    var canAddNew = useCallback(() {
      if (_speacialInstruction.value.products == null) return false;
      if (_speacialInstruction.value.products!.first.specialInstructions == null) return false;
      if (_speacialInstruction.value.products!.first.specialInstructions!.every((e) =>
          (e.instructionHandNotes?.length ?? 0) > 0 ||
          (e.instructionPhoto?.length ?? 0) > 0 ||
          (e.instructionNotes?.length ?? 0) > 0 ||
          (e.instructionVoice?.length ?? 0) > 0)) return true;

      return false;
    }, [_speacialInstruction.value]);

    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Special Instruction',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(
          onPress: () {
            discardCallback();
          },
        ),
      ),
      persistentFooterButtons: [
        BlocConsumer<QuickOrderBloc, QuickOrderState>(
          listener: (context, state) {},
          builder: (context, state) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ReusableButton(
                  onPressed: () {
                    if (canAddNew()) {
                      addNewTask();
                    }
                  },
                  text: "+ Add Instruction",
                  loadingColorRightDot: AppColor.pinkButton,
                  loadingColorLeftDot: AppColor.pinkButton,
                  buttonBackgroundColor:
                      canAddNew() == false ? AppColor.greyBackground.withValues(alpha: 0.3) : Colors.white,
                  borderSideColor:
                      canAddNew() == false ? AppColor.greyBackground.withValues(alpha: 0.3) : AppColor.pinkButton,
                  textColor: canAddNew() == false ? AppColor.greyText.withValues(alpha: 0.5) : AppColor.pinkText,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w400,
                  isLoading: state is QuickOrderLoadingState,
                  hight: 47.h,
                  width: 180.w,
                ),
                SizedBox(
                  width: 20.w,
                ),
                ReusableButton(
                  onPressed: () {
                    isSaving.value = true;

                    BlocProvider.of<QuickOrderBloc>(context).add(
                      QuickOrderAddSpecialNotesEvent(
                        context: context,
                        type: type,
                        instructions: _speacialInstruction.value,
                      ),
                    );
                    isSaving.value = false;
                  },
                  isLoading: isSaving.value,
                  text: isSaving.value ? "Uploading..." : "Save",
                  loadingColorRightDot: AppColor.white,
                  loadingColorLeftDot: AppColor.white,
                  hight: 47.h,
                  width: 120.w,
                ),
              ],
            );
          },
        ),
      ],
      body: BlocConsumer<QuickOrderBloc, QuickOrderState>(
          listener: (ctx, state) {},
          builder: (ctx, state) {
            return SafeArea(
                child: SingleChildScrollView(
              child: Column(
                children: [
                  type == 'product'
                      ? Container(
                          margin: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                          child: ProductListItemCardWidget(
                            item: QuickOrderFormState().order.value.orderProduct![int.parse(index)],
                            showButton: false,
                          ),
                        )
                      : Container(
                          margin: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                          child: AlterationProductCard(
                            showButton: false,
                            item: QuickOrderFormState().order.value.orderAlteration![int.parse(index)],
                          )),
                  SizedBox(
                    height: 5.h,
                  ),
                  _speacialInstruction.value.products != null && _speacialInstruction.value.products!.isNotEmpty
                      ? ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.zero,
                          itemCount: _speacialInstruction.value.products!.first.specialInstructions?.length ?? 0,
                          itemBuilder: (ctx, index) {
                            SpecialInstruction instruction =
                                _speacialInstruction.value.products!.first.specialInstructions![index];
                            return SpecialInstructionCard(
                              item: instruction,
                              currentIndex: index,
                              isInstructionPresent: isInstructionPresent.call(),
                              onPhotoSaved: (value) {
                                _speacialInstruction.value.products!.first.specialInstructions![index].instructionPhoto!
                                    .add(value);
                                _speacialInstruction.notifyListeners();
                              },
                              onVoiceSaved: (value) {
                                _speacialInstruction.value.products!.first.specialInstructions![index].instructionVoice!
                                    .add(value);
                                _speacialInstruction.notifyListeners();
                              },
                              onVideoSaved: (value) {
                                _speacialInstruction.value.products!.first.specialInstructions![index].instructionNotes!
                                    .add(value);
                                _speacialInstruction.notifyListeners();
                              },
                              onHandNoteSaved: (value) {
                                _speacialInstruction
                                    .value.products!.first.specialInstructions![index].instructionHandNotes!
                                    .add(value);
                                _speacialInstruction.notifyListeners();
                              },
                              onRemove: () => handleItemRemove(index),
                              onRemoveInstructionItem: removeDailog,
                            );
                          },
                        )
                      : SizedBox.shrink(),
                ],
              ),
            ));
          }),
    );
  }
}

class AudioRecord {
  final String path;
  final String time;

  AudioRecord({required this.path, required this.time});
}

typedef OnRemoveInstructionItem = void Function({
  String? title,
  String? message,
  required VoidCallback onYes,
});
