import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:http_parser/http_parser.dart';
import 'package:just_audio/just_audio.dart';
import 'package:lovoj/app/aap_widgets/app_back_button/back_button.dart';
import 'package:lovoj/app/aap_widgets/full_image_view/full_image_widget.dart';
import 'package:lovoj/app/aap_widgets/reusable_button/reusable_button.dart';
import 'package:lovoj/app/aap_widgets/reusable_circularprogress/reusable_circularprogress.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_image_picker.dart';
import 'package:lovoj/app/aap_widgets/reusable_image/reusable_svg.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/aap_widgets/reusable_textfiled/reusable_textfield.dart';
import 'package:lovoj/app/app_bar/reusable_appbar.dart';
import 'package:lovoj/app/app_camera/app_camera.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/app/app_font/app_font.dart';
import 'package:lovoj/app/app_png_images/png_images.dart';
import 'package:lovoj/app/app_snackbar/reusable_snackbar.dart';
import 'package:lovoj/app/app_urls/api_urls.dart';
import 'package:lovoj/app/custom_hook/use_audio.dart';
import 'package:lovoj/app/data_constant/permission_popup.dart';
import 'package:lovoj/app/data_constant/video_thumb_generator.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/quick_order/model/quick_order_model.dart';
import 'package:lovoj/quick_order/model/speacial_instruction/add_Instruction.dart';
import 'package:lovoj/quick_order/widget/add_proudct_singleton/product_persist_singleton.dart';
import 'package:lovoj/quick_order/widget/alteration/alteration_product_card.dart';
import 'package:lovoj/quick_order/widget/audio_recorder/audio_progress_bar.dart';
import 'package:lovoj/quick_order/widget/audio_recorder/resuable_audio_recorder.dart';
import 'package:lovoj/quick_order/widget/product_list_item_card_widget.dart';
import 'package:lovoj/root/root_infrastructure/dio_client/dio_client.dart';
import 'package:lovoj/stylist/bloc/stylist_bloc.dart';
import 'package:lovoj/stylist/bloc/stylist_event.dart';
import 'package:lovoj/stylist/bloc/stylist_state.dart';
import 'package:lovoj/stylist/local/stylist_alteration_cache.dart';
import 'package:lovoj/stylist/model/stylist_product_measurement_contrast_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:pro_image_editor/pro_image_editor.dart';

class StylistSpecialInstrictionPage extends HookWidget {
  final String index;
  final String type;

