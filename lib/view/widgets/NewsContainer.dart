import 'package:flutter/material.dart';
import 'package:newsapp/view/widgets/detail_view.dart';

class NewsContainer extends StatelessWidget {
  String imgurl;
  String newshead;
  String newsdesc;
  String newsurl;

  NewsContainer({
    super.key,
    required this.imgurl,
    required this.newshead,
    required this.newsdesc,
    required this.newsurl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          FadeInImage(
            height: 400,
            width: MediaQuery.of(context).size.width,
            fit: BoxFit.cover,
            placeholder: const AssetImage("assets/images/news.jpg"),
            image: NetworkImage(imgurl),
            imageErrorBuilder: (context, error, stackTrace) {
              return Image.asset(
                "assets/images/news.jpg",
                height: 400,
                width: MediaQuery.of(context).size.width,
                fit: BoxFit.cover,
              );
            },
          ),

          //Image.network(height: 400,width: MediaQuery.of(context).size.width,fit:BoxFit.cover,imgurl),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  newshead,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(newsdesc, style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ElevatedButton(
                  onPressed: () {
                     Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                DetailViewScreen(newsUrl: newsurl)));
                  },
                  child: Text("Read More"),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
        ],
      ),
    );
    ;
  }
}
