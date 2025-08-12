import 'package:flutter/material.dart';
import '../Colors/Colors.dart';
import '../Fonts/Fonts.dart';
import '../Responsive/Responsive.dart';
import 'Drop_Down_Data.dart';
import 'Drop_Down_Manager.dart';

class CustomDropdownTextFormField extends StatefulWidget {
  final String hintText;
  final TextEditingController myController;
  final List<DropdownData> items;
  final String? Function(String?)? validator;

  final String? Function(String?) onChanged;
  final String? prefixImage;

  const CustomDropdownTextFormField({
    super.key,
    required this.hintText,
    required this.myController,
    required this.items,
    this.validator,
    required this.onChanged,
    this.prefixImage,
  });

  @override
  State<CustomDropdownTextFormField> createState() =>
      _CustomDropdownTextFormFieldState();
}

class _CustomDropdownTextFormFieldState
    extends State<CustomDropdownTextFormField> {
  late final ScrollController _scrollController;
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  final GlobalKey _fieldKey = GlobalKey();
  late FocusNode _focusNode;
  bool isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _scrollController = ScrollController();
    _focusNode.addListener(() {
      setState(() {
        isFocused = _focusNode.hasFocus;
      });
    });
  }

  void _toggleDropdown() {
    if (_overlayEntry == null) {
      _showDropdown();
    } else {
      _removeDropdown();
    }
  }

  void _showDropdown() {
    final RenderBox renderBox =
        _fieldKey.currentContext!.findRenderObject() as RenderBox;
    final Offset offset = renderBox.localToGlobal(Offset.zero);
    final Size size = renderBox.size;
    double itemHeight = 48.0;
    int itemCount = widget.items.length;

    int maxVisibleItems = 6;
    bool needScroll = itemCount > maxVisibleItems;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        left: offset.dx,
        width: size.width,
        top: offset.dy -
            (itemHeight *
                (itemCount < maxVisibleItems ? itemCount : maxVisibleItems)) -
            5,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          targetAnchor: Alignment.topCenter,
          followerAnchor: Alignment.topCenter,
          offset: const Offset(0.0, 35),
          child: Material(
            color: whiteColor,
            elevation: 4,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: blueColor, width: 1.5),
              ),
              constraints: BoxConstraints(
                maxHeight:
                    itemHeight * (needScroll ? maxVisibleItems : itemCount),
              ),
              child: Scrollbar(
                radius: const Radius.circular(20),
                thickness: 4,
                interactive: true,
                trackVisibility: true,
                thumbVisibility: true,
                scrollbarOrientation: ScrollbarOrientation.right,
                controller: _scrollController,
                child: ListView.separated(
                  controller: _scrollController,
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: needScroll
                      ? const ScrollPhysics()
                      : const NeverScrollableScrollPhysics(),
                  itemCount: itemCount,
                  itemBuilder: (context, index) {
                    final item = widget.items[index];
                    return ListTile(
                      dense: true,
                      title: Text(
                        item.label,
                        style: verySmallBlackColor,
                        textAlign: TextAlign.center,
                      ),
                      onTap: () {
                        widget.myController.text = item.label;
                        widget.onChanged(item.value);
                        _removeDropdown();
                      },
                    );
                  },
                  separatorBuilder: (context, index) => const Divider(
                    color: blueColor,
                    height: 1,
                    thickness: 1.5,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    DropdownManager().show(context, _overlayEntry!);
  }

  void _removeDropdown() {
    DropdownManager().remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _scrollController.dispose();
    _removeDropdown();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
          _toggleDropdown();
        },
        child: AbsorbPointer(
          child: Column(
            children: [
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    widget.hintText,
                    style: smallBlackColor,
                  ),
                ],
              ),
              const SizedBox(
                height: 8,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 5, right: 5),
                child: SizedBox(
                  key: _fieldKey,
                  width: double.infinity,
                  child: TextFormField(
                    validator: widget.validator,
                    controller: widget.myController,
                    focusNode: _focusNode,
                    style: smallBlackColor,
                    cursorColor: blueColor,
                    cursorOpacityAnimates: true,
                    decoration: InputDecoration(
                      hintText: widget.hintText,
                      hintStyle:
                          isFocused ? verySmallBlueColor : verySmallBlackColor,
                      prefixIcon: widget.prefixImage != null
                          ? Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Image(
                                image:
                                    AssetImage("images/${widget.prefixImage}"),
                                color: isFocused ? blueColor : blackColor,
                                height: screenHeight(context) * 0.001,
                                width: screenWidth(context) * 0.01,
                                fit: BoxFit.contain,
                              ),
                            )
                          : null,
                      suffixIcon: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Image(
                          image: const AssetImage("images/down-arrow.png"),
                          color: isFocused ? blueColor : blackColor,
                          height: screenHeight(context) * 0.001,
                          width: screenWidth(context) * 0.01,
                          fit: BoxFit.contain,
                        ),
                      ),
                      contentPadding: const EdgeInsets.all(10),
                      focusedBorder: const OutlineInputBorder(
                          borderSide: BorderSide(width: 1.5, color: blueColor),
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      border: const OutlineInputBorder(
                          borderSide: BorderSide(width: 1.5, color: blueColor),
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      enabledBorder: const OutlineInputBorder(
                          borderSide: BorderSide(width: 1.5, color: blackColor),
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      errorBorder: const OutlineInputBorder(
                          borderSide: BorderSide(width: 1.5, color: Colors.red),
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      focusedErrorBorder: const OutlineInputBorder(
                          borderSide: BorderSide(width: 1.5, color: Colors.red),
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      errorStyle: const TextStyle(
                        color: Colors.red,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