  StylistSpecialInstrictionPage({
    required this.index,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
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
    var _listBlocs = useState<List<StylistBloc>>([]);

    void _saveInstructions() {
      if (_speacialInstruction.value.products != null &&
          _speacialInstruction.value.products!.isNotEmpty &&
          _speacialInstruction.value.products!.first.specialInstructions!.any((e) =>
              e.instructionHandNotes!.isNotEmpty ||
              e.instructionVoice!.isNotEmpty ||
              e.instructionPhoto!.isNotEmpty ||
              e.instructionNotes!.isNotEmpty)) {
        
        if (type == 'product') {
          // For regular products - use existing API
          BlocProvider.of<StylistBloc>(context).add(
            StylistProductAddInstructionEvent(
              productId: _speacialInstruction.value.products!.first.productId!,
              intruction: _speacialInstruction.value.products!.first.specialInstructions!.map((s) {
                int i = _speacialInstruction.value.products!.first.specialInstructions!.indexOf(s);
                return StylistProductSpecialInstruction(
                  handNotes: s.instructionHandNotes,
                  name: 'Instruction ${i + 1}',
                  notes: s.instructionNotes,
                  photo: s.instructionPhoto,
                  voice: s.instructionVoice,
                );
              }).toList(),
              onInstructionAdded: () {
                QuickOrderFormState().order.value.orderProduct![int.parse(index)].ordereProductSpeacialInstruction =
                    _speacialInstruction.value.products!.first.specialInstructions!.map((s) {
                  return OrdereProductSpeacialInstruction(
                    drawings: s.instructionNotes as List<String>,
                    notes: s.instructionHandNotes as List<String>,
                    pictures: s.instructionPhoto as List<String>,
                    voiceNotes: s.instructionVoice as List<String>,
                  );
                }).toList();
                QuickOrderFormState().order.notifyListeners();
                context.pop();
              },
            ),
          );
        } else {
          // For alteration products - use new API
          final products = [
            {
              "productId": _speacialInstruction.value.products!.first.productId!,
              "name": _speacialInstruction.value.products!.first.name!,
              "specialInstructions": _speacialInstruction.value.products!.first.specialInstructions!.map((s) => {
                "instructionPhoto": s.instructionPhoto ?? [],
                "instructionNotes": s.instructionNotes ?? [],
                "instructionHandNotes": s.instructionHandNotes ?? [],
                "instructionVoice": s.instructionVoice ?? [],
              }).toList(),
            }
          ];
          
          BlocProvider.of<StylistBloc>(context).add(
            StylistAlterationSpecialInstructionAddEvent(
              customerId: QuickOrderFormState().order.value.orderCustomer?.id ?? '',
              orderId: QuickOrderFormState().order.value.id ?? '',
              products: List<Map<String, dynamic>>.from(products),
              onSuccess: () {
                // Update local state for alteration
                QuickOrderFormState().order.value.orderAlteration![int.parse(index)].alterProductSpeacialInstruction =
                    _speacialInstruction.value.products!.first.specialInstructions!.map((s) {
                  return OrdereProductSpeacialInstruction(
                    drawings: s.instructionNotes as List<String>,
                    notes: s.instructionHandNotes as List<String>,
                    pictures: s.instructionPhoto as List<String>,
                    voiceNotes: s.instructionVoice as List<String>,
                  );
                }).toList();
                QuickOrderFormState().order.notifyListeners();
                
                // Save to local cache so it survives restart
                final orderId = QuickOrderFormState().order.value.id ?? '';
                if (orderId.isNotEmpty) {
                  Future.microtask(() async {
                    await StylistAlterationCache.saveAlterations(
                      orderId: orderId,
                      items: QuickOrderFormState().order.value.orderAlteration ?? <OrderAlterationProduct>[],
                    );
                  });
                }
                
                context.pop();
              },
            ),
          );
        }
      } else {
        ReusableSnackbar(
          message: "No Instructions Added to Save ",
        ).showSnackMessage();
      }
    }

    //  Add new Task to the Instruction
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
        _listBlocs.value.add(sl<StylistBloc>());
        _listBlocs.notifyListeners();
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

    // Discard Callback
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
                  // Don't call _saveInstructions() here - it will be called by Save button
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

    // Save Callback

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
                Navigator.of(context).pop();
              },
              child: Text('Yes'),
            ),
          ],
        ),
      );
    }

    Future<bool> _requestPermission(Permission permission) async {
      if (await permission.isGranted) {
        return true;
      } else {
        try {
          final status = await permission.request();
          debugPrint("Microphone permission ${status}");
          if (status.isPermanentlyDenied) {
            if (permission == Permission.camera) {
              permissionPopup(context, 'Camera Permission Denied', permisionName: ['Camera']);
            } else if (permission == Permission.microphone) {
              permissionPopup(context, 'Microphone Permission Denied', permisionName: ['Microphone']);
            }
            return false;
          }
          return status.isGranted;
        } catch (e) {
          if (permission == Permission.camera) {
            permissionPopup(context, 'Camera Permission Denied', permisionName: ['Camera']);
          } else if (permission == Permission.microphone) {
            permissionPopup(context, 'Microphone Permission Denied', permisionName: ['Microphone']);
          }
          debugPrint("Error Requsting permission ${e}");
          return false;
        }
      }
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
            _listBlocs.value = List.generate(
              _speacialInstruction.value.products!.first.specialInstructions?.length ?? 0,
              (index) => sl<StylistBloc>(),
            );
            _listBlocs.notifyListeners();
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
            _listBlocs.value = List.generate(
              _speacialInstruction.value.products!.first.specialInstructions?.length ?? 0,
              (index) => sl<StylistBloc>(),
            );
            _listBlocs.notifyListeners();
          }
        }
      });
      return () {};
    }, []);

    return Scaffold(
      appBar: ReusableAppBar(
        title: ReusableText(
          text: 'Special Instructionb',
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: Color(0xff252836),
        ),
        leading: ReusablebackButton(
          onPress: () {
            discardCallback();
          },
        ),
        actions: [
          BlocBuilder<StylistBloc, StylistState>(
            builder: (context, state) {
              if (state is StylistProductInstructionAddingState) {
                return Container(
                  margin: EdgeInsets.only(right: 16.w),
                  child: Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 24.sp,
                  ),
                );
              }
              return SizedBox.shrink();
            },
          ),
        ],
      ),
      body: BlocConsumer<StylistBloc, StylistState>(
        listener: (ctx, state) {
          if (state is StylistAlterationSpecialInstructionSavedState) {
            // Special instructions saved successfully for alteration
            print("Special instructions saved for alteration!");
            // Snackbar moved to bloc to avoid duplicate toasts
          }
        },
        builder: (ctx, state) {
          return SafeArea(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 9,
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
                          ? ListView.separated(
                              addRepaintBoundaries: true,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              padding: EdgeInsets.zero,
                              separatorBuilder: (ctx, index) => SizedBox(
                                height: 15.h,
                              ),
                              itemCount: _speacialInstruction.value.products!.first.specialInstructions?.length ?? 0,
                              itemBuilder: (ctx, index) {
                                SpecialInstruction item =
                                    _speacialInstruction.value.products!.first.specialInstructions![index];
                                return HookBuilder(builder: (ctx) {
                                  var _isVoice = useState<bool>(false);
                                  var _isNote = useState<bool>(false);

                                  return BlocConsumer<StylistBloc, StylistState>(
                                    bloc: _listBlocs.value[index],
                                    listener: (context, childState) {
                                      if (childState is StylistOrderVoiceNodeUploadState &&
                                          childState.imageUrl.isNotEmpty) {
                                        if (_isVoice.value) {
                                          _speacialInstruction
                                              .value.products!.first.specialInstructions![index].instructionVoice!
                                              .add(childState.imageUrl);
                                          _speacialInstruction.notifyListeners();
                                        } else if (_isNote.value) {
                                          _speacialInstruction
                                              .value.products!.first.specialInstructions![index].instructionPhoto!
                                              .add(childState.imageUrl);
                                          _speacialInstruction.notifyListeners();
                                        }
                                      }
                                    },
                                    builder: (ctx, childState) {
                                      return Container(
                                        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
                                        margin: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                                        width: double.maxFinite,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12.r),
                                          border: Border.all(
                                            color: Color(0xffCBCBCB),
                                          ),
                                          color: Colors.white,
                                        ),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                ReusableText(
                                                  text: "Instruction ${index + 1}",
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                                (_speacialInstruction.value.products?.length ?? 0) > 0 &&
                                                        (_speacialInstruction.value.products!.first.specialInstructions
                                                                    ?.where((e) =>
                                                                        (e.instructionHandNotes?.length ?? 0) > 0 ||
                                                                        (e.instructionPhoto?.length ?? 0) > 0 ||
                                                                        (e.instructionNotes?.length ?? 0) > 0 ||
                                                                        (e.instructionVoice?.length ?? 0) > 0)
                                                                    .length ??
                                                                0) >
                                                            0
                                                    ? ReusableCloseIcon(
                                                        icon: Feather.trash,
                                                        onTap: () {
                                                          showCupertinoDialog<void>(
                                                            context: context,
                                                            barrierDismissible: false,
                                                            builder: (BuildContext context) => CupertinoAlertDialog(
                                                              title: Text("Remove Instruction"),
                                                              content: Text(
                                                                  'Are you sure you want to remove this instruction. You will loose this instruction permanently.'),
                                                              actions: <CupertinoDialogAction>[
                                                                CupertinoDialogAction(
                                                                  onPressed: () => Navigator.of(context).pop(),
                                                                  child: Text('Cancel'),
                                                                ),
                                                                CupertinoDialogAction(
                                                                  isDefaultAction: true,
                                                                  onPressed: () {
                                                                    if (_speacialInstruction.value.products!.first
                                                                                .specialInstructions !=
                                                                            null &&
                                                                        _speacialInstruction.value.products!.first
                                                                            .specialInstructions!.isNotEmpty &&
                                                                        _speacialInstruction.value.products!.first
                                                                                .specialInstructions!.length >
                                                                            1) {
                                                                      _listBlocs.value.removeAt(index);
                                                                      _listBlocs.notifyListeners();
                                                                      _speacialInstruction
                                                                          .value.products!.first.specialInstructions!
                                                                          .removeAt(index);
                                                                      _speacialInstruction.notifyListeners();
                                                                    } else {
                                                                      _speacialInstruction
                                                                          .value
                                                                          .products!
                                                                          .first
                                                                          .specialInstructions![index]
                                                                          .instructionHandNotes!
                                                                          .clear();
                                                                      _speacialInstruction.value.products!.first
                                                                          .specialInstructions![index].instructionPhoto!
                                                                          .clear();
                                                                      _speacialInstruction.value.products!.first
                                                                          .specialInstructions![index].instructionVoice!
                                                                          .clear();
                                                                      _speacialInstruction.notifyListeners();
                                                                    }
                                                                    Navigator.of(context).pop();
                                                                  },
                                                                  child: Text('Continue'),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        },
                                                      )
                                                    : SizedBox(
                                                        width: 20.w,
                                                      ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            Row(
                                              children: [
                                                Expanded(
                                                  flex: 1,
                                                  child: Row(
                                                    children: [
                                                      Container(
                                                        padding: EdgeInsets.all(6.w),
                                                        decoration: BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          border: Border.all(
                                                            width: 1.w,
                                                            color: AppColor.pinkButton,
                                                          ),
                                                        ),
                                                        child: Center(
                                                          child: ReusableSvg(
                                                            imageName: 'assets/new_svg/camera_sketch.svg',
                                                            width: 22.w,
                                                            height: 22.w,
                                                            fit: BoxFit.contain,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: 10.w,
                                                      ),
                                                      ReusableText(
                                                        text: "Sketch Camera",
                                                        fontSize: 14.sp,
                                                        fontWeight: FontWeight.w500,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                InkWell(
                                                  onTap: () async {
                                                    if (await _requestPermission(Permission.camera)) {
                                                      if (childState is StylistOrderVoiceNodeUploading &&
                                                          _isNote.value == false &&
                                                          _isVoice.value == false) return;
                                                      ReusableImagePicker()
                                                          .imagePicker(context: context, enableCropping: false)
                                                          .then((imagePath) {
                                                        if (imagePath != null) {
                                                          _isNote.value = true;
                                                          _isVoice.value = false;
                                                          Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                              builder: (context) => ProImageEditor.file(
                                                                File(imagePath),
                                                                callbacks: ProImageEditorCallbacks(
                                                                  onCloseEditor: (EditorMode? onCLoseEditor) {
                                                                    if (onCLoseEditor == EditorMode.main) {
                                                                      context.pop();
                                                                    }
                                                                  },
                                                                  onImageEditingComplete: (bytes) async {
                                                                    Directory dir = await getTemporaryDirectory();
                                                                    File temPath = File(
                                                                        "${dir.absolute.path}/${DateTime.now().microsecondsSinceEpoch}.jpeg");
                                                                    temPath.writeAsBytesSync(bytes);
                                                                    _listBlocs.value[index].add(
                                                                      StylistOrderUploadNotesEvent(
                                                                          isNotes: false,
                                                                          isVoice: false,
                                                                          file: temPath.path),
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        }
                                                      });
                                                    }
                                                  },
                                                  child: Container(
                                                    width: 100.w,
                                                    height: 37.h,
                                                    decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(12.r),
                                                        border: Border.all(
                                                          width: 1.w,
                                                          color: AppColor.pinkButton.withAlpha(87),
                                                        )),
                                                    alignment: Alignment.center,
                                                    child: childState is StylistOrderVoiceNodeUploading &&
                                                            _isNote.value == false &&
                                                            _isVoice.value == false
                                                        ? ReusableCircularProgress.dotProgressIndicator()
                                                        : ReusableText(
                                                            text: "+ Add New",
                                                            color: AppColor.pinkButton,
                                                            fontSize: 12.sp,
                                                            fontWeight: FontWeight.w400,
                                                          ),
                                                  ),
                                                )
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            item.instructionPhoto != null && item.instructionPhoto!.isNotEmpty
                                                ? SizedBox(
                                                    height: 130.w,
                                                    child: ListView.separated(
                                                      scrollDirection: Axis.horizontal,
                                                      itemBuilder: (ctx, pIndex) {
                                                        return Container(
                                                          decoration: BoxDecoration(
                                                            borderRadius: BorderRadius.circular(12.r),
                                                            border: Border.all(
                                                              color: Color(0xffCBCBCB),
                                                            ),
                                                            color: Colors.white,
                                                          ),
                                                          child: Stack(
                                                            children: [
                                                              ReusableImage(
                                                                fullScreen: true,
                                                                reusableImageType: ReusableImageType.Network,
                                                                imageUrl: item.instructionPhoto![pIndex],
                                                                boxFit: BoxFit.cover,
                                                                height: 130.w,
                                                                width: 130.w,
                                                                borderRadius: BorderRadius.circular(
                                                                  12.r,
                                                                ),
                                                                gaplessPlayback: true,
                                                              ),
                                                              Positioned(
                                                                right: 4.w,
                                                                top: 4.h,
                                                                child: ReusableCloseIcon(
                                                                  onTap: () {
                                                                    removeDailog(
                                                                      onYes: () {
                                                                        item.instructionPhoto!.removeAt(index);
                                                                        _speacialInstruction.notifyListeners();
                                                                      },
                                                                      title: 'Delete Sketch',
                                                                      message:
                                                                          'Are you sure you want to remove this Sketch. Remember You will loose this sketch Permanently.',
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                      separatorBuilder: (ctx, index) => SizedBox(
                                                        width: 10.w,
                                                      ),
                                                      itemCount: item.instructionPhoto?.length ?? 0,
                                                      shrinkWrap: true,
                                                      addRepaintBoundaries: true,
                                                    ),
                                                  )
                                                : SizedBox.shrink(),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            Row(
                                              children: [
                                                Expanded(
                                                  flex: 1,
                                                  child: Row(
                                                    children: [
                                                      Container(
                                                        padding: EdgeInsets.all(6.w),
                                                        decoration: BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          border: Border.all(
                                                            width: 1.w,
                                                            color: AppColor.pinkButton,
                                                          ),
                                                        ),
                                                        child: Center(
                                                          child: ReusableImage(
                                                            height: 22.w,
                                                            width: 22.w,
                                                            boxFit: BoxFit.contain,
                                                            assetsImageName: PngImages.vedioIcon,
                                                            reusableImageType: ReusableImageType.Assets,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: 10.w,
                                                      ),
                                                      ReusableText(
                                                        text: "Video Notes",
                                                        fontSize: 14.sp,
                                                        fontWeight: FontWeight.w500,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                HookBuilder(builder: (context) {
                                                  var _isLoadingVideo = useState<bool>(false);
                                                  return InkWell(
                                                    onTap: () async {
                                                      if (await _requestPermission(Permission.camera)) {
                                                        if (childState is StylistOrderVoiceNodeUploading &&
                                                            _isNote.value == false &&
                                                            _isVoice.value == false) return;
                                                        _isLoadingVideo.value = true;
                                                        AppCamera().videoPicker(context)?.then((file) async {
                                                          if (file != null) {
                                                            DioClient dio = sl<DioClient>();
                                                            FormData videoBody = FormData();
                                                            videoBody.files.add(MapEntry(
                                                                "adminFabricsImage",
                                                                await MultipartFile.fromFile(file,
                                                                    contentType: MediaType(
                                                                        'video', '${file.split(".").last}'))));

                                                            final imageres = await dio.post(
                                                              ApiUrls.universalImageUpload,
                                                              bodyData: videoBody,
                                                            );
                                                            _isLoadingVideo.value = false;
                                                            _speacialInstruction.value.products!.first
                                                                .specialInstructions![index].instructionNotes!
                                                                .add(imageres.data['Images'][0]['adminFabricsImage'][0]
                                                                    [0]);
                                                            _speacialInstruction.notifyListeners();
                                                          } else {
                                                            _isLoadingVideo.value = false;
                                                          }
                                                        }).catchError((e) {
                                                          _isLoadingVideo.value = false;
                                                          ReusableSnackbar(
                                                                  message: "$e", isError: true, isDefault: false)
                                                              .showSnackMessage();
                                                          debugPrint("Error Recording Video");
                                                        });
                                                      }
                                                    },
                                                    child: Container(
                                                      width: 100.w,
                                                      height: 37.h,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(12.r),
                                                        border: Border.all(
                                                          width: 1.w,
                                                          color: AppColor.pinkButton.withAlpha(87),
                                                        ),
                                                      ),
                                                      alignment: Alignment.center,
                                                      child: _isLoadingVideo.value
                                                          ? ReusableCircularProgress.dotProgressIndicator()
                                                          : ReusableText(
                                                              text: "+ Add New",
                                                              color: AppColor.pinkButton,
                                                              fontSize: 12.sp,
                                                              fontWeight: FontWeight.w400,
                                                            ),
                                                    ),
                                                  );
                                                })
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            item.instructionNotes != null && item.instructionNotes!.isNotEmpty
                                                ? SizedBox(
                                                    height: 130.w,
                                                    child: ListView.separated(
                                                      scrollDirection: Axis.horizontal,
                                                      itemBuilder: (ctx, nIndex) {
                                                        return HookBuilder(builder: (context) {
                                                          var _thumbnail = useState<String>('');
                                                          useEffect(() {
                                                            Future.microtask(() async {
                                                              final _thumbnailFile =
                                                                  await AppThumbnailGenerator().generate(
                                                                item.instructionNotes![nIndex],
                                                                quality: 80,
                                                                position: 1,
                                                              );
                                                              _thumbnail.value = _thumbnailFile ?? '';
                                                              _thumbnail.notifyListeners();
                                                            });
                                                            return null;
                                                          }, [item.instructionNotes![nIndex]]);
                                                          return Container(
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(12.r),
                                                              border: Border.all(
                                                                color: Color(0xffCBCBCB),
                                                              ),
                                                              color: Colors.white,
                                                            ),
                                                            child: Stack(
                                                              children: [
                                                                ReusableImage(
                                                                  reusableImageType: ReusableImageType.File,
                                                                  imagePath: _thumbnail.value,
                                                                  boxFit: BoxFit.cover,
                                                                  height: 130.w,
                                                                  width: 130.w,
                                                                  borderRadius: BorderRadius.circular(
                                                                    12.r,
                                                                  ),
                                                                  gaplessPlayback: true,
                                                                ),
                                                                GestureDetector(
                                                                  onTap: () {
                                                                    displayLargeImage(context,
                                                                        path: item.instructionNotes![nIndex],
                                                                        type: FullScreenType.VIDEO);
                                                                  },
                                                                  child: Container(
                                                                    height: 130.w,
                                                                    width: 130.w,
                                                                    child: Center(
                                                                      child: Icon(
                                                                        Feather.play_circle,
                                                                        size: 48.sp,
                                                                        color: AppColor.white,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Positioned(
                                                                  right: 4.w,
                                                                  top: 4.h,
                                                                  child: ReusableCloseIcon(
                                                                    onTap: () {
                                                                      removeDailog(
                                                                        onYes: () {
                                                                          item.instructionNotes!.removeAt(index);
                                                                          _speacialInstruction.notifyListeners();
                                                                        },
                                                                        title: 'Delete Video',
                                                                        message:
                                                                            'Are you sure you want to remove this Video. Remember You will loose this video Permanently.',
                                                                      );
                                                                    },
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        });
                                                      },
                                                      separatorBuilder: (ctx, index) => SizedBox(
                                                        width: 10.w,
                                                      ),
                                                      itemCount: item.instructionNotes?.length ?? 0,
                                                      shrinkWrap: true,
                                                      addRepaintBoundaries: true,
                                                    ),
                                                  )
                                                : SizedBox.shrink(),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            Row(
                                              children: [
                                                Expanded(
                                                  flex: 1,
                                                  child: Row(
                                                    children: [
                                                      Container(
                                                        padding: EdgeInsets.all(6.w),
                                                        decoration: BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          border: Border.all(
                                                            width: 1.w,
                                                            color: AppColor.pinkButton,
                                                          ),
                                                        ),
                                                        child: Center(
                                                          child: ReusableSvg(
                                                            imageName: 'assets/new_svg/pencil_edit.svg',
                                                            width: 22.w,
                                                            height: 22.w,
                                                            fit: BoxFit.contain,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: 10.w,
                                                      ),
                                                      ReusableText(
                                                        text: "Hand Notes",
                                                        fontSize: 14.sp,
                                                        fontWeight: FontWeight.w500,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    if (childState is StylistOrderVoiceNodeUploading) return;

                                                    showModalBottomSheet(
                                                      context: context,
                                                      isDismissible: false,
                                                      barrierColor: Colors.black.withValues(alpha: 0.7),
                                                      enableDrag: true,
                                                      isScrollControlled: true,
                                                      useRootNavigator: true,
                                                      useSafeArea: true,
                                                      showDragHandle: false,
                                                      builder: (ctx) {
                                                        return HookBuilder(builder: (ctx) {
                                                          var _notes = useState<String>("");

                                                          return Container(
                                                            padding:
                                                                EdgeInsets.only(left: 20.w, right: 20.w, bottom: 20.h),
                                                            height: 600.h,
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              mainAxisSize: MainAxisSize.min,
                                                              children: [
                                                                SizedBox(
                                                                  height: 20.h,
                                                                ),
                                                                Row(
                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                  children: [
                                                                    ReusableText(
                                                                      text: "Hand Notes",
                                                                      fontWeight: FontWeight.w500,
                                                                      fontSize: 20.sp,
                                                                    ),
                                                                    ReusableCloseIcon(
                                                                      onTap: () {
                                                                        context.pop();
                                                                      },
                                                                    )
                                                                  ],
                                                                ),
                                                                SizedBox(
                                                                  height: 10.h,
                                                                ),
                                                                ReusableTextField(
                                                                  maxLine: 6,
                                                                  autofocus: true,
                                                                  hintText: "Add Hand Notes....",
                                                                  onChanged: (value) {
                                                                    _notes.value = value;
                                                                  },
                                                                ),
                                                                SizedBox(
                                                                  height: 25.h,
                                                                ),
                                                                Align(
                                                                  alignment: Alignment.center,
                                                                  child: ReusableButton(
                                                                    hight: 47.h,
                                                                    buttonBackgroundColor: _notes.value.length > 0
                                                                        ? AppColor.pinkButton
                                                                        : Colors.grey,
                                                                    onPressed: () {
                                                                      if (_notes.value.length > 0) {
                                                                        _speacialInstruction
                                                                            .value
                                                                            .products!
                                                                            .first
                                                                            .specialInstructions![index]
                                                                            .instructionHandNotes!
                                                                            .add(_notes.value);
                                                                        _speacialInstruction.notifyListeners();
                                                                        context.pop();
                                                                      }
                                                                    },
                                                                    text: 'Save',
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        });
                                                      },
                                                    );
                                                  },
                                                  child: Container(
                                                    width: 100.w,
                                                    height: 37.h,
                                                    decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(12.r),
                                                        border: Border.all(
                                                          width: 1.w,
                                                          color: AppColor.pinkButton.withAlpha(87),
                                                        )),
                                                    alignment: Alignment.center,
                                                    child: ReusableText(
                                                      text: "+ Add New",
                                                      color: AppColor.pinkButton,
                                                      fontSize: 12.sp,
                                                      fontWeight: FontWeight.w400,
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            item.instructionHandNotes != null && item.instructionHandNotes!.isNotEmpty
                                                ? ListView.separated(
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemBuilder: (ctx, hIndex) {
                                                      return Container(
                                                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                                                        decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(6.r),
                                                          border: Border.all(
                                                            color: Color(0xffCBCBCB),
                                                          ),
                                                          color: Colors.white,
                                                        ),
                                                        child: Column(
                                                          children: [
                                                            Row(
                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                              children: [
                                                                ReusableText(
                                                                  text: 'Note ${hIndex + 1}',
                                                                  fontWeight: FontWeight.w600,
                                                                  fontSize: 12.sp,
                                                                ),
                                                                SizedBox(
                                                                  width: 10.w,
                                                                ),
                                                                ReusableCloseIcon(
                                                                  icon: Feather.trash,
                                                                  onTap: () {
                                                                    removeDailog(
                                                                      onYes: () {
                                                                        item.instructionHandNotes!.removeAt(hIndex);
                                                                        _speacialInstruction.notifyListeners();
                                                                      },
                                                                      title: 'Delete Hand Notes',
                                                                      message:
                                                                          'Are you sure you want to remove this Hand Note. Remember You will loose this sketch Permanently.',
                                                                    );
                                                                  },
                                                                ),
                                                              ],
                                                            ),
                                                            SizedBox(
                                                              height: 2.h,
                                                            ),
                                                            Row(
                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                              children: [
                                                                Expanded(
                                                                  flex: 1,
                                                                  child: ReusableText(
                                                                    text: item.instructionHandNotes![hIndex],
                                                                    maxLines: 6,
                                                                    fontSize: 14.sp,
                                                                    fontWeight: FontWeight.w400,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    },
                                                    separatorBuilder: (ctx, index) => SizedBox(
                                                      height: 10.h,
                                                    ),
                                                    itemCount: item.instructionHandNotes?.length ?? 0,
                                                    shrinkWrap: true,
                                                    addRepaintBoundaries: true,
                                                  )
                                                : SizedBox.shrink(),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            Row(
                                              children: [
                                                Expanded(
                                                  flex: 1,
                                                  child: Row(
                                                    children: [
                                                      Container(
                                                        padding: EdgeInsets.all(8.w),
                                                        decoration: BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          border: Border.all(
                                                            width: 1.w,
                                                            color: AppColor.pinkButton,
                                                          ),
                                                        ),
                                                        child: Center(
                                                          child: ReusableSvg(
                                                            imageName: 'assets/new_svg/micPinkIcon.svg',
                                                            width: 20.w,
                                                            height: 20.w,
                                                            fit: BoxFit.contain,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: 10.w,
                                                      ),
                                                      ReusableText(
                                                        text: "Voice Notes",
                                                        fontSize: 14.sp,
                                                        fontWeight: FontWeight.w500,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                InkWell(
                                                  onTap: () async {
                                                    if (childState is StylistOrderVoiceNodeUploading) return;

                                                    if (await _requestPermission(Permission.microphone)) {
                                                      showModalBottomSheet(
                                                        context: context,
                                                        isDismissible: true,
                                                        barrierColor: Colors.black.withValues(alpha: 0.7),
                                                        enableDrag: true,
                                                        showDragHandle: true,
                                                        builder: (ctx) {
                                                          return HookBuilder(builder: (ctx) {
                                                            var _audio = useState<AudioRecord?>(null);
                                                            var isSaving = useState<bool>(false);
                                                            var isRecording = useState<bool>(false);
                                                            var _audioPlayer = useAudio();
                                                            var isPlaying = useState<bool>(false);
                                                            var _duration = useState<Duration>(Duration.zero);
                                                            var _current = useState<Duration>(Duration.zero);
                                                            Future<void> playRecord() async {
                                                              try {
                                                                if (!isPlaying.value) {
                                                                  _audioPlayer.play();
                                                                  isPlaying.value = true;
                                                                  isPlaying.notifyListeners();
                                                                  try {
                                                                    await _audioPlayer.positionStream.listen((event) {
                                                                      try {
                                                                        _current.value = event;
                                                                        _current.notifyListeners();
                                                                      } catch (e) {
                                                                        debugPrint("Error in changing State $e");
                                                                      }
                                                                    });
                                                                  } catch (e) {
                                                                    debugPrint("Error in Postion Stream $e");
                                                                  }
                                                                  try {
                                                                    await _audioPlayer.playerStateStream
                                                                        .listen((event) {
                                                                      debugPrint("Event ${event}");
                                                                      if (event.processingState ==
                                                                          ProcessingState.completed) {
                                                                        try {
                                                                          _audioPlayer.seek(Duration.zero);
                                                                          _audioPlayer.pause();
                                                                        } catch (e) {
                                                                          debugPrint("Error in Stopping State $e");
                                                                        }

                                                                        try {
                                                                          isPlaying.value = false;
                                                                          _current.value = Duration.zero;
                                                                          _current.notifyListeners();
                                                                          isPlaying.notifyListeners();
                                                                        } catch (e) {
                                                                          debugPrint("Error in changing State $e");
                                                                        }
                                                                      }
                                                                    });
                                                                  } catch (e) {
                                                                    debugPrint("Error in Player State Stream $e");
                                                                  }
                                                                } else {
                                                                  _audioPlayer.pause();
                                                                  isPlaying.value = false;
                                                                  isPlaying.notifyListeners();
                                                                }
                                                              } catch (e) {
                                                                debugPrint("Audio Play Error ${e}");
                                                              }
                                                            }

                                                            // useEffect(() {
                                                            //   return () {
                                                            //     _audioPlayer.dispose();
                                                            //   };
                                                            // });

                                                            return Container(
                                                              padding: EdgeInsets.only(
                                                                  left: 20.w, right: 20.w, bottom: 20.h),
                                                              height: 350.h,
                                                              child: Column(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: [
                                                                  ReusableText(
                                                                    text: "Voice Notes",
                                                                    fontWeight: FontWeight.w500,
                                                                    fontSize: 20.sp,
                                                                  ),
                                                                  SizedBox(
                                                                    height: 45.h,
                                                                  ),
                                                                  _audio.value == null
                                                                      ? Center(
                                                                          child: ModernAudioRecorder(
                                                                            size: 50.sp,
                                                                            showTimer: true,
                                                                            startOnTap: true,
                                                                            onTapStopRecord: (path, time) async {
                                                                              _isVoice.value = true;
                                                                              _isNote.value = false;
                                                                              isSaving.value = true;
                                                                              isSaving.notifyListeners();
                                                                              Dio dio = sl<Dio>();
                                                                              FormData form = FormData();
                                                                              form.files.add(MapEntry(
                                                                                  'adminFabricsImage',
                                                                                  await MultipartFile.fromFile(path)));
                                                                              try {
                                                                                var response = await dio.post(
                                                                                  ApiUrls.universalImageUpload,
                                                                                  data: form,
                                                                                );
                                                                                _audio.value = AudioRecord(
                                                                                  path: response.data['Images'][0]
                                                                                      ['adminFabricsImage'][0][0],
                                                                                  time: time,
                                                                                );
                                                                                _audio.notifyListeners();
                                                                                await _audioPlayer
                                                                                    .setUrl(_audio.value!.path);
                                                                                debugPrint(
                                                                                    "Duration ${_audioPlayer.audioSource}");
                                                                                _duration.value =
                                                                                    await _audioPlayer.duration ??
                                                                                        Duration.zero;
                                                                                _duration.notifyListeners();
                                                                                isSaving.value = false;
                                                                                isSaving.notifyListeners();
                                                                              } catch (e) {
                                                                                debugPrint("Audio Upload Error ${e}");
                                                                              }
                                                                            },
                                                                            onStart: () {
                                                                              isRecording.value = true;
                                                                              isRecording.notifyListeners();
                                                                            },
                                                                          ),
                                                                        )
                                                                      : SizedBox.shrink(),
                                                                  SizedBox(
                                                                    height: _audio.value == null ? 25.h : 0,
                                                                  ),
                                                                  isSaving.value
                                                                      ? Center(
                                                                          child: ReusableCircularProgress
                                                                              .circularProgressIndicator())
                                                                      : SizedBox.shrink(),
                                                                  _audio.value == null
                                                                      ? Align(
                                                                          alignment: Alignment.center,
                                                                          child: ReusableText(
                                                                            text: isRecording.value
                                                                                ? "Tap to Stop Recording.."
                                                                                : "Tap to Record",
                                                                            fontSize: 14.sp,
                                                                            fontWeight: FontWeight.w500,
                                                                          ),
                                                                        )
                                                                      : SizedBox.shrink(),
                                                                  _audio.value != null
                                                                      ? Column(
                                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                                          children: [
                                                                            Container(
                                                                              width: MediaQuery.sizeOf(context).width,
                                                                              child: ReusableText(
                                                                                text: "Recorded Audio",
                                                                                fontFamily: AppFont.poppins,
                                                                                fontWeight: FontWeight.w700,
                                                                                fontSize: 14.sp,
                                                                                color: Colors.black,
                                                                              ),
                                                                            ),
                                                                            ProgressBar(
                                                                              baseBarColor:
                                                                                  Colors.grey.withValues(alpha: 0.5),
                                                                              progressBarColor: AppColor.pinkButton,
                                                                              thumbColor: Colors.transparent,
                                                                              thumbGlowColor: Colors.transparent,
                                                                              timeLabelLocation:
                                                                                  TimeLabelLocation.above,
                                                                              timeLabelTextStyle: TextStyle(
                                                                                  color: AppColor.pinkButton,
                                                                                  fontSize: 12.sp),
                                                                              barHeight: 6.w,
                                                                              progress: _current.value,
                                                                              total: _duration.value,
                                                                            ),
                                                                            SizedBox(
                                                                              height: 10.h,
                                                                            ),
                                                                            Center(
                                                                              child: GestureDetector(
                                                                                onTap: () {
                                                                                  playRecord();
                                                                                },
                                                                                child: Container(
                                                                                  padding: EdgeInsets.all(5),
                                                                                  decoration: BoxDecoration(
                                                                                    shape: BoxShape.circle,
                                                                                    color: Color(0xffFFFFFF),
                                                                                    border: Border.all(
                                                                                        width: 2.w,
                                                                                        color: AppColor.greyBackground),
                                                                                    boxShadow: [
                                                                                      BoxShadow(
                                                                                        color:
                                                                                            Color.fromARGB(10, 0, 0, 0),
                                                                                        blurRadius: 4.r,
                                                                                        spreadRadius: 0,
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                  child: AnimatedSwitcher(
                                                                                    duration:
                                                                                        Duration(milliseconds: 300),
                                                                                    child: isPlaying.value
                                                                                        ? Icon(
                                                                                            Feather.pause_circle,
                                                                                            key: Key('pause_icon_key'),
                                                                                            color: AppColor.pinkButton,
                                                                                            size: 35.sp,
                                                                                          )
                                                                                        : Icon(
                                                                                            Feather.play_circle,
                                                                                            key: Key('play_icon_key'),
                                                                                            color: AppColor.pinkButton,
                                                                                            size: 35.sp,
                                                                                          ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            )
                                                                          ],
                                                                        )
                                                                      : SizedBox.shrink(),
                                                                  SizedBox(
                                                                    height: 25.h,
                                                                  ),
                                                                  _audio.value != null
                                                                      ? Align(
                                                                          alignment: Alignment.center,
                                                                          child: Row(
                                                                            mainAxisAlignment: MainAxisAlignment.center,
                                                                            children: [
                                                                              ReusableButton(
                                                                                hight: 47.h,
                                                                                width: 160.w,
                                                                                buttonBackgroundColor: Colors.white,
                                                                                borderSideColor: AppColor.pinkButton,
                                                                                textColor: AppColor.pinkButton,
                                                                                fontWeight: FontWeight.w400,
                                                                                onPressed: () {
                                                                                  _audio.value = null;
                                                                                  _audio.notifyListeners();
                                                                                },
                                                                                text: 'Record Again',
                                                                                fontSize: 16.sp,
                                                                              ),
                                                                              SizedBox(
                                                                                width: 10.w,
                                                                              ),
                                                                              ReusableButton(
                                                                                hight: 47.h,
                                                                                width: 120.w,
                                                                                fontWeight: FontWeight.w500,
                                                                                onPressed: () {
                                                                                  if (_audio.value != null) {
                                                                                    _speacialInstruction
                                                                                        .value
                                                                                        .products!
                                                                                        .first
                                                                                        .specialInstructions![index]
                                                                                        .instructionVoice!
                                                                                        .add(_audio.value!.path);
                                                                                    _speacialInstruction
                                                                                        .notifyListeners();
                                                                                    context.pop();
                                                                                  }
                                                                                },
                                                                                text: 'Save',
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        )
                                                                      : SizedBox.shrink(),
                                                                ],
                                                              ),
                                                            );
                                                          });
                                                        },
                                                      );
                                                    }
                                                  },
                                                  child: Container(
                                                    width: 100.w,
                                                    height: 37.h,
                                                    decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(12.r),
                                                        border: Border.all(
                                                          width: 1.w,
                                                          color: AppColor.pinkButton.withAlpha(87),
                                                        )),
                                                    alignment: Alignment.center,
                                                    child: ReusableText(
                                                      text: "+ Add New",
                                                      color: AppColor.pinkButton,
                                                      fontSize: 12.sp,
                                                      fontWeight: FontWeight.w400,
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            item.instructionVoice != null && item.instructionVoice!.isNotEmpty
                                                ? ListView.separated(
                                                    physics: NeverScrollableScrollPhysics(),
                                                    itemBuilder: (ctx, vIndex) {
                                                      return HookBuilder(builder: (context) {
                                                        var _audioPlayer = useAudio();
                                                        var isPlaying = useState<bool>(false);
                                                        var _duration = useState<Duration>(Duration.zero);
                                                        var _current = useState<Duration>(Duration.zero);
                                                        Future<void> playRecord() async {
                                                          try {
                                                            if (!isPlaying.value) {
                                                              _audioPlayer.play();
                                                              isPlaying.value = true;
                                                              isPlaying.notifyListeners();
                                                              try {
                                                                await _audioPlayer.positionStream.listen((event) {
                                                                  try {
                                                                    _current.value = event;
                                                                    _current.notifyListeners();
                                                                  } catch (e) {
                                                                    debugPrint("Error in changing State $e");
                                                                  }
                                                                });
                                                              } catch (e) {
                                                                debugPrint("Error in Postion Stream $e");
                                                              }
                                                              try {
                                                                await _audioPlayer.playerStateStream.listen((event) {
                                                                  debugPrint("Event ${event}");
                                                                  if (event.processingState ==
                                                                      ProcessingState.completed) {
                                                                    try {
                                                                      _audioPlayer.seek(Duration.zero);
                                                                      _audioPlayer.pause();
                                                                    } catch (e) {
                                                                      debugPrint("Error in Stopping State $e");
                                                                    }

                                                                    try {
                                                                      isPlaying.value = false;
                                                                      _current.value = Duration.zero;
                                                                      _current.notifyListeners();
                                                                      isPlaying.notifyListeners();
                                                                    } catch (e) {
                                                                      debugPrint("Error in changing State $e");
                                                                    }
                                                                  }
                                                                });
                                                              } catch (e) {
                                                                debugPrint("Error in Player State Stream $e");
                                                              }
                                                            } else {
                                                              _audioPlayer.pause();
                                                              isPlaying.value = false;
                                                              isPlaying.notifyListeners();
                                                            }
                                                          } catch (e) {
                                                            debugPrint("Audio Play Error ${e}");
                                                          }
                                                        }

                                                        useEffect(() {
                                                          Future.microtask(() async {
                                                            await _audioPlayer.setUrl(item.instructionVoice![vIndex]);
                                                            _duration.value =
                                                                await _audioPlayer.duration ?? Duration.zero;
                                                            _duration.notifyListeners();
                                                          });
                                                          return () {
                                                            _audioPlayer.dispose();
                                                          };
                                                        }, [item.instructionVoice![vIndex]]);
                                                        return Container(
                                                            padding:
                                                                EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(6.r),
                                                              border: Border.all(
                                                                color: Color(0xffCBCBCB),
                                                              ),
                                                              color: Colors.white,
                                                            ),
                                                            child: GestureDetector(
                                                              onTap: () {
                                                                displayLargeImage(
                                                                  context,
                                                                  path: item.instructionVoice![vIndex],
                                                                  type: FullScreenType.AUDIO,
                                                                );
                                                              },
                                                              child: Column(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: [
                                                                  Container(
                                                                    width: MediaQuery.sizeOf(context).width,
                                                                    child: Row(
                                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                      children: [
                                                                        Expanded(
                                                                          flex: 1,
                                                                          child: ReusableText(
                                                                            text: "Voice ${vIndex + 1}",
                                                                            fontFamily: AppFont.poppins,
                                                                            fontWeight: FontWeight.w700,
                                                                            fontSize: 14.sp,
                                                                            color: Colors.black,
                                                                          ),
                                                                        ),
                                                                        SizedBox(width: 15.w),
                                                                        ReusableCloseIcon(
                                                                          icon: Feather.trash,
                                                                          onTap: () {
                                                                            removeDailog(
                                                                              onYes: () {
                                                                                item.instructionVoice!.removeAt(vIndex);
                                                                                _speacialInstruction.notifyListeners();
                                                                              },
                                                                              title: 'Delete Voice Note',
                                                                              message:
                                                                                  'Are you sure you want to remove this Voice Note. Remember You will loose this sketch Permanently.',
                                                                            );
                                                                          },
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  SizedBox(
                                                                    height: 10.h,
                                                                  ),
                                                                  Row(
                                                                    children: [
                                                                      Expanded(
                                                                        flex: 1,
                                                                        child: ProgressBar(
                                                                          baseBarColor:
                                                                              Colors.grey.withValues(alpha: 0.5),
                                                                          progressBarColor: AppColor.pinkButton,
                                                                          thumbColor: Colors.transparent,
                                                                          timeLabelLocation: TimeLabelLocation.below,
                                                                          timeLabelTextStyle: TextStyle(
                                                                              color: AppColor.pinkButton,
                                                                              fontSize: 10.sp),
                                                                          barHeight: 6.w,
                                                                          progress: _current.value,
                                                                          total: _duration.value,
                                                                        ),
                                                                      ),
                                                                      SizedBox(width: 10.w),
                                                                      GestureDetector(
                                                                        onTap: () {
                                                                          playRecord();
                                                                        },
                                                                        child: Container(
                                                                          decoration: BoxDecoration(
                                                                            color: Color(0xffFFFFFF),
                                                                            boxShadow: [
                                                                              BoxShadow(
                                                                                color: Color.fromARGB(10, 0, 0, 0),
                                                                                blurRadius: 4,
                                                                                spreadRadius: 0,
                                                                              ),
                                                                            ],
                                                                            borderRadius:
                                                                                BorderRadiusDirectional.circular(100.w),
                                                                          ),
                                                                          child: AnimatedSwitcher(
                                                                            duration: Duration(milliseconds: 300),
                                                                            child: isPlaying.value
                                                                                ? Icon(
                                                                                    Feather.pause_circle,
                                                                                    size: 24.sp,
                                                                                    key: Key('pause_icon_key'),
                                                                                    color: AppColor.pinkButton,
                                                                                  )
                                                                                : Icon(
                                                                                    Feather.play_circle,
                                                                                    size: 24.sp,
                                                                                    key: Key('play_icon_key'),
                                                                                    color: AppColor.pinkButton,
                                                                                  ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ],
                                                              ),
                                                            ));
                                                      });
                                                    },
                                                    separatorBuilder: (ctx, index) => SizedBox(
                                                      height: 10.h,
                                                    ),
                                                    itemCount: item.instructionVoice?.length ?? 0,
                                                    shrinkWrap: true,
                                                    addRepaintBoundaries: true,
                                                  )
                                                : SizedBox.shrink(),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                });
                              },
                            )
                          : SizedBox.shrink(),
                      SizedBox(
                        height: 20.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ReusableButton(
                            onPressed: () {
                              if (_speacialInstruction.value.products != null &&
                                  _speacialInstruction.value.products!.isNotEmpty &&
                                  _speacialInstruction.value.products!.first.specialInstructions!.any((e) =>
                                      e.instructionHandNotes!.isNotEmpty ||
                                      e.instructionVoice!.isNotEmpty ||
                                      e.instructionPhoto!.isNotEmpty ||
                                      e.instructionNotes!.isNotEmpty)) {
                                addNewTask();
                              }
                            },
                            text: "+ Add Instruction",
                            loadingColorRightDot: AppColor.pinkButton,
                            loadingColorLeftDot: AppColor.pinkButton,
                            buttonBackgroundColor: Colors.white,
                            borderSideColor: AppColor.pinkButton,
                            textColor: AppColor.pinkText,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w400,
                            isLoading: state is StylistProductInstructionAddingState || state is StylistAlterationSpecialInstructionAddingState,
                            hight: 47.h,
                            width: 180.w,
                          ),
                          SizedBox(
                            width: 20.w,
                          ),
                          ReusableButton(
                            onPressed: () {
                              _saveInstructions();
                            },
                            text: "Save",
                            loadingColorRightDot: AppColor.white,
                            loadingColorLeftDot: AppColor.white,
                            isLoading: state is StylistProductInstructionAddingState || state is StylistAlterationSpecialInstructionAddingState,
                            hight: 47.h,
                            width: 120.w,
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 40.h,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ));
        },
      ),
    );
  }
}

class AudioRecord {
  final String path;
  final String time;

  AudioRecord({required this.path, required this.time});
}
