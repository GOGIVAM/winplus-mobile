import 'dart:io';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../l10n/l10n.dart';
import '../theme/win_theme.dart';
import '../theme/win_typography.dart';
import 'win_screen.dart';

/// Affiche un PDF servi par un lien présigné (certificat, pièce jointe d'une
/// leçon). Jamais utilisé pour les épreuves ni les livres du catalogue, qui
/// passent par la visionneuse sécurisée (DocumentViewerScreen).
class RemotePdfScreen extends StatefulWidget {
  final String title;
  final String url;

  /// Message en cas d'échec du chargement (par défaut : document générique).
  final String? errorText;

  /// Chargement par l'API authentifiée (bulletin de notes…) à la place du lien
  /// présigné : `url` sert alors seulement de nom de source.
  final Future<Uint8List> Function()? loader;

  /// Nom du fichier partagé ; nul = pas de bouton de partage.
  final String? shareName;
  const RemotePdfScreen({
    super.key,
    required this.title,
    required this.url,
    this.errorText,
    this.loader,
    this.shareName,
  });

  @override
  State<RemotePdfScreen> createState() => _RemotePdfScreenState();
}

class _RemotePdfScreenState extends State<RemotePdfScreen> {
  Uint8List? _bytes;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final Uint8List bytes;
      if (widget.loader != null) {
        bytes = await widget.loader!();
      } else {
        // Lien présigné S3 : requête sans en-tête d'authentification.
        final res = await Dio().get<List<int>>(widget.url,
            options: Options(responseType: ResponseType.bytes));
        bytes = Uint8List.fromList(res.data ?? const []);
      }
      if (!mounted) return;
      setState(() => _bytes = bytes);
    } catch (_) {
      if (mounted) setState(() => _error = widget.errorText ?? L10n.current.studentPdfLoadError);
    }
  }

  Future<void> _share() async {
    final bytes = _bytes;
    final name = widget.shareName;
    if (bytes == null || name == null) return;
    final dir = await getTemporaryDirectory();
    final f = File('${dir.path}/$name');
    await f.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(ShareParams(files: [XFile(f.path)], subject: widget.title));
  }

  @override
  Widget build(BuildContext context) {
    final s = WinTheme.of(context);
    return Scaffold(
      backgroundColor: s.bg,
      appBar: AppBar(
        backgroundColor: s.bg,
        elevation: 0,
        foregroundColor: s.onStrong,
        title: Text(widget.title),
        actions: [
          if (widget.shareName != null && _bytes != null)
            IconButton(
              tooltip: L10n.current.pdfShare,
              icon: const Icon(PhosphorIconsRegular.shareNetwork),
              onPressed: _share,
            ),
        ],
      ),
      body: _error != null
          ? Center(
              child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(_error!,
                  textAlign: TextAlign.center, style: WinType.bodyM(s.onMuted)),
            ))
          : _bytes == null
              ? const WinLoading()
              : PdfViewer.data(_bytes!,
                  sourceName:
                      'winplus-pdf-${widget.url.hashCode}-${DateTime.now().microsecondsSinceEpoch}',
                  params: PdfViewerParams(backgroundColor: s.bg)),
    );
  }
}
