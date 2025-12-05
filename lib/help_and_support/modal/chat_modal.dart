import 'dart:convert';

class FabricModuleChatModal {
  String? message;
  SessionState? sessionState;

  FabricModuleChatModal({
    this.message,
    this.sessionState,
  });

  factory FabricModuleChatModal.fromRawJson(String str) =>
      FabricModuleChatModal.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FabricModuleChatModal.fromJson(Map<String, dynamic> json) =>
      FabricModuleChatModal(
        message: json["message"],
        sessionState: json["sessionState"] == null
            ? null
            : SessionState.fromJson(json["sessionState"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "sessionState": sessionState?.toJson(),
      };
}

class SessionState {
  DialogAction? dialogAction;
  String? originatingRequestId;
  SessionAttributes? sessionAttributes;

  SessionState({
    this.dialogAction,
    this.originatingRequestId,
    this.sessionAttributes,
  });

  factory SessionState.fromRawJson(String str) =>
      SessionState.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SessionState.fromJson(Map<String, dynamic> json) => SessionState(
        dialogAction: json["dialogAction"] == null
            ? null
            : DialogAction.fromJson(json["dialogAction"]),
        originatingRequestId: json["originatingRequestId"],
        sessionAttributes: json["sessionAttributes"] == null
            ? null
            : SessionAttributes.fromJson(json["sessionAttributes"]),
      );

  Map<String, dynamic> toJson() => {
        "dialogAction": dialogAction?.toJson(),
        "originatingRequestId": originatingRequestId,
        "sessionAttributes": sessionAttributes?.toJson(),
      };
}

class DialogAction {
  String? type;

  DialogAction({
    this.type,
  });

  factory DialogAction.fromRawJson(String str) =>
      DialogAction.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DialogAction.fromJson(Map<String, dynamic> json) => DialogAction(
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
        "type": type,
      };
}

class SessionAttributes {
  String? previousDialogActionType;
  String? previousIntent;
  String? previousMessage;

  SessionAttributes({
    this.previousDialogActionType,
    this.previousIntent,
    this.previousMessage,
  });

  factory SessionAttributes.fromRawJson(String str) =>
      SessionAttributes.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SessionAttributes.fromJson(Map<String, dynamic> json) =>
      SessionAttributes(
        previousDialogActionType: json["previous_dialog_action_type"],
        previousIntent: json["previous_intent"],
        previousMessage: json["previous_message"],
      );

  Map<String, dynamic> toJson() => {
        "previous_dialog_action_type": previousDialogActionType,
        "previous_intent": previousIntent,
        "previous_message": previousMessage,
      };
}
