import 'package:oncash_partner/utils/common_import.dart';

class CustomNetworkImage extends StatelessWidget {
  const CustomNetworkImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = 0.0,
    this.placeholder,
    this.brokenImageWidget,
    this.loadingColor,
    this.backgroundColor = Colors.transparent,
  });

  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double borderRadius;
  final Widget? placeholder;
  final Widget? brokenImageWidget;
  final Color? loadingColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: width,
        height: height,
        color: backgroundColor,
        child: Image.network(
          imageUrl,
          fit: fit,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) {
              return AnimatedOpacity(
                opacity: 1.0,
                duration: const Duration(milliseconds: 300),
                child: child,
              );
            }
            return placeholder ??
                Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                        : null,
                    strokeWidth: 2.5,
                    color: loadingColor ?? Theme.of(context).primaryColor,
                  ),
                );
          },
          errorBuilder: (context, error, stackTrace) {
            bool isLoadFailed = error is NetworkImageLoadException &&
                error.statusCode == 404;

            bool isNoInternetOrTimeout = error is SocketException ||
                error is TimeoutException ||
                (error is NetworkImageLoadException &&
                    (error.statusCode >= 500 || error.statusCode == 0));

            if (isLoadFailed || isNoInternetOrTimeout) {
              return brokenImageWidget ??
                  Center(
                    child:  Image.asset("assets/images/broken_img.jpg",height: 50,),
                  );
            }
            return placeholder ??
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset("assets/images/broken_img.jpg",height: 50,),
                      const SizedBox(height: 8),
                      Text(
                        'Failed to load',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                );
          },
        ),
      ),
    );
  }
}