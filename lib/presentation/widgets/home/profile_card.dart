import 'package:flutter/material.dart';

class ProfileCard extends StatefulWidget {
  final String userName;
  final String division;
  final String? profileImageUrl;

  const ProfileCard({
    Key? key,
    required this.userName,
    required this.division,
    this.profileImageUrl,
  }) : super(key: key);

  @override
  State<ProfileCard> createState() => _ProfileCardState();
}

class _ProfileCardState extends State<ProfileCard> {
  final ScrollController _scrollController = ScrollController();
  int _currentPage = 0;
  final List<bool> _isVisible = [true, true, true];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = MediaQuery.of(context).size.width;
        final isMobile = screenWidth < 380;
        final itemWidth = screenWidth * 0.7;
        final itemMargin = 10.0;

        final avatarRadius = isMobile ? 24.0 : 30.0;
        final nameFont = isMobile ? 14.0 : 16.0;
        final divisionFont = isMobile ? 11.0 : 13.0;
        final titleFont = isMobile ? 11.0 : 13.0;
        final valueFont = isMobile ? 18.0 : 20.0;
        final dateFont = isMobile ? 10.0 : 11.0;
        final horizontalPadding = isMobile ? 12.0 : 20.0;
        final verticalPadding = isMobile ? 12.0 : 20.0;

        return Container(
          margin: EdgeInsets.symmetric(horizontal: horizontalPadding),
          padding: EdgeInsets.all(verticalPadding),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: avatarRadius,
                    backgroundColor: const Color(0xFF036067),
                    backgroundImage: widget.profileImageUrl != null
                        ? NetworkImage(widget.profileImageUrl!)
                        : null,
                    child: widget.profileImageUrl == null
                        ? Text(
                      widget.userName[0].toUpperCase(),
                      style: TextStyle(
                        fontSize: nameFont,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                        : null,
                  ),
                  SizedBox(width: isMobile ? 12 : 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Halo, ${widget.userName}',
                          style: TextStyle(
                            fontSize: nameFont,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: isMobile ? 2 : 4),
                        Text(
                          widget.division,
                          style: TextStyle(
                            fontSize: divisionFont,
                            color: Colors.grey[600],
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: isMobile ? 12 : 20),
              SizedBox(
                height: isMobile ? 90 : 100,
                child: NotificationListener<ScrollNotification>(
                  onNotification: (ScrollNotification notification) {
                    if (notification is ScrollUpdateNotification ||
                        notification is ScrollEndNotification) {
                      final double offset = _scrollController.offset;
                      final double totalWidth = itemWidth + itemMargin;
                      int newPage = (offset / totalWidth).round();
                      newPage = newPage.clamp(0, 2);

                      if (_currentPage != newPage) {
                        setState(() {
                          _currentPage = newPage;
                        });
                      }
                    }
                    return false;
                  },
                  child: ListView.builder(
                    controller: _scrollController,
                    scrollDirection: Axis.horizontal,
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return Container(
                        width: itemWidth,
                        margin: EdgeInsets.only(
                          right: index == 2 ? 0 : itemMargin,
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 8 : 12,
                          vertical: isMobile ? 6 : 10,
                        ),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [Color(0xFF036067), Color(0xFF00949F)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Realisasi Kinerja Satker',
                                    style: TextStyle(
                                      fontSize: titleFont,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    _isVisible[index]
                                        ? '${105 * (index + 1)}%'
                                        : '•••%',
                                    style: TextStyle(
                                      fontSize: valueFont,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Januari 2025',
                                    style: TextStyle(
                                      fontSize: dateFont,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: isMobile ? 32 : 40,
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                icon: Icon(
                                  _isVisible[index]
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: Colors.white,
                                  size: isMobile ? 18 : 20,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _isVisible[index] = !_isVisible[index];
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: isMobile ? 12 : 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                      (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    width: _currentPage == index ? 24 : 8,
                    height: 10,
                    decoration: BoxDecoration(
                      gradient: _currentPage == index
                          ? const LinearGradient(
                        colors: [Color(0xFF036067), Color(0xFF00949F)],
                      )
                          : null,
                      color: _currentPage == index ? null : Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}