import 'package:flutter/material.dart';
import 'package:newsapp/controller/fetchNews.dart';
import 'package:newsapp/model/newsArt.dart';
import 'package:newsapp/view/widgets/NewsContainer.dart';

class MyHomeScreen extends StatefulWidget{
  MyHomeScreen({super.key});

  @override
  State<MyHomeScreen> createState() => _MyHomeScreenState();
}

class _MyHomeScreenState extends State<MyHomeScreen> {
  late NewsArt obj;
  bool isLoading=true;
  Getnews()async{
    obj = await FetchNews.fetchNews();

    setState(() {
      isLoading = false;
    });
  }
  @override
  void initState(){
    Getnews();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: PageView.builder(
        // controller: PageController(initialPage: 5),
        scrollDirection: Axis.vertical,
         onPageChanged: (index) {
                Getnews(); // ✅ NEW PAGE → NEW API CALL
          },
        itemBuilder: (context,index){
          
          return isLoading ? Center(child: CircularProgressIndicator(),) : NewsContainer(imgurl: obj.imgUrl, newshead: obj.newsHead, newsdesc: obj.newsContent, newsurl: obj.newsUrl);
        }),
    );
  }
}