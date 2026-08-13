import 'package:flutter/material.dart';

class RestaurantScreen extends StatelessWidget {
  const RestaurantScreen({super.key});

  static const Color greenColor = Color(0xFF009B7A);
  static const Color darkColor = Color(0xFF20263A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 145,
                      width: double.infinity,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.asset(
                            'assets/img_16.png',
                            width: double.infinity,
                            height: 145,
                            fit: BoxFit.cover,
                          ),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.black.withValues(alpha: 0.25),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            top: 10,
                            left: 10,
                            child: actionButton(
                              icon: Icons.arrow_back,
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                          ),
                          Positioned(
                            top: 10,
                            right: 10,
                            child: Row(
                              children: [
                                actionButton(
                                  icon: Icons.share_outlined,
                                  onPressed: () {},
                                ),
                                const SizedBox(width: 5),
                                actionButton(
                                  icon: Icons.favorite_border,
                                  onPressed: () {},
                                ),
                                const SizedBox(width: 5),
                                actionButton(
                                  icon: Icons.search,
                                  onPressed: () {},
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Black and white burger\nRoncq',
                            style: TextStyle(
                              color: darkColor,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            '20–35 min · American · Burgers · Halal',
                            style: TextStyle(
                              color: Color(0xFF707582),
                              fontSize: 9,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: greenColor,
                                size: 13,
                              ),
                              const SizedBox(width: 2),
                              const Text(
                                '4.1 Good',
                                style: TextStyle(
                                  color: greenColor,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 3),
                              const Expanded(
                                child: Text(
                                  '(138) · 3.14 km away · Closes at 22:30',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Color(0xFF707582),
                                    fontSize: 8,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Text(
                                '\$10.00 minimum · \$1.99 delivery · ',
                                style: TextStyle(
                                  color: Color(0xFF707582),
                                  fontSize: 8,
                                ),
                              ),
                              const Expanded(
                                child: Text(
                                  'Get free delivery',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: greenColor,
                                    fontSize: 8,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 9),
                          Row(
                            children: [
                              Image.asset(
                                'assets/img_8.png',
                                width: 20,
                                height: 20,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(width: 6),
                              const Expanded(
                                child: Text(
                                  'Delivery in 20–35 min',
                                  style: TextStyle(
                                    color: darkColor,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () {},
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 3,
                                  ),
                                  minimumSize: const Size(40, 28),
                                ),
                                child: const Text(
                                  'Change',
                                  style: TextStyle(
                                    color: greenColor,
                                    fontSize: 9,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          informationTile(
                            icon: Icons.info_outline,
                            title: 'Info (allergies and more)',
                          ),
                          const SizedBox(height: 7),
                          informationTile(
                            icon: Icons.restaurant_menu,
                            title: 'About Black and white burger',
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 36,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              children: [
                                categoryButton(
                                  image: 'assets/img_10.png',
                                  title: 'Burger',
                                  selected: true,
                                ),
                                categoryButton(
                                  image: 'assets/img_11.png',
                                  title: 'Pizza',
                                ),
                                categoryButton(
                                  image: 'assets/img_12.png',
                                  title: 'Soup',
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 125,
                            child: Row(
                              children: [
                                Expanded(
                                  child: productCard(
                                    image: 'assets/img_13.png',
                                    title: 'Beef Burger',
                                    price: '20\$',
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: productCard(
                                    image: 'assets/img_13.png',
                                    title: 'Beef Burger',
                                    price: '20\$',
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: productCard(
                                    image: 'assets/img_13.png',
                                    title: 'Beef Burger',
                                    price: '20\$',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            basketBar(),
          ],
        ),
      ),
    );
  }

  Widget actionButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 29,
      height: 29,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(7),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        onPressed: onPressed,
        icon: Icon(
          icon,
          color: greenColor,
          size: 17,
        ),
      ),
    );
  }

  Widget informationTile({
    required IconData icon,
    required String title,
  }) {
    return Container(
      height: 39,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: const Color(0xFFE6E6E6),
        ),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: greenColor,
            size: 17,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: darkColor,
                fontSize: 9,
              ),
            ),
          ),
          const Icon(
            Icons.chevron_right,
            color: darkColor,
            size: 17,
          ),
        ],
      ),
    );
  }

  Widget categoryButton({
    required String image,
    required String title,
    bool selected = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 9),
      decoration: BoxDecoration(
        color: selected
            ? const Color(0xFFFFD354)
            : Colors.white,
        border: Border.all(
          color: selected
              ? const Color(0xFFFFD354)
              : const Color(0xFFE0E0E0),
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Image.asset(
            image,
            width: 20,
            height: 20,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 4),
          Text(
            title,
            style: const TextStyle(
              color: darkColor,
              fontSize: 9,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget productCard({
    required String image,
    required String title,
    required String price,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Image.asset(
            image,
            width: double.infinity,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: darkColor,
            fontSize: 9,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          price,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: greenColor,
            fontSize: 9,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget basketBar() {
    return Container(
      height: 40,
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: greenColor,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        children: [
          Container(
            width: 25,
            height: 25,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Center(
              child: Text(
                '1',
                style: TextStyle(
                  color: greenColor,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const Expanded(
            child: Center(
              child: Text(
                'View Basket',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const Text(
            '\$12.34',
            style: TextStyle(
              color: Colors.white,
              fontSize: 9,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}