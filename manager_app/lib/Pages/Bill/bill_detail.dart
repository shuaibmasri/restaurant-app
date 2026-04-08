
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:manager_app/Pages/functions/generalFunctions.dart';
import 'bill_detailData.dart';

class BillDetail extends StatefulWidget {
  // ignore: non_constant_identifier_names
  final String bill_id;
  // ignore: non_constant_identifier_names
  final String bill_regdate;
  // ignore: non_constant_identifier_names
  final String del_id;
  // ignore: non_constant_identifier_names
  BillDetail({required this.bill_id,required this.bill_regdate,required this.del_id});
  @override
  _BillDetailState createState() => _BillDetailState();
}
// ignore: non_constant_identifier_names
List<BillDetailData>? BillDetailList;
// ignore: non_constant_identifier_names
List<DeliverySearch>? DeliveryList;
double sum = 0.0;
class _BillDetailState extends State<BillDetail> {

  late ScrollController myScroll;
  late GlobalKey<RefreshIndicatorState> refreshKey;
  bool loadingList = false;
  int indexDelivery = 0;
  int i = 0;
  void getBillDetailsData(int count, String strSearch) async {
    loadingList = true;
    setState(() {});
    List? arr = await getData(count, "bill/readdetail_bill_d.php", strSearch,
        "bil_id=${widget.bill_id}&");
    for (int i = 0; i < arr!.length; i++) {
      BillDetailList!.add(new BillDetailData(
        det_id: arr[i]["det_id"],
        foo_id: arr[i]["foo_id"],
        det_qty: arr[i]["det_qty"],
        det_price: arr[i]["det_price"],
        det_note: arr[i]["det_note"],
        food_name: arr[i]["food_name"],
        food_image: arr[i]["food_image"], det_regdate: '', bil_id: '',
      ));
      sum = double.parse(arr[i]["det_qty"])  * double.parse(arr[i]["det_price"]);
    }
    loadingList = false;
    setState(() {});
  }

  void getDataDelivery() async {
    loadingList = true;
    setState(() {});
    List? arr = await getDataDropDown("bill/get_delivery.php", "");
    //DeliveryList = new List<DeliverySearch>();
    DeliveryList!.add(new DeliverySearch(
      del_id: "0",
      del_name: "حدد موصل الطلبية",
    ));
    for (int i = 0; i < arr!.length; i++) {
      if(arr[i]["del_id"]  ==  widget.del_id){
        indexDelivery = i+1;
      }
      DeliveryList!.add(new DeliverySearch(
        del_id: arr[i]["del_id"],
        del_name: arr[i]["del_name"],
      ));
    }
    loadingList = false;
    setState(() {});
  }

