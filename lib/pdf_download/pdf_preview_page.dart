import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:lovoj/quick_order/bloc/quick_order_bloc.dart';
import 'package:lovoj/quick_order/bloc/quick_order_event.dart';
import 'package:lovoj/quick_order/bloc/quick_order_state.dart';
import 'package:open_file/open_file.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

class PDFPreviewPage extends HookWidget {
  final String orderNumber;

  const PDFPreviewPage({
    Key? key,
    required this.orderNumber,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final pdfPath = useState<String?>(null);
    final isDownloaded = useState(false);

    useEffect(() {
      context.read<QuickOrderBloc>().add(
            QuickOrderFetchPdfEvent(orderNumber: orderNumber),
          );
      return null;
    }, []);

    Future<void> downloadPDFLocally() async {
      if (pdfPath.value == null) {
        debugPrint('PDF path is null');
        return;
      }
      try {
        final sourceFile = File(pdfPath.value!);
        if (!await sourceFile.exists()) {
          throw Exception("Source PDF file not found");
        }

        final bytes = await sourceFile.readAsBytes();
        if (bytes.isEmpty) {
          throw Exception("Source PDF file is empty");
        }

        final saveDir = await _getSaveDirectory();
        final fileName =
            'Lovoj_Invoice_${orderNumber.replaceAll('/', '_')}_${DateTime.now().millisecondsSinceEpoch}.pdf';
        final savePath = path.join(saveDir.path, fileName);

        final parentDir = Directory(path.dirname(savePath));
        if (!await parentDir.exists()) {
          await parentDir.create(recursive: true);
        }

        final savedFile = File(savePath);
        await savedFile.writeAsBytes(bytes, flush: true);

        if (!await savedFile.exists()) {
          throw Exception("File was not saved successfully");
        }

        isDownloaded.value = true;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('PDF saved successfully')),
        );

        try {
          final result = await OpenFile.open(savePath);
          if (result.type != ResultType.done) {
            throw Exception(result.message);
          }
        } catch (_) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('File saved but could not be opened automatically')),
          );
        }
      } catch (e, stackTrace) {
        debugPrint('Error saving PDF: $e');
        debugPrint('Stack trace: $stackTrace');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save PDF. Please try again.')),
        );
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('PDF Preview'),
        actions: [
          if (pdfPath.value != null)
            IconButton(
              icon: Icon(Icons.download),
              onPressed: downloadPDFLocally,
            ),
        ],
      ),
      body: BlocConsumer<QuickOrderBloc, QuickOrderState>(
        listener: (context, state) {
          if (state is QuickOrderPdfSuccessState) {
            pdfPath.value = state.pdfPath;
          } else if (state is QuickOrderPdfErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          if (state is QuickOrderPdfLoadingState) {
            return Center(child: CircularProgressIndicator());
          } else if (state is QuickOrderPdfSuccessState && pdfPath.value != null) {
            return PDFView(
              filePath: pdfPath.value!,
              enableSwipe: true,
              swipeHorizontal: true,
              autoSpacing: true,
              pageFling: true,
              onError: (error) => print(error.toString()),
              onPageError: (page, error) => print('$page: ${error.toString()}'),
            );
          } else if (state is QuickOrderPdfErrorState) {
            return Center(child: Text('Failed to load PDF'));
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  Future<Directory> _getSaveDirectory() async {
    if (Platform.isAndroid) {
      try {
        final appDir = await getExternalStorageDirectory();
        if (appDir != null) {
          final downloadsDir = Directory(path.join(appDir.path, 'Downloads'));
          if (!await downloadsDir.exists()) {
            await downloadsDir.create(recursive: true);
          }
          return downloadsDir;
        }
        throw Exception('Could not access external storage directory');
      } catch (_) {
        final appDirFallback = await getApplicationDocumentsDirectory();
        final downloadsDir = Directory(path.join(appDirFallback.path, 'Downloads'));
        if (!await downloadsDir.exists()) {
          await downloadsDir.create(recursive: true);
        }
        return downloadsDir;
      }
    } else {
      final appDir = await getApplicationDocumentsDirectory();
      final downloadsDir = Directory(path.join(appDir.path, 'Downloads'));
      if (!await downloadsDir.exists()) {
        await downloadsDir.create(recursive: true);
      }
      return downloadsDir;
    }
  }
}
