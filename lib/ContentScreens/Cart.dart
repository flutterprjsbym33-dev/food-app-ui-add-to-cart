import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food/ContentScreens/Provider/Provider.dart';
import 'package:food/Intro+auth/AuthService.dart';
import 'package:food/colors/AppColors.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget {
  @override
  State<CartScreen> createState() {
    return _CartScreen();
  }
}

class _CartScreen extends State<CartScreen> {
  Set<int> selectedIndices = {};
  double grandToatl = 0.0;
  var tempDocs;
  var docList;
  var id;
  List<String> ids = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Icon(Icons.arrow_back),
                  SizedBox(width: 125),
                  Text('CartItems', style: TextStyle(fontSize: 20))
                ],
              ),
            ),
            Consumer<CartProvider>(builder: (context, cartProvider, child) {
              var stream = cartProvider.getAllCartItems();

              return Expanded(
                child: StreamBuilder(
                    stream: cartProvider.getAllCartItems(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return Center(child: CircularProgressIndicator());
                      }

                      return ListView.builder(
                          itemCount: snapshot.data!.docs.length,
                          itemBuilder: (context, index) {
                            var docs = snapshot.data!.docs;
                            docList = snapshot.data!.docs;
                            tempDocs = snapshot.data!.docs.length;

                            var items = docs[index].data()
                            as Map<String, dynamic>;
                            id = docs[index].id;
                            var image = items['image'];
                            var title = items['title'];
                            var quantity = items['quantity'];
                            var rating = items['rating'];
                            var price = items['price'];
                            var time = items['time'];
                            var date = items['date'];
                            var unformatted = date.toDate();
                            var formatted = DateFormat('MMM dd, yyyy')
                                .format(unformatted);

                            return GestureDetector(
                              onTap: () {},
                              child: SizedBox(
                                height: 150,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text('$formatted'),
                                      Row(
                                        children: [
                                          GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  if (selectedIndices.contains(index)) {
                                                    selectedIndices.remove(index);
                                                  } else {
                                                    selectedIndices.add(index);
                                                  }
                                                  double total = 0;
                                                  for (var itms in selectedIndices) {
                                                    var item = docs[itms].data() as Map<String, dynamic>;
                                                    var id = docs[itms].id;
                                                    double price = (item['price'] as num).toDouble();
                                                    double quantity = (item['quantity'] as num).toDouble();
                                                    double total1 = price * quantity;

                                                    total = total + total1;
                                                  }
                                                  grandToatl = total;
                                                });
                                              },
                                              child: selectedIndices
                                                  .contains(index)
                                                  ? Icon(Icons.check_box)
                                                  : Icon(
                                                  Icons
                                                      .check_box_outline_blank)),
                                          ClipRRect(
                                            borderRadius:
                                            BorderRadius.circular(25),
                                            child: Card(
                                              child: Image.network(
                                                image,
                                                fit: BoxFit.cover,
                                                width: 100,
                                                height: 100,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 15),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  title.split(' ').take(2).join(' '),
                                                  style: TextStyle(fontSize: 18),
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                                SizedBox(height: 10),
                                                Row(
                                                  children: [
                                                    Image.asset(
                                                      'assets/images/time_color.png',
                                                      height: 25,
                                                    ),
                                                    SizedBox(width: 5),
                                                    Text('${time} min')
                                                  ],
                                                ),
                                                SizedBox(height: 12),
                                                Text('\$${price}',
                                                    style:
                                                    TextStyle(fontSize: 22))
                                              ],
                                            ),
                                          ),

                                          // <-- REPLACED Flexible with SizedBox here to avoid error
                                          SizedBox(
                                            child: Padding(
                                              padding:
                                              const EdgeInsets.all(5.0),
                                              child: Card(
                                                child: Align(
                                                  alignment: Alignment.bottomRight,
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.end,
                                                    children: [
                                                      Card(
                                                        child: Icon(
                                                          Icons.remove,
                                                          size: 20,
                                                        ),
                                                      ),
                                                      SizedBox(width: 4),
                                                      Text('$quantity'),
                                                      SizedBox(width: 4),
                                                      Card(
                                                        color: Colors.green,
                                                        child: GestureDetector(
                                                            onTap: () async {
                                                              var cardPointer =  await FirebaseFirestore.instance.collection('users').
                                                              doc(authServices.value.currentUser!.uid).collection('cartItems');
                                                              var data = await cardPointer.doc(id).get();
                                                              var item = data.data() as Map<String,dynamic>;
                                                              var currentQuantity = item['quantity'];
                                                              await cardPointer.doc(id).update({
                                                                'quantity':currentQuantity+1
                                                              });
                                                              setState(() {});
                                                            },
                                                            child: Icon(Icons.add)),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),

                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          });
                    }),
              );
            }),
            if (selectedIndices.length != 0)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              if (selectedIndices.length == tempDocs) {
                                selectedIndices.clear();
                                grandToatl = 0;
                              } else {
                                selectedIndices.clear();
                                for (int i = 0; i < tempDocs; i++) {
                                  selectedIndices.add(i);
                                }

                                double total = 0;
                                for (var items in selectedIndices) {
                                  var item = docList[items].data() as Map<String, dynamic>;
                                  double price = (item['price'] as num).toDouble();
                                  double quantity = (item['quantity'] as num).toDouble();
                                  total += price * quantity;
                                }
                                grandToatl = total;
                              }
                            });
                          },
                          child: selectedIndices.length == tempDocs
                              ? Icon(Icons.check_box)
                              : Icon(Icons.check_box_outline_blank),
                        ),
                        SizedBox(width: 5),
                        Text('All', style: TextStyle(fontSize: 16))
                      ],
                    ),
                    SizedBox(width: 55),
                    Column(
                      children: [
                        Row(
                          children: [
                            Text('Subtotal:', style: TextStyle(fontSize: 16)),
                            SizedBox(width: 3),
                            Text('\$${grandToatl}',
                                style: TextStyle(
                                    color: Colors.orange.shade600,
                                    fontSize: 20)),
                          ],
                        ),
                        Text('Shipping Charge : \$2.0'),
                      ],
                    ),
                    Row(
                      children: [
                        OutlinedButton(
                          onPressed: () {
                            for (var index in selectedIndices) {
                              var id = docList[index].id;
                              ids.add(id);
                            }
                            Provider.of<CartProvider>(context, listen: false)
                                .confirmOrder(docList, ids);
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.deepOrange.shade600,
                            side: BorderSide(color: Colors.grey),
                          ),
                          child: Text(
                            'Place Order (${selectedIndices.length})',
                            style: TextStyle(fontSize: 14, color: Colors.white),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              )
          ],
        ),
      ),
    );
  }
}
