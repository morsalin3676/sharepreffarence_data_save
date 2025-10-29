import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  TextEditingController _nameTEcontroller = TextEditingController();
  TextEditingController _phoneTEcontroller = TextEditingController();

  String namekye = "name";
  String phonekye = "phone";
  var Studentinfo;

  Future _save() async {
    String namedata = _nameTEcontroller.text;
    int phonedata = int.parse(_phoneTEcontroller.text);
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString(namekye, namedata);
    pref.setInt(phonekye, phonedata);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Succesful save data")));
  }

  Future _get() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    var Nameinfo = pref.get(namekye);
    var Phoneinfo = pref.getInt(phonekye);
    Studentinfo = "name: $Nameinfo phone: $Phoneinfo";
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Succesful read data")));
    setState(() {});
  }

  Future _delet() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.remove(namekye);
    pref.remove(phonekye);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Succesful remove data")));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("sharepefarence"),
        backgroundColor: Colors.greenAccent,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _nameTEcontroller,
              decoration: InputDecoration(
                hintText: "Name here",
                labelText: "Name here",
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _phoneTEcontroller,
              decoration: InputDecoration(
                hintText: "phone here",
                labelText: "phone here",
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(onPressed: _save, child: Text('save')),
              ElevatedButton(onPressed: _get, child: Text('get')),
              ElevatedButton(onPressed: _delet, child: Text('delet')),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          Text(Studentinfo ?? ''),
        ],
      ),
    );
  }
}
