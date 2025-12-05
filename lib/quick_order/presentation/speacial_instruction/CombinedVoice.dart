class CombinedVoice {
  final String path;
  final bool isLocal;
  final int? localDbId;

  CombinedVoice({
    required this.path,
    required this.isLocal,
    this.localDbId,
  });
}
