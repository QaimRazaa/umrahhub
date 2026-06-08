import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class AppCarousel extends StatefulWidget {
  final List<String> images;
  final double? height;

  const AppCarousel({super.key, required this.images, this.height});

  @override
  State<AppCarousel> createState() => _AppCarouselState();
}

class _AppCarouselState extends State<AppCarousel> {
  final PageController _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height ?? AppSizes.height(45),
      child: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: widget.images.length,
            itemBuilder: (context, index) => Image.asset(
              widget.images[index],
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
          // Dot indicator
          Positioned(
            bottom: AppSizes.height(2),
            left: 0,
            right: 0,
            child: Center(
              child: SmoothPageIndicator(
                controller: _controller,
                count: widget.images.length,
                effect: WormEffect(
                  dotWidth: AppSizes.width(2),
                  dotHeight: AppSizes.width(2),
                  activeDotColor: AppColors.white,
                  dotColor: AppColors.white.withAlpha(100),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
