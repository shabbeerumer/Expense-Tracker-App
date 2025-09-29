
import 'dart:convert';
import 'package:expense_tracker_app/Component/MySizedBox.dart';
import 'package:expense_tracker_app/Component/MyTextFormField.dart';
import 'package:expense_tracker_app/Component/mybutton.dart';
import 'package:expense_tracker_app/Component/mychart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Map<String, dynamic>> expense = [];
  TextEditingController titlecontroller = TextEditingController();
  TextEditingController categorycontroller = TextEditingController();
  TextEditingController amountcontroller = TextEditingController();

  // ✅ Store data in SharedPreferences
  Future storedata() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.setString('ourexpense', jsonEncode(expense));
  }

  // ✅ Load saved data on app start
  @override
  void initState() {
    super.initState();
    loaddata();

  }

  Future loaddata() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    var newdata = sp.getString('ourexpense');
    if (newdata != null) {
      setState(() {
        expense = List<Map<String, dynamic>>.from(jsonDecode(newdata));
      });
    }
  }

  // ✅ UI
  @override
  Widget build(BuildContext context) {
    print(expense);
    return Scaffold(
      appBar: AppBar(
        title: Center(child: const Text('Expense Tracker')),
      ),
      body: Column(
        children: [
          if(expense.isNotEmpty)

            Padding(
              padding: const EdgeInsets.only(left: 35 , top: 10),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(

                  'Total: ${expense.fold(0.0, (sum, item) => sum + (item['amount'] as double))}',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16 , ),
                ),
              ),
            ),
          if(expense.isNotEmpty)
          SizedBox(
            width: double.infinity,
              height: 170,
              child: MyChart(expenseData: expense)), // chart at top
          Expanded(
            child: ListView.builder(
              itemCount: expense.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Slidable(
                      endActionPane: ActionPane(
                        motion: const ScrollMotion(),
                        children: [
                          SlidableAction(
                            onPressed: (context) {
                              setState(() {
                                expense.removeAt(index);
                              });
                              storedata();
                            },
                            backgroundColor: const Color(0xFFFE4A49),
                            foregroundColor: Colors.white,
                            icon: Icons.delete,
                            label: 'Delete',
                          ),
                        ],
                      ),
                      child: ListTile(
                        title: Text(expense[index]['title']),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(expense[index]['category']),
                            Text(
                              DateFormat(
                                'dd/MM/yyyy',
                              ).format(DateTime.parse(expense[index]['date'])),
                            ),
                          ],
                        ),

                        trailing: Text(
                          expense[index]['amount'].toString(),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        leading: Text((index + 1).toString() ),
                      ),
                    ),
                    const Divider(),
                  ],
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text('Add Expense Data'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Mytextformfield(
                          labletext: 'Enter Title',
                          controller: titlecontroller,
                        ),
                        Mysizedbox(width: 10),
                        Mytextformfield(
                          labletext: 'Enter Category',
                          controller: categorycontroller,
                        ),
                      ],
                    ),
                    Mysizedbox(height: 10),
                    Row(
                      children: [
                        Mytextformfield(
                          labletext: 'Enter Amount',
                          controller: amountcontroller,
                          keyboardType: TextInputType.number,
                        ),
                      ],
                    ),
                    Mysizedbox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        mybutton(
                          text: 'Cancel',
                          ontap: () {
                            Navigator.pop(context);
                          },
                        ),
                        Mysizedbox(width: 5),
                        mybutton(
                          text: 'Save',
                          ontap: () {
                            if(titlecontroller.text.isNotEmpty && categorycontroller.text.isNotEmpty && amountcontroller.text.isNotEmpty)


                            setState(() {
                              expense.add({
                                'title': titlecontroller.text,
                                'category': categorycontroller.text,
                                'amount':
                                    double.tryParse(amountcontroller.text) ??
                                    0.0,
                                'date': DateTime.now().toIso8601String(),
                              });
                            });
                            storedata();
                            Navigator.pop(context);
                            titlecontroller.clear();
                            categorycontroller.clear();
                            amountcontroller.clear();
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