  void addDeliveryToBill(String delId,String billId) async{
    if(delId != "0"){
      //Map arr = {"bill_id":billId,"del_id":delId};
      //bool result = await SaveData(arr, "bill/add_delivery_bill.php", context, () => Bill(), "Update");
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    myScroll.dispose();
    BillDetailList!.clear();
    DeliveryList!.clear();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getDataDelivery();
    sum = 0.0;
    _appBarTitle =new Text(
      "تفاصيل الطلبية",
      style: TextStyle(color: Colors.black),
    );
    myScroll = new ScrollController();
    refreshKey = GlobalKey<RefreshIndicatorState>();
    getBillDetailsData(0, "");

    myScroll.addListener(() {
      if (myScroll.position.pixels == myScroll.position.maxScrollExtent) {
        i += 20;
        getBillDetailsData(i, "");
        print("Scroll");
      }
    });
  }

  // Icon _searchIcon = new Icon(
  //   Icons.search,
  //   color: Colors.black,
  // );
  late Widget _appBarTitle;

  Widget _customDropDownDelivery(
      BuildContext? context, DeliverySearch? item, String? itemDesignation) {
    if (item == null) {
      return Container();
    }
// ignore: unnecessary_null_comparison
if(item == null){
  return Container();
}
    return Container(
      child: ListTile(
        contentPadding: EdgeInsets.all(0),
        leading: CircleAvatar(),
        title: Text(item.del_name),
        //subtitle: Text(item.del_name),
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    //var myProvider = Provider.of<LoadingController>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: _appBarTitle,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_forward_ios,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            height: 220,
            padding: EdgeInsets.all(10.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                new Text("رقم الفاتورة" + "  "+widget.bill_id,style: TextStyle(fontFamily: "arial",fontSize: 16,fontWeight: FontWeight.bold),),
                new Text("تاريخ الفاتورة" + "  "+widget.bill_regdate,style: TextStyle(fontFamily: "arial",fontSize: 16,fontWeight: FontWeight.bold),),
                new Text("إجمالي الفاتورة" + "  "+sum.toString(),style: TextStyle(fontFamily: "arial",fontSize: 16,fontWeight: FontWeight.bold),),
                Container(child: new Text("موصل الطلبية",),),
                DeliveryList == null || DeliveryList!.length == 0? new Text(""): DropdownSearch<DeliverySearch>(
                  searchFieldProps: TextFieldProps(
                    controller: TextEditingController(text: 'Mrs'),
                  ),
                  mode: Mode.BOTTOM_SHEET,
                  maxHeight: 700,
                  showClearButton: true,
                  showSearchBox: true,
                  //label: 'User *',
                  dropdownSearchDecoration: InputDecoration(
                    filled: true,
                    fillColor: Theme.of(context).inputDecorationTheme.fillColor,
                  ),
                  selectedItem: DeliveryList![indexDelivery],
                  items: DeliveryList,
                  itemAsString: (DeliverySearch del) => del.del_name,
                  onChanged: (DeliverySearch? data) {
                    //############ save delivery on order
                    if(data != null){
                      print(data.del_id);
                      addDeliveryToBill(data.del_id,widget.bill_id);
                    }
                  },
                  dropdownBuilder: _customDropDownDelivery,
                  popupSafeArea: PopupSafeArea(top: true, bottom: true),
                  scrollbarProps: ScrollbarProps(
                    isAlwaysShown: true,
                    thickness: 7,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: MediaQuery.of(context).size.height - 130,
            margin: EdgeInsets.only(top: 10.0),
            child: RefreshIndicator(
              onRefresh: () async {
                i = 0;
                BillDetailList!.clear();
                getBillDetailsData(0, "");
              },
              key: refreshKey,
              child: ListView.builder(
                  controller: myScroll,
                  itemCount: BillDetailList!.length,
                  itemBuilder: (context, index) {
                    return SingleBillDetail(
                      billDetail_index: index,
                      BillDetail: BillDetailList![index],
                    );
                  }),
            ),
          ),
        ],
      ),
    );
  }
}

// ignore: must_be_immutable
class SingleBillDetail extends StatelessWidget {
  // ignore: non_constant_identifier_names
  int billDetail_index;
  // ignore: non_constant_identifier_names
  BillDetailData BillDetail;
  // ignore: non_constant_identifier_names
  SingleBillDetail({required this.billDetail_index, required this.BillDetail});


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){},
      child: Card(
        child: Container(
          padding: EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  new Text(""),
                  new Text("الإجمالي : "+ (double.parse(BillDetail.det_price) *double.parse(BillDetail.det_qty)).toString() ,style: TextStyle(fontFamily: "arial",fontSize: 16,color: Colors.red),),
                  new Text(""),
                  new Text("السعر : "+ BillDetail.det_price,style: TextStyle(fontFamily: "arial",fontSize: 16,color: Colors.red),),
                  new Text(""),
                  new Text("الكمية : "+ BillDetail.det_qty,style: TextStyle(fontFamily: "arial",fontSize: 16,color: Colors.red),),
                ],
              ),
              Row(
                children: [
                  new Text(BillDetail.food_name,style:TextStyle(fontFamily: "arial",fontSize: 16,),),
                ],
              ),
            ],
          ),
        ),
      ),

    );
  }
}

class DeliverySearch{
  // ignore: non_constant_identifier_names
  String del_id;
  // ignore: non_constant_identifier_names
  String del_name;
  // ignore: non_constant_identifier_names
  DeliverySearch({required this.del_id,required this.del_name});
}
