import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// ignore: import_of_legacy_library_into_null_safe
import 'package:provider/provider.dart';
import 'package:manager_app/Pages/functions/generalFunctions.dart';
import 'package:manager_app/Pages/provider/loading.dart';
import 'billData.dart';
import 'bill_detail.dart';

class Bill extends StatefulWidget {
  @override
  _BillState createState() => _BillState();
}

List<BillData>? billList;

class _BillState extends State<Bill> {
  late ScrollController myScroll;
  late GlobalKey<RefreshIndicatorState> refreshKey;
  bool loadingList = false;
  int i = 0;
  void getBillsData(int count, String strSearch) async {
    loadingList = true;
    setState(() {});
    List? arr = await getData(
        count, "bill/readbill_d.php", strSearch,"" );
    for (int i = 0; i < arr!.length; i++) {
      billList!.add(new BillData(
        bill_id: arr[i]["bill_id"],
        bill_adders: arr[i]["bill_adders"],
        bill_after_note: arr[i]["bill_after_note"],
        bill_before_note: arr[i]["bill_before_note"],
        bill_rate: arr[i]["bill_rate"],
        cus_id: arr[i]["cus_id"],
        cus_name: arr[i]["cus_name"],
        cus_mobile: arr[i]["cus_mobile"],
        del_id: arr[i]["del_id"],
        bill_regdate: arr[i]["bill_regdate"],
      ));
    }
    loadingList = false;
    setState(() {});
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    myScroll.dispose();
    billList!.clear();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _appBarTitle = new Text(
      "إدارة الطلبيات",
      style: TextStyle(color: Colors.black),
    );
    //billList = new List<BillData>();
    myScroll = new ScrollController();
    refreshKey = GlobalKey<RefreshIndicatorState>();
    getBillsData(0, "");

    myScroll.addListener(() {
      if (myScroll.position.pixels == myScroll.position.maxScrollExtent) {
        i += 20;
        getBillsData(i, "");
        print("Scroll");
      }
    });
  }

  Icon _searchIcon = new Icon(
    Icons.search,
    color: Colors.black,
  );
  late Widget _appBarTitle;

  void _searchPressed(LoadingController myProv) {
    if (_searchIcon.icon == Icons.search) {
      this._searchIcon = new Icon(Icons.close);
      this._appBarTitle = new TextField(
        style: TextStyle(color: Colors.white),
        decoration: new InputDecoration(
            prefixIcon: Icon(Icons.search), hintText: "ابحث..."),
        onChanged: (text) {
          print(text);
          i = 0;
          billList!.clear();
          getBillsData(0, text);
          myProv.add_loading();
        },
      );
    } else {
      this._searchIcon = new Icon(Icons.search);
      this._appBarTitle = new Text(
        "البحث برقم الفاتورة",
        style: TextStyle(color: Colors.black),
      );
    }
    myProv.add_loading();
  }

  @override
  Widget build(BuildContext context) {
    var myProvider = Provider.of<LoadingController>(context);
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
        actions: [
          Container(
            padding: EdgeInsets.all(10.0),
            child: GestureDetector(
              onTap: () {
                _searchPressed(myProvider);
              },
              child: _searchIcon,
            ),
          )
        ],
      ),
      body: Container(
        margin: EdgeInsets.only(top: 10.0),
        child: RefreshIndicator(
          onRefresh: () async {
            i = 0;
            billList!.clear();
            getBillsData(0, "");
          },
          key: refreshKey,
          child: ListView.builder(
              controller: myScroll,
              itemCount: billList!.length,
              itemBuilder: (context, index) {
                return SingleBill(
                  bill_index: index,
                  Bill: billList![index],
                );
              }),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class SingleBill extends StatelessWidget {
  // ignore: non_constant_identifier_names
  int bill_index;
  // ignore: non_constant_identifier_names
  BillData Bill;
  // ignore: non_constant_identifier_names
  SingleBill({required this.bill_index, required this.Bill});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => BillDetail(
                    bill_id: Bill.bill_id, bill_regdate: Bill.bill_regdate,del_id: Bill.del_id)));
      },
      child: Card(
        child: Container(
          padding: EdgeInsets.all(10.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  new Text(
                    Bill.bill_regdate,
                    style: TextStyle(
                        fontFamily: "arial", fontSize: 16, color: Colors.grey),
                  ),
                  Row(
                    children: [
                      new Text(
                        Bill.bill_id,
                        style: TextStyle(
                            fontFamily: "arial", fontSize: 16, color: Colors.red),
                      ),
                      new Text(""),
                      new Text(
                        "رقم الفاتورة",
                        style: TextStyle(
                          fontFamily: "arial",
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  new Text(
                    Bill.cus_mobile+" موبايل: ",
                    style: TextStyle(
                        fontFamily: "arial", fontSize: 16, color: Colors.grey),
                  ),
                  Row(
                    children: [
                      new Text(
                        Bill.cus_name,
                        style: TextStyle(
                            fontFamily: "arial", fontSize: 16, color: Colors.red),
                      ),
                      new Text(""),
                      new Text(
                        "العميل",
                        style: TextStyle(
                          fontFamily: "arial",
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
