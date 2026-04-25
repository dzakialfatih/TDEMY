import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class CertificateScreen extends StatelessWidget {
  final int certificateId;

  const CertificateScreen({Key? key, required this.certificateId}) : super(key: key);

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.bgPage,
    appBar: AppBar(title: const Text('Certificate')),
    body: Center(child: Text('Certificate ID: $certificateId')),
  );
}
