import 'package:flutter/material.dart';
import 'package:learnn/views/pages/expandableFlexiblePage.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key, required this.title});
  final String title;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  TextEditingController controller = TextEditingController();
  bool? isChecked = false;
  bool? isCheckedw = false;
  bool isSwitched = false;
  double sliderValue = 0.0;
  String? menuItem;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        leading: BackButton(
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        automaticallyImplyLeading:
            false, //this is turn off the back button but still we can go back using device back button
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      duration: Duration(seconds: 5),
                      content: Text("Hello"),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                child: Text("Open Snackbar"),
              ),
              DropdownButton(
                value: menuItem,
                hint: Text("clikie"),
                items: [
                  DropdownMenuItem(value: "other1", child: Text("other1")),
                  DropdownMenuItem(value: "other2", child: Text("other2")),
                  DropdownMenuItem(value: "other3", child: Text("other3")),
                ],
                onChanged: (String? value) {
                  setState(() {
                    menuItem = value;
                  });
                },
              ),
              TextField(
                controller: controller,
                decoration: InputDecoration(border: OutlineInputBorder()),
                onEditingComplete: () => setState(() {}),
              ),
              Text(controller.text),
              Checkbox(
                tristate: true,
                value: isCheckedw,
                onChanged: (bool? value) {
                  setState(() {
                    isCheckedw = value;
                  });
                },
              ),
              CheckboxListTile(
                tristate: true,
                title: Text("Click me 🥹"),
                value: isChecked,
                onChanged: (bool? value) {
                  setState(() {
                    isChecked = value;
                  });
                },
              ),
              Switch.adaptive(
                value: isSwitched,
                onChanged: (bool value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ),
              SwitchListTile.adaptive(
                title: Text("this is switch"),
                value: isSwitched,
                onChanged: (bool value) {
                  setState(() {
                    isSwitched = value;
                  });
                  debugPrint(isSwitched.toString());
                },
              ),
              Slider.adaptive(
                min: 0,
                max: 100,
                divisions: 10,
                value: sliderValue,
                onChanged: (double value) {
                  setState(() {
                    sliderValue = value;
                  });
                  debugPrint(sliderValue.toString());
                },
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    splashColor: const Color.fromARGB(255, 54, 212, 244),
                    onTap: () {
                      debugPrint('faultie boxie😗clicked bruh');
                    },
                    child: Container(
                      height: 100,
                      width: 100,

                      decoration: BoxDecoration(
                        // Replace color with decoration
                        color: const Color.fromARGB(31, 128, 105, 149),
                        borderRadius: BorderRadius.circular(12), // Add this
                      ),
                    ),
                  ),
                  //issued one ~ ^
                  Ink(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(18, 128, 105, 149),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      splashColor: const Color.fromARGB(255, 111, 37, 222),
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        debugPrint('boxie😘clicked bruh');
                      },
                      child: SizedBox(height: 100, width: 100),
                    ),
                  ),
                ],
              ),

              // fixed one ^
              GestureDetector(
                onTap: () {
                  debugPrint('giffie clicked bruh');
                },
                child: Image.asset('assets/images/ezgif.com-effects.gif'),
              ),

              Image.asset('assets/images/pxfuel.jpg'),
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        //instead of alertdiaglog we can also use aboutdialog it has default license content
                        title: Text("Alert Text"),
                        content: Text("Alert content"),
                        actions: [
                          FilledButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text("Close"),
                          ),
                        ],
                      );
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(174, 3, 137, 57),
                  foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                  shadowColor: const Color.fromARGB(255, 232, 237, 72),
                ),
                child: Text("Open Dialog"),
              ),
              SizedBox(height: 10.0),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    //here instead of push we can also use pushreplacement which actually replaces the page instead of stacking it.
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return ExpandableFlexiblePage();
                      },
                    ),
                  );
                },
                child: Text("show Flexible and Expanded"),
              ),
              Divider(),
              ElevatedButton(onPressed: () {}, child: Text("submit🧟‍♀️")),
              Divider(color: Colors.teal, thickness: 5.0),
              FilledButton(onPressed: () {}, child: Text("submit🤑")),
              Divider(),
              TextButton(onPressed: () {}, child: Text("submit🕹️")),
              Divider(color: Colors.teal, thickness: 5.0, endIndent: 20.0),
              OutlinedButton(onPressed: () {}, child: Text("submit👆")),
              CloseButton(),
              IconButton(onPressed: () {}, icon: Icon(Icons.add)),
              SizedBox(height: 50.0, child: VerticalDivider()),
              BackButton(color: Colors.blue),
            ],
          ),
        ),
      ),
    );
  }
}
