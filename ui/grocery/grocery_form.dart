import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grocery_project/models/grocery.dart';


class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key});

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itenName = "";
  String quantity = "" ;
  int? get quantity2 => int.tryParse(quantity);
  bool get showMessage => itenName.isNotEmpty;
  bool get isValueValid => itenName.length >= 5 && itenName.contains("ronan");

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)
 bool get QuanValid{
  if(quantity2==null || quantity2!<5 || quantity2!>10){
    return false ;
  }
  return true ;
 }
  // TODO Task 2.2 : add the selected category state
 GroceryCategory itemCat =  GroceryCategory.fruit ;
  // TODO Task 2.3 : add a getter isFormValid
  bool get isFormValid{
    if(isValueValid && QuanValid){
      return true ;
    }
    return false ;
  } 
  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    final Grocery newGro = Grocery(
    name: itenName,
    quantity: quantity2!,
    category: itemCat,
  );
    //  2 - Send it back to the GroceryScreen and close the form
    Navigator.pop(context, newGro);
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  void onNameChanged(String newValue) {
    setState(() {
      itenName = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add a new item", style: TextStyle(fontSize: 20)),
          TextField(
            decoration: InputDecoration(label: Text("Title")),
            onChanged: onNameChanged,
          ),
          if (showMessage)
            Text(messageText, style: TextStyle(color: messageColor)),

          // TODO Task 2.1 : add the quantity TextField (digits only) + its message
                        TextField(
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (value) {
                  setState(() {
                    quantity = value;
                  });
                },
              ),
                      if (quantity.isNotEmpty)
                      Text(
                        QuanValid ? "Valid" : "Quantity must be between 5 and 10",
                        style: TextStyle(
                          color: QuanValid ? Colors.green : Colors.red,
                        ),
                      ),

          // TODO Task 2.2 : add the category DropdownButton
                     DropdownButton<GroceryCategory>(
                      value: itemCat,
                      items: GroceryCategory.values.map((category) {
                        return DropdownMenuItem(
                          value: category,
                          child: Text(category.label),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                              setState(() {
                                itemCat = value;
                              });
                            }
                      },
                    ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              // TODO Task 2.3 : disable this button when the form is invalid
              ElevatedButton(onPressed: isFormValid ? onCreate : null , child: Text("Create")),
            ],
          ),
        ],
      ),
    );
  }
}
