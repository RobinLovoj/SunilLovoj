import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_font_icons/flutter_font_icons.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lovoj/app/aap_widgets/reusable_text/reusable_text.dart';
import 'package:lovoj/app/reusable_close/reusable_close_icon.dart';
import 'package:lovoj/app/service_locator/service_locator.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:lovoj/quick_order/model/speacial_instruction/add_Instruction.dart';
import 'package:lovoj/quick_order/presentation/speacial_instruction/special_instruction_page.dart';
import 'package:lovoj/quick_order/widget/special_instruction/spl_inst_hand_note.dart';
import 'package:lovoj/quick_order/widget/special_instruction/spl_inst_sketch_camera.dart';
import 'package:lovoj/quick_order/widget/special_instruction/spl_inst_video_note.dart';
import 'package:lovoj/quick_order/widget/special_instruction/spl_inst_voice_note.dart';

class SpecialInstructionCard extends HookWidget {
  final SpecialInstruction item;
  final int currentIndex;
  final bool isInstructionPresent;
  final Function(String value) onVoiceSaved;
  final Function(String value) onPhotoSaved;
  final Function(String value) onVideoSaved;
  final Function(String value) onHandNoteSaved;
  final VoidCallback onRemove;
  final OnRemoveInstructionItem onRemoveInstructionItem;
  const SpecialInstructionCard({
    super.key,
    required this.item,
    this.isInstructionPresent = false,
    required this.currentIndex,
    required this.onPhotoSaved,
    required this.onVoiceSaved,
    required this.onVideoSaved,
    required this.onHandNoteSaved,
    required this.onRemove,
    required this.onRemoveInstructionItem,
  });

  @override
  Widget build(BuildContext context) {
    var _isVoice = useState<bool>(false);
    var _isNote = useState<bool>(false);
    final _bloc = useMemoized(() => sl<QuickOrderBloc>());

    return BlocConsumer<QuickOrderBloc, QuickOrderState>(
      bloc: _bloc,
      listener: (context, childState) {
        if (childState is QuickOrderVoiceNodeUploadState && childState.imageUrl.isNotEmpty) {
          if (_isVoice.value) {
            onVoiceSaved.call(childState.imageUrl);
          } else if (_isNote.value) {
            onPhotoSaved.call(childState.imageUrl);
          } else {
            onPhotoSaved.call(childState.imageUrl);
          }
        }
      },
      builder: (context, state) {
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
                    text: "Instruction ${currentIndex + 1}",
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  isInstructionPresent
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
                                    onPressed: onRemove,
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
              SplInstSketchCametaWidget(
                bloc: _bloc,
                instructionPhoto: item.instructionPhoto ?? [],
                isNote: _isNote,
                isVoice: _isVoice,
                onRemoveInstructionItem: onRemoveInstructionItem,
              ),
              SizedBox(
                height: 10.h,
              ),
              SplInstVideoNoteWidget(
                bloc: _bloc,
                instructionVideos: item.instructionNotes ?? [],
                isNote: _isNote,
                isVoice: _isVoice,
                onRemoveInstructionItem: onRemoveInstructionItem,
                onVideoAPiFinished: onVideoSaved,
              ),
              SizedBox(
                height: 10.h,
              ),
              SplInstHandNoteWidget(
                bloc: _bloc,
                instructionHandNotes: item.instructionHandNotes ?? [],
                isNote: _isNote,
                isVoice: _isVoice,
                onRemoveInstructionItem: onRemoveInstructionItem,
                onHandNoteSaved: onHandNoteSaved,
              ),
              SizedBox(
                height: 10.h,
              ),
              SplInstVoiceNoteWidget(
                bloc: _bloc,
                instructionVoices: item.instructionVoice ?? [],
                isNote: _isNote,
                isVoice: _isVoice,
                onRemoveInstructionItem: onRemoveInstructionItem,
                onVoiceSaved: onVoiceSaved,
              ),
            ],
          ),
        );
      },
    );
  }
}
