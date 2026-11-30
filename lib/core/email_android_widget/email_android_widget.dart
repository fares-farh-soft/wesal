import 'package:url_launcher/url_launcher.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';

void makeEmail() async {
  final Uri emailUri = Uri(scheme: 'mailto', path: "DD");
  await launchUrl(emailUri, mode: LaunchMode.externalApplication);
}
