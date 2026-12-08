
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:my_app/Contorller/Product_Controller.dart';
import 'package:my_app/Model/Product_Model.dart';
import 'package:my_app/View/Product_view.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() {
    return _HomePage();
  }
}

class _HomePage extends State<HomePage> {
  String category = '';
  int indexChip = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // 1. اسلایدر بالای صفحه
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 200,
                  child: PageView(
                    scrollBehavior: MaterialScrollBehavior().copyWith(
                      dragDevices: {
                        PointerDeviceKind.mouse,
                        PointerDeviceKind.touch,
                      },
                    ),
                    children: [
                      Container(
                        margin: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: const LinearGradient(
                            colors: [
                              Color.fromARGB(255, 93, 92, 92),
                              Colors.black,
                            ],
                          ),
                        ),
                        child: Center(
                          child: RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: "I ",
                                  style: TextStyle(color: Colors.white),
                                ),
                                WidgetSpan(
                                  child: Icon(
                                    Icons.favorite,
                                    size: 18,
                                    color: Colors.red,
                                  ),
                                ),
                                TextSpan(
                                  text: " YOU",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                            textScaler: TextScaler.linear(4),
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: const LinearGradient(
                            colors: [
                              Color.fromARGB(255, 255, 133, 133),
                              Color.fromARGB(255, 255, 0, 0),
                            ],
                          ),
                        ),
                        child: Center(
                          child: RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: "I ",
                                  style: TextStyle(color: Colors.black),
                                ),
                                WidgetSpan(
                                  child: Icon(
                                    Icons.favorite,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                ),
                                TextSpan(
                                  text: " YOU",
                                  style: TextStyle(color: Colors.black),
                                ),
                              ],
                            ),
                            textScaler: TextScaler.linear(4),
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: const LinearGradient(
                            colors: [
                              Color.fromARGB(255, 129, 255, 152),
                              Color.fromARGB(255, 2, 248, 162),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 2. بخش جستجو
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: 20,
                    left: 10,
                    right: 10,
                  ),
                  child: FutureBuilder(
                    future: ProductController.getAllProducts(),
                    builder: (context, snapshot) {
                      return SearchAnchor.bar(
                        barHintText: "Search",
                        suggestionsBuilder: (context, search) {
                          if (snapshot.hasData) {
                            return snapshot.data!.map((ProductModel product) {
                              if (product.title!.toLowerCase().contains(
                                    search.text.toLowerCase(),
                                  ) &&
                                  search.text.isNotEmpty) {
                                return ListTile(
                                  leading: Image.network(
                                    product.image ?? "",
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Text("No Image");
                                    },
                                  ),
                                  title: Text(product.title!),
                                );
                              } else {
                                return const SizedBox.shrink();
                              }
                            }).toList();
                          } else {
                            return [];
                          }
                        },
                      );
                    },
                  ),
                ),
              ),

              // 3. چیپ‌های دسته‌بندی
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: 10,
                      children: [
                        ChoiceChip(
                          label: const Text("All"),
                          selected: indexChip == 1,
                          onSelected: (value) {
                            setState(() {
                              category = "";
                              indexChip = 1;
                            });
                          },
                        ),
                        ChoiceChip(
                          label: const Text("electronics"),
                          selected: indexChip == 2,
                          onSelected: (value) {
                            setState(() {
                              category = 'electronics';
                              indexChip = 2;
                            });
                          },
                        ),
                        ChoiceChip(
                          label: const Text("jewelery"),
                          selected: indexChip == 3,
                          onSelected: (value) {
                            setState(() {
                              category = 'jewelery';
                              indexChip = 3;
                            });
                          },
                        ),
                        ChoiceChip(
                          label: const Text("men's clothing"),
                          selected: indexChip == 4,
                          onSelected: (value) {
                            setState(() {
                              category = "men's clothing";
                              indexChip = 4;
                            });
                          },
                        ),
                        ChoiceChip(
                          label: const Text("women's clothing"),
                          selected: indexChip == 5,
                          onSelected: (value) {
                            setState(() {
                              category = 'women\'s clothing';
                              indexChip = 5;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // 4. لیست محصولات با SliverList
              FutureBuilder(
                future: category.isEmpty
                    ? ProductController.getAllProducts()
                    : ProductController.getProductsByCategory(category),
                builder: (context, snapshot) {
                  if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                    return SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final product = snapshot.data![index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          child: Material(
                            borderRadius: BorderRadius.circular(20),
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return ProductPage(productModel: product);
                                    },
                                  ),
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.purple.withAlpha(100),
                                      offset: const Offset(1, 9),
                                      blurRadius: 12,
                                    ),
                                  ],
                                  gradient: const LinearGradient(
                                    colors: [Colors.blue, Colors.purple],
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // تصویر محصول
                                      Container(
                                        height: 120,
                                        width: 100,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(9),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(4),
                                          child: Image.network(
                                            product.image ?? "",
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                              return const Text("No Image");
                                            },
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      // اطلاعات محصول
                                      Expanded(
                                        child: SizedBox(
                                          height: 120,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                product.title ?? "",
                                                maxLines: 3,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                ),
                                              ),
                                              Row(
                                                children: [
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            5,
                                                          ),
                                                    ),
                                                    padding:
                                                        const EdgeInsets.all(
                                                          4,
                                                        ),
                                                    child: Text(
                                                      "${product.price ?? ""}",
                                                    ),
                                                  ),
                                                  const Text(
                                                    " \$",
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                    ),
                                                    textScaler:
                                                        TextScaler.linear(1.5),
                                                  ),
                                                  const Spacer(),
                                                  Container(
                                                    height: 27,
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            5,
                                                          ),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 6,
                                                          ),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          Text(
                                                            "${product.rating!.rate ?? ""}",
                                                          ),
                                                          const SizedBox(
                                                            width: 4,
                                                          ),
                                                          const Icon(
                                                            Icons.star_rounded,
                                                            color: Colors.amber,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }, childCount: snapshot.data?.length ?? 0),
                    );
                  } else if (snapshot.hasError) {
                    return const SliverToBoxAdapter(
                      child: Center(child: Text("Error loading data")),
                    );
                  } else {
                    return const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.only(top: 100),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    );
                  }
                },
              ),

              // فضای خالی برای گرادیان پایین
              const SliverToBoxAdapter(child: SizedBox(height: 120)),
            ],
          ),

          // گرادیان پایین صفحه
          Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              widthFactor: 1,
              child: Container(
                height: 100,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    end: Alignment.bottomCenter,
                    begin: Alignment.topCenter,
                    colors: [Colors.white.withAlpha(0), Colors.white],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
