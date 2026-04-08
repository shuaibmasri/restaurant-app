
import 'package:flutter/material.dart';
import 'package:restaurant_app/Pages/Product/product.dart';

class SubCategory extends StatefulWidget {
  final String cat_Id;
  final String cat_Name;
  SubCategory({this.cat_Id, this.cat_Name});
  @override
  _SubCategoryState createState() => _SubCategoryState();
}

class _SubCategoryState extends State<SubCategory> {
  var SubCategory_arr = [
    {"sub_Id": "1", "sub_Name": "sub1", "sub_Image": "assets/images/subegories/sandwich1.jpg", "sub_Count": "3"},
    {"sub_Id": "2", "sub_Name": "sub2", "sub_Image": "assets/images/subegories/sandwich2.jpg", "sub_Count": "5"},
    {"sub_Id": "3", "sub_Name": "sub3", "sub_Image": "assets/images/subegories/sandwich3.jpg", "sub_Count": "7"},
    {"sub_Id": "4", "sub_Name": "sub4", "sub_Image": "assets/images/subegories/sandwich4.jpg", "sub_Count": "10"},
    {"sub_Id": "5", "sub_Name": "sub5", "sub_Image": "assets/images/subegories/sandwich5.jpg", "sub_Count": "2"},
    {"sub_Id": "6", "sub_Name": "sub6", "sub_Image": "assets/images/subegories/sandwich6.jpg", "sub_Count": "1"},
    {"sub_Id": "7", "sub_Name": "sub7", "sub_Image": "assets/images/subegories/sandwich7.jpg", "sub_Count": "0"},
    {"sub_Id": "8", "sub_Name": "sub7", "sub_Image": "assets/images/subegories/sandwich8.jpg", "sub_Count": "12"}
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.cat_Name,style: TextStyle(color: Colors.black),),
        leading: InkWell(
          onTap: (){
            Navigator.of(context).pop();
          },
          child: Icon(Icons.arrow_forward_ios,color: Colors.black,),
        ),
      ),
      body: Container(
        margin: EdgeInsets.only(top: 10.0),
        child: ListView.builder(
            itemCount: SubCategory_arr.length,
            itemBuilder: (BuildContext context, int index){
              return SingleSubCategory(
                sub_Id: SubCategory_arr[index]["sub_Id"],
                sub_Name: SubCategory_arr[index]["sub_Name"],
                sub_Image: SubCategory_arr[index]["sub_Image"],
                sub_Count: SubCategory_arr[index]["sub_Count"],
              );
            }
        ),
      ),
    );
  }
}

class SingleSubCategory extends StatelessWidget {
  final String sub_Id;
  final String sub_Name;
  final String sub_Image;
  final String sub_Count;

  SingleSubCategory({this.sub_Id, this.sub_Name, this.sub_Image,this.sub_Count});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(right: 10.0),
      child: Column(
        children: [
          InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> new Product()));
            },
            child: ListTile(
              leading: Container(
                  width: MediaQuery.of(context).size.width/4,
                  height: 80,
                  //padding: EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50.0),
                    color: Colors.grey[100],
                    image: DecorationImage(
                      fit: BoxFit.fill,
                      image: AssetImage(sub_Image),
                    ),
                  ),
                ),

                title: Text(
                  sub_Name,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              subtitle: Text(sub_Count),
              trailing: Icon(Icons.arrow_forward_ios),

            ),
          ),
          Divider(),
        ],
      ),
    );
  }
}
