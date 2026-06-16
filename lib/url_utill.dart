import 'package:url_launcher/url_launcher.dart';

class UrlUtil {
  Future<void> open(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) {
      throw 'Invalid URL: $url';
    }

    if (!await canLaunchUrl(uri)) {
      throw 'Could not launch $url';
    }

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }
}
