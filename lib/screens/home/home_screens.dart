import 'package:e_commerce_ui/screens/home/widgets/item_banner.dart';
import 'package:e_commerce_ui/screens/home/widgets/item_category.dart';
import 'package:e_commerce_ui/screens/home/widgets/item_product.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreens extends StatefulWidget {
  const HomeScreens({super.key});

  @override
  State<HomeScreens> createState() => _HomeScreensState();
}

class _HomeScreensState extends State<HomeScreens> {
  List<String> banners = ["banner1.jpg", "banner2.jpg", "banner3.jpg" ];
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
            padding: const EdgeInsets.all(2),
            child: Image.asset("assets/images/logo.png",),
        ),
        title: Text("ViNi E-Commerce"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Badge(
              label: Text("10"),
              // child: Icon(Icons.notifications, size: 28,),
              child: Icon(CupertinoIcons.bell, size: 28,),
            ),
          )
        ],
      ),
      body: ListView(
        children: [
          // Container(
          //   margin: EdgeInsets.all(15),
          //   decoration: BoxDecoration(
          //     color: Colors.white,
          //     borderRadius: BorderRadius.circular(10)
          //   ),
            Card(
              margin: EdgeInsets.all(15),
              child: TextField(
              decoration: InputDecoration(
                hintText: "Search",
                hintStyle: TextStyle(fontWeight: FontWeight.w300),
                prefixIcon: Icon(Icons.search),
                prefixIconColor: Colors.grey,
                border: InputBorder.none,
                suffixIcon: Icon(Icons.filter_list),
                suffixIconColor: Colors.grey,
                contentPadding: EdgeInsets.all(15)
              ),
            ),
          ),
          SizedBox(
            height: 150,
            child: PageView(
              onPageChanged: (value){
                setState(() {
                  currentIndex = value;
                });
              },
              children: [
              for (String banner in banners)
              ItemBanner(image: banner)
            ]
            ),
          ),
          SizedBox(
            height: 30,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                // for (String banner in banners)
                for (int index = 0; index < banners.length; index++)
                  AnimatedContainer(
                    duration: Duration(microseconds: 300),
                    height: currentIndex == index? 12 : 8,
                    width: currentIndex == index? 12 : 8,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: currentIndex == index? Colors.grey:Colors.grey.shade400
                    ),
                  )
                // ,Container
                // (
                //   height: 15,
                //   width: 15,
                //   decoration: BoxDecoration(
                //     shape: BoxShape.circle,
                //     color: Colors.grey.shade400
                //   ),
                // ),Container(
                //   height: 15,
                //   width: 15,
                //   decoration: BoxDecoration(
                //     shape: BoxShape.circle,
                //     color: Colors.grey.shade400
                //   ),
                // ),
              ],
            ),
          ),
          ListTile(
            title: Text("Categories"),
            trailing: Text("SHOW ALL", style: TextStyle(color: Colors.indigo)),
          ),
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                ItemCategory(title: "Beauty", image: "skin-care.png", color: Colors.orange),
                ItemCategory(title: "Baby", image: "pediatrics.png", color: Colors.blue),
                ItemCategory(title: "Electronics", image: "gadgets.png", color: Colors.green),
                ItemCategory(title: "Kitchen", image: "cutlery.png", color: Colors.blueAccent),
                ItemCategory(title: "Medical", image: "healthcare.png", color: Colors.deepOrange), ItemCategory(title: "Beauty", image: "skin-care.png", color: Colors.orange),
                ItemCategory(title: "Baby", image: "pediatrics.png", color: Colors.blue),
                ItemCategory(title: "Electronics", image: "gadgets.png", color: Colors.green),
                ItemCategory(title: "Kitchen", image: "cutlery.png", color: Colors.blueAccent),
                ItemCategory(title: "Medical", image: "healthcare.png", color: Colors.deepOrange),
              ],
            ),
          ),
          ListTile(
            title: Text("Products"),
            trailing: Text("SHOW ALL", style: TextStyle(color: Colors.indigo),),
          ),
          GridView.count(
              crossAxisCount: 2,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: [
              ItemProduct(
                  title: "Professional DSLR for Photography & Videography",
                  image: "product1.jpg",
                  price: "30,000"
              ), ItemProduct(
                  title: "Ladies Hand Bag",
                  image: "product2.webp",
                  price: "15,000"
              ), ItemProduct(
                  title: "Pink Shoes for boys",
                  image: "product3.webp",
                  price: "5,000"
              ),ItemProduct(
                  title: "Full Cloths for couples",
                  image: "product4.png",
                  price: "50,000"
              ),ItemProduct(
                  title: "Beauty Products",
                  image: "product5.jpg",
                  price: "5,000"
              ),ItemProduct(
                  title: "Makeup kit",
                  image: "product6.webp",
                  price: "2,000"
              ),ItemProduct(
                  title: "Medicines",
                  image: "product7.webp",
                  price: "1,000"
              ),ItemProduct(
                  title: "Professional DSLR for Photography & Videography",
                  image: "product1.jpg",
                  price: "30,000"
              ), ItemProduct(
                  title: "Ladies Hand Bag",
                  image: "product2.webp",
                  price: "15,000"
              ), ItemProduct(
                  title: "Pink Shoes for boys",
                  image: "product3.webp",
                  price: "5,000"
              ),ItemProduct(
                  title: "Full Cloths for couples",
                  image: "product4.png",
                  price: "50,000"
              ),ItemProduct(
                  title: "Beauty Products",
                  image: "product5.jpg",
                  price: "5,000"
              ),ItemProduct(
                  title: "Makeup kit",
                  image: "product6.webp",
                  price: "2,000"
              ),ItemProduct(
                  title: "Medicines",
                  image: "product7.webp",
                  price: "1,000"
              ),
            ],
          ),
        ],
      ),
    );
  }
}
