import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import '../Buttons/Buttons.dart';
import '../Colors/Colors.dart';
import '../Fonts/Fonts.dart';
import '../Responsive/Responsive.dart';

class LocalImage extends StatefulWidget {
  final String localImagePath;
  final double widthImage;
  final double heightImage;

  const LocalImage(
      {super.key,
      required this.localImagePath,
      required this.widthImage,
      required this.heightImage});

  @override
  State<LocalImage> createState() => _LocalImageState();
}

class _LocalImageState extends State<LocalImage> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image(
        image: AssetImage("images/${widget.localImagePath}"),
        width: screenWidth(context) * widget.widthImage,
        height: screenHeight(context) * widget.heightImage,
        fit: BoxFit.contain,
      ),
    );
  }
}

class LocalImageIcon extends StatefulWidget {
  final String localImageIconPath;
  final double widthImage;
  final double heightImage;
  final Color? colorIcon;

  const LocalImageIcon(
      {super.key,
      required this.localImageIconPath,
      this.colorIcon = blueColor,
      required this.widthImage,
      required this.heightImage});

  @override
  State<LocalImageIcon> createState() => _LocalImageIconState();
}

class _LocalImageIconState extends State<LocalImageIcon> {
  @override
  Widget build(BuildContext context) {
    return Image(
      image: AssetImage("images/${widget.localImageIconPath}"),
      width: screenWidth(context) * widget.widthImage,
      height: screenHeight(context) * widget.heightImage,
      fit: BoxFit.contain,
      color: widget.colorIcon,
    );
  }
}

class ImageFromNetwork extends StatefulWidget {
  final String networkImageUrl;
  final double widthImage;
  final double heightImage;
  final BoxFit fit;
  // final double spinKitSize;
  final bool useRelativeSize;

  const ImageFromNetwork({
    super.key,
    required this.networkImageUrl,
    required this.widthImage,
    required this.heightImage,
    // required this.spinKitSize,
    this.fit = BoxFit.contain,
    this.useRelativeSize = true,
  });

  @override
  State<ImageFromNetwork> createState() => _ImageFromNetworkState();
}

class _ImageFromNetworkState extends State<ImageFromNetwork> {
  @override
  Widget build(BuildContext context) {
    double finalWidth = widget.useRelativeSize
        ? screenWidth(context) * widget.widthImage
        : widget.widthImage;

    double finalHeight = widget.useRelativeSize
        ? screenHeight(context) * widget.heightImage
        : widget.heightImage;

    return CachedNetworkImage(
      width: finalWidth,
      height: finalHeight,
      imageUrl: widget.networkImageUrl,
      fit: widget.fit,
      placeholder: (context, url) => Shimmer.fromColors(
        baseColor: blueColor.withOpacity(0.3),
        highlightColor: blueColor.withOpacity(0.1),
        child: Container(
          width: finalWidth,
          height: finalHeight,
          color: blueColor,
        ),
      ),
      errorWidget: (context, url, error) => const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: blueColor,
          ),
          // SpinKitRing(
          //   color: blueColor,
          //   // size: widget.spinKitSize,
          //   lineWidth: 3,
          // ),
          // SizedBox(height: 25),
          // Text(
          //   "Loading...",
          //   style: verySmallWhiteColor,
          //   textAlign: TextAlign.center,
          //   overflow: TextOverflow.ellipsis,
          // ),
        ],
      ),
    );
  }
}

// class LocalSvgImage extends StatefulWidget {
//   final String localSvgImage;
//   final double widthImage;
//   final double heightImage;
//   final Color? colorImage;
//
//   const LocalSvgImage(
//       {super.key,
//         required this.localSvgImage,
//         required this.widthImage,
//         required this.heightImage, this.colorImage});
//
//   @override
//   State<LocalSvgImage> createState() => _LocalSvgImageState();
// }
//
// class _LocalSvgImageState extends State<LocalSvgImage> {
//   @override
//   Widget build(BuildContext context) {
//     return SvgPicture.asset(
//       "images/${widget.localSvgImage}",
//       width: Get.width * widget.widthImage,
//       height: Get.height * widget.heightImage,
//       fit: BoxFit.contain,
//       color: widget.colorImage,
//     );
//   }
// }

class LoadingLottieImage extends StatefulWidget {
  final double heightAnimation;
  final double widthAnimation;

  const LoadingLottieImage(
      {super.key, this.heightAnimation = 0.25, this.widthAnimation = 0.5});

  @override
  State<LoadingLottieImage> createState() => _LoadingLottieImageState();
}

class _LoadingLottieImageState extends State<LoadingLottieImage> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Lottie.asset(
        "lottie/loading.json",
        height: screenHeight(context) * widget.heightAnimation,
        width: screenWidth(context) * widget.widthAnimation,
        fit: BoxFit.contain,
      ),
    );
  }
}

class EmptyLottieImage extends StatefulWidget {
  final double heightAnimation;
  final double widthAnimation;
  final String textEmptyLottieImage;

  const EmptyLottieImage(
      {super.key,
      this.heightAnimation = 0.25,
      this.widthAnimation = 0.5,
      required this.textEmptyLottieImage});

  @override
  State<EmptyLottieImage> createState() => _EmptyLottieImageState();
}

class _EmptyLottieImageState extends State<EmptyLottieImage> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Lottie.asset(
              "lottie/empty.json",
              height: screenHeight(context) * widget.heightAnimation,
              width: screenWidth(context) * widget.widthAnimation,
              fit: BoxFit.contain,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Text(widget.textEmptyLottieImage,
                textAlign: TextAlign.center, style: smallBlackColor),
          ),
        ],
      ),
    );
  }
}

class NoInternetLottieImage extends StatefulWidget {
  final double heightAnimation;
  final double widthAnimation;
  final void Function()? onClick;

  const NoInternetLottieImage(
      {super.key,
      this.heightAnimation = 0.18,
      this.widthAnimation = 0.5,
      this.onClick});

  @override
  State<NoInternetLottieImage> createState() => _NoInternetLottieImageState();
}

class _NoInternetLottieImageState extends State<NoInternetLottieImage> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Lottie.asset(
              "lottie/no_internet.json",
              height: screenHeight(context) * widget.heightAnimation,
              width: screenWidth(context) * widget.widthAnimation,
              fit: BoxFit.contain,
            ),
          ),
          Text(
            "No_Internet".tr(),
            textAlign: TextAlign.center,
            style: verySmallBlackColor,
          ),
          const SizedBox(
            height: 30,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 40, right: 40),
            child: MainButton(
              nameButton: "reloading".tr(),
              onClick: widget.onClick,
            ),
          ),
        ],
      ),
    );
  }
}

class ServerLottieImage extends StatefulWidget {
  final double heightAnimation;
  final double widthAnimation;
  final void Function()? onClick;

  const ServerLottieImage(
      {super.key,
      this.heightAnimation = 0.25,
      this.widthAnimation = 0.5,
      this.onClick});

  @override
  State<ServerLottieImage> createState() => _ServerLottieImageState();
}

class _ServerLottieImageState extends State<ServerLottieImage> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Lottie.asset(
            "lottie/server.json",
            height: screenHeight(context) * widget.heightAnimation,
            width: screenWidth(context) * widget.widthAnimation,
            fit: BoxFit.contain,
          ),
        ),
        const Text(
          "Error connecting to server",
          textAlign: TextAlign.center,
          style: verySmallBlackColor,
        ),
        const SizedBox(
          height: 40,
        ),
        MainButton(
          nameButton: "Reload",
          onClick: widget.onClick,
        ),
      ],
    );
  }
}
