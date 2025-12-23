
class NewsArt{
  String imgUrl;
  String newsHead;
  String newsContent;
  String newsUrl;

  NewsArt({
    required this.imgUrl,
    required this.newsHead,
    required this.newsContent,
    required this.newsUrl,
  });

  static fromMaptoObj(Map<String,dynamic>mpp){
    return NewsArt(imgUrl: mpp["urlToImage"]??"https://tse3.mm.bing.net/th/id/OIP.mnT6lBG2-_VuVJaAGpBtDwHaEK?pid=Api&P=0&h=180",
     newsHead: mpp["title"]??"--",
     newsContent: mpp["content"]??"--",
     newsUrl: mpp["url"])??"https://news.google.com/home?hl=en-IN&gl=IN&ceid=IN:en";
  }

}