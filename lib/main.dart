import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Educourse(),
    );
  }
}

class Educourse extends StatefulWidget {
  const Educourse({super.key});

  @override
  State<Educourse> createState() => _EducourseApp();
}

class _EducourseApp extends State<Educourse> {
  final List<Map<String, dynamic>> courses = [
    {
      "title": "UX Designer from\nScratch.",
      "image": "assets/svg/boy.svg",
      "color": const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color.fromRGBO(197, 4, 98, 1), Color.fromRGBO(80, 3, 112, 1)],
      ),
    },
    {
      "title": "Design Thinking \nThe Beginner",
      "image": "assets/svg/men.svg",
      "color": const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color.fromRGBO(0, 77, 228, 1), Color.fromRGBO(1, 47, 135, 1)],
      ),
    },
  ];

  List<Map<String, dynamic>> categories = [
    {"title": "UI/UX", "image": "assets/svg/t0.svg"},
    {"title": "VISUAL", "image": "assets/svg/t1.svg"},
    {"title": "ILLUSTRATION", "image": "assets/svg/t2.svg"},
    {"title": "PHOTO", "image": "assets/svg/t3.svg"},
  ];

  Widget courseCard(int index) {
    return Container(
      margin: const EdgeInsets.only(left: 30),
      width: 190,
      height: 240,
      decoration: BoxDecoration(
        gradient: courses[index]['color'] as LinearGradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListView(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  courses[index]['title'],
                  style: GoogleFonts.jost(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              IconButton(
                icon: SvgPicture.asset(
                  courses[index]['image'],
                  width: 160,
                  height: 160,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return Scaffold(
                          body: Container(
                            decoration: BoxDecoration(
                              gradient:
                                  courses[index]['color'] as LinearGradient,
                            ),
                            child: SafeArea(
                              child: ListView(
                                children: [
                                  Container(
                                    height: 297,
                                    decoration: BoxDecoration(
                                      gradient:
                                          courses[index]['color']
                                              as LinearGradient,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(15.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          IconButton(
                                            icon: const Icon(
                                              Icons.arrow_back,
                                              size: 26,
                                              color: Colors.white,
                                            ),
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                          ),
                                          const SizedBox(width: 8),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              left: 25,
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  courses[index]['title'],
                                                  style: GoogleFonts.jost(
                                                    fontSize: 32.6,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                const SizedBox(height: 10),
                                                Text(
                                                  "Basic guideline & tips & tricks for how to \nbecome a UX designer easily.",
                                                  style: GoogleFonts.jost(
                                                    fontSize: 16,
                                                    color: Color.fromRGBO(
                                                      228,
                                                      205,
                                                      225,
                                                      1,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 20),
                                                Row(
                                                  children: [
                                                    SvgPicture.asset(
                                                      "assets/svg/contact.svg",
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Text(
                                                      "Author: ",
                                                      style: GoogleFonts.jost(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                    Text(
                                                      "Jerry",
                                                      style: GoogleFonts.jost(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 20),
                                                    Text(
                                                      "4.8",
                                                      style: GoogleFonts.jost(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                    const Icon(
                                                      Icons.star,
                                                      color: Color.fromRGBO(
                                                        255,
                                                        146,
                                                        0,
                                                        1,
                                                      ),
                                                    ),
                                                    Text(
                                                      "(20 reviews)",
                                                      style: GoogleFonts.jost(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Container(
                                    height: 503,
                                    decoration: BoxDecoration(
                                      boxShadow: const [
                                        BoxShadow(
                                          offset: Offset(0, 4),
                                          blurRadius: 10,
                                          color: Colors.black26,
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(30),
                                      color: Colors.white,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(height: 16),
                                          Expanded(
                                            child: ListView.builder(
                                              itemCount: 10,
                                              itemBuilder: (context, index) {
                                                return Container(
                                                  margin: const EdgeInsets.only(
                                                    bottom: 16,
                                                  ),
                                                  padding: const EdgeInsets.all(
                                                    12,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),
                                                    boxShadow: const [
                                                      BoxShadow(
                                                        offset: Offset(0, 4),
                                                        blurRadius: 8,
                                                        color: Colors.black12,
                                                      ),
                                                    ],
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Container(
                                                        padding:
                                                            const EdgeInsets.all(
                                                              8,
                                                            ),
                                                        decoration: BoxDecoration(
                                                          color:
                                                              Colors.grey[200],
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                8,
                                                              ),
                                                        ),
                                                        child: const Icon(
                                                          Icons.play_arrow,
                                                          size: 28,
                                                          color: Colors.black87,
                                                        ),
                                                      ),
                                                      const SizedBox(width: 12),
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            "Introduction",
                                                            style:
                                                                GoogleFonts.jost(
                                                                  fontSize: 16,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                          ),
                                                          Text(
                                                            "Lorem Ipsum is simply dummy text...",
                                                            style:
                                                                GoogleFonts.jost(
                                                                  fontSize: 13,
                                                                ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget categoryCard(int categoryIndex) {
    return Column(
      children: [
        Container(
          height: 36,
          width: 36,
          decoration: BoxDecoration(
            color: const Color.fromRGBO(25, 0, 56, 1),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Center(
            child: SvgPicture.asset(
              categories[categoryIndex]['image'],
              width: 20,
              height: 20,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          categories[categoryIndex]['title'],
          style: GoogleFonts.jost(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: const Color.fromRGBO(0, 0, 0, 1),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(205, 218, 218, 1),
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SvgPicture.asset('assets/svg/menu.svg', width: 30, height: 30),
            SvgPicture.asset('assets/svg/bell.svg', width: 30, height: 30),
          ],
        ),
        backgroundColor: const Color.fromRGBO(205, 218, 218, 1),
        elevation: 0,
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome to New",
                  style: GoogleFonts.jost(
                    fontSize: 26.98,
                    fontWeight: FontWeight.w300,
                    color: const Color.fromRGBO(0, 0, 0, 1),
                  ),
                ),
                Text(
                  "Educourse",
                  style: GoogleFonts.jost(
                    fontSize: 37,
                    fontWeight: FontWeight.w700,
                    color: const Color.fromRGBO(0, 0, 0, 1),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Container(
                    width: 320,
                    height: 57,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromRGBO(0, 0, 0, 0.1),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 27),
                        child: TextField(
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "    Enter your Search",
                            hintStyle: GoogleFonts.quicksand(
                              fontSize: 16,
                              color: const Color.fromRGBO(100, 98, 98, 0.498),
                            ),
                            suffixIcon: const Padding(
                              padding: EdgeInsets.all(12.0),
                              child: Icon(
                                Icons.search,
                                color: Color.fromRGBO(100, 98, 98, 0.498),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            height: 550,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(38),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromRGBO(0, 0, 0, 0.1),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 20,
                  ),
                  child: Text(
                    "Course For You",
                    style: GoogleFonts.jost(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: const Color.fromRGBO(0, 0, 0, 1),
                    ),
                  ),
                ),
                SizedBox(
                  height: 250,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: courses.length,
                    itemBuilder: (context, index) {
                      return courseCard(index);
                    },
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Text(
                    "Course By Category",
                    style: GoogleFonts.jost(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: const Color.fromRGBO(0, 0, 0, 1),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      categories.length,
                      (index) => categoryCard(index),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
