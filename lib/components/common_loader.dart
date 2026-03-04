import 'package:oncash_partner/utils/common_import.dart';

class AppCommonLoader extends StatelessWidget {
  final double loaderSize;
  final Color loaderColor;
  const AppCommonLoader({super.key, required this.loaderSize, required this.loaderColor});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: LoadingAnimationWidget.inkDrop(
        color: loaderColor,
        size: loaderSize,
      ),
    );
  }
}
