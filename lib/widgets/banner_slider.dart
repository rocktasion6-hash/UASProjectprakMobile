import 'dart:async';
import 'package:flutter/material.dart';

class BannerSlider extends StatefulWidget {
  final List<String> images;

  const BannerSlider({super.key, required this.images});

  @override
  _BannerSliderState createState() => _BannerSliderState();
}

class _BannerSliderState extends State<BannerSlider> {
  final PageController _pageController = PageController();
  int currentPage = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startAutoSlide();
  }

  void startAutoSlide() {
    timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (currentPage < widget.images.length - 1) {
        currentPage++;
      } else {
        currentPage = 0;
      }

      if (_pageController.hasClients) { // Tambahkan pengecekan ini agar aman
        _pageController.animateToPage(
          currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeIn,
        );
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
  
    return PageView.builder(
      controller: _pageController,
      itemCount: widget.images.length,
      onPageChanged: (index) {
        currentPage = index; // Update index saat user geser manual
      },
      itemBuilder: (context, index) {
        return Image.asset(
          widget.images[index],
          // BoxFit.cover memastikan gambar memenuhi area tanpa gepeng
          fit: BoxFit.cover, 
          width: double.infinity,
        );
      },
    );
  }
}