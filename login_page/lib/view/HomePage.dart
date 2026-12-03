import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:login_page/constants/colors.dart';
import 'package:login_page/model/task.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<TaskModel> taskList = [];
  // List<int> even = [2,4,6,8];

  // convertTaskModelToString() async {
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //   Task myTask = Task(
  //     title: "Maths Homework",
  //     description: "Homework of chap 3",
  //     isDone: false,
  //     taskdate: DateTime(2024, 7, 14),
  //   );
  //   Map<String,dynamic> newMapTask = myTask.toMap();
  //   var newJsonTask = jsonEncode(newMapTask);
  //    prefs.setString('task',newJsonTask);

  // }

  // convertStringToTaskModel() async {
  //   final SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String JsonString = prefs.getString('task')??"";
  //   var mapTaskModel = jsonDecode(JsonString);
  //   Task.fromMap(mapTaskModel);
  // }


  toSaveTask() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var mapListTask = taskList.map((e)=>e.toMap()).toList();
    List <String>  jsonStringList = mapListTask.map((i)=> jsonEncode(i)).toList();
    await prefs.setStringList("TaskList", jsonStringList);
    setState(() {
      
    });
  }
 toRetriveTask() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  List<String> jsonString = prefs.getStringList("TaskList")??[];
  var mapTaskModel = jsonString.map((i)=>jsonDecode(i) ).toList();
  taskList = mapTaskModel.map((e)=> TaskModel.fromMap(e)).toList();
  setState(() {
    
  });
 }

  @override
  void initState() {
    toRetriveTask();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.of(context).size.height;
    // var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        centerTitle: true,
        title: Text("DSTP-TODO"),
        backgroundColor: AppColors.appbarColor,
        foregroundColor: AppColors.fabIconColor,
      ),
      body: ListView.builder(
        itemCount: taskList.length,
        itemBuilder: (context, index) {
          final singleTask = taskList[index];
          return Container(
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(20),

            decoration: singleTask.isDone
                ? BoxDecoration(
                    color: AppColors.inactiveCheckboxBorderColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.fabColor),
                  )
                : BoxDecoration(
                    color: const Color.fromARGB(255, 39, 37, 37),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.fabColor),
                  ),
            child: Row(
              children: [
                Checkbox(
                  side: BorderSide(color: Colors.white),
                  value: singleTask.isDone,
                  activeColor: AppColors.appbarColor,
                  onChanged: (isChecked) {
                    singleTask.isDone = isChecked!;
                    toSaveTask();
                    setState(() {});
                  },
                ),
                CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage("asset/image.jpg"),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        "${singleTask.title}",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          decoration: singleTask.isDone
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      if (singleTask.description != null) ...{
                        Text(
                          "${singleTask.description}",
                          style: TextStyle(color: Colors.white, fontSize: 15),
                        ),
                      },

                      Text(
                        "${singleTask.dateTime?.year}/${singleTask.dateTime?.month},${singleTask.dateTime?.day},",
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<int>(
                  color: Colors.white,
                  iconColor: Colors.white,
                  onSelected: (value) {
                    if (value == 1) {
                      print("Delete");
                      taskList.removeAt(index);
                      setState(() {});
                      toSaveTask();
                    } else if (value == 2) {
                      TextEditingController titleController =
                          TextEditingController(text: singleTask.title);
                      TextEditingController descriptionController =
                          TextEditingController(text: singleTask.description);

                      DateTime selectedDate = DateTime(
                        singleTask.dateTime!.year,
                        singleTask.dateTime!.month,
                        singleTask.dateTime!.day,
                      );
                      TimeOfDay selectedTime = TimeOfDay(
                        hour: singleTask.dateTime!.hour,
                        minute: singleTask.dateTime!.minute,
                      );

                      showModalBottomSheet(
                        isScrollControlled: true,
                        backgroundColor: AppColors.taskCardBgColor,
                        isDismissible: false,
                        context: context,
                        builder: (context) {
                          return StatefulBuilder(
                            builder: (context, setBottomSheet) {
                              return SafeArea(
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    bottom:
                                        MediaQuery.of(
                                          context,
                                        ).viewInsets.bottom +
                                        15,
                                    top:
                                        MediaQuery.of(context).viewInsets.top +
                                        20,
                                    left:
                                        MediaQuery.of(context).viewInsets.left +
                                        20,
                                    right:
                                        MediaQuery.of(
                                          context,
                                        ).viewInsets.right +
                                        20,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            "Update Task",
                                            style: TextStyle(
                                              color: AppColors.fabIconColor,
                                              fontSize: 23,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Spacer(),
                                          IconButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            icon: Icon(
                                              Icons.arrow_drop_down,
                                              color: AppColors.cancelIconColor,
                                              size: 40,
                                            ),
                                          ),
                                        ],
                                      ),

                                      TextField(
                                        controller: titleController,
                                        style: TextStyle(
                                          fontSize: 20,
                                          color: const Color.fromARGB(
                                            255,
                                            239,
                                            236,
                                            236,
                                          ),
                                        ),
                                        decoration: InputDecoration(
                                          filled: true,
                                          fillColor: AppColors.completedText,
                                          labelText: "Enter your Title",
                                          labelStyle: TextStyle(
                                            color: const Color.fromARGB(
                                              255,
                                              243,
                                              239,
                                              239,
                                            ),
                                            fontSize: 23,
                                          ),
                                          hintText: "Title",
                                          hintStyle: TextStyle(
                                            color: const Color.fromARGB(
                                              255,
                                              234,
                                              232,
                                              232,
                                            ),
                                            fontSize: 20,
                                          ),

                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Colors.white,
                                              width: 2,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Colors.white,
                                              width: 2,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 20),
                                      TextField(
                                        controller: descriptionController,
                                        maxLines: 8,
                                        minLines: 4,
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: Colors.white,
                                        ),
                                        decoration: InputDecoration(
                                          filled: true,
                                          fillColor: AppColors.completedText,
                                          labelText: "Enter your Description",
                                          labelStyle: TextStyle(
                                            color: const Color.fromARGB(
                                              255,
                                              239,
                                              232,
                                              232,
                                            ),
                                            fontSize: 23,
                                          ),
                                          hintText: "Add Comments Here",
                                          hintStyle: TextStyle(
                                            color: Colors.white,
                                            fontSize: 20,
                                          ),

                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Colors.white,
                                              width: 2,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Colors.white,
                                              width: 2,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 12),

                                      //Outlined Button
                                      Row(
                                        children: [
                                          Expanded(
                                            child: ElevatedButton.icon(
                                              onPressed: () async {
                                                DateTime? tempDate =
                                                    await showDatePicker(
                                                      context: context,
                                                      firstDate: DateTime(1910),
                                                      lastDate: DateTime(3000),
                                                      initialDate: selectedDate,
                                                    );
                                                if (tempDate != null) {
                                                  selectedDate = tempDate;
                                                  setBottomSheet(() {});
                                                }
                                              },
                                              label: Text(
                                                "${selectedDate.year}/${selectedDate.month}/${selectedDate.day}",
                                              ),
                                              icon: Icon(Icons.calendar_month),
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Expanded(
                                            child: ElevatedButton.icon(
                                              onPressed: () async {
                                                TimeOfDay? tempTime =
                                                    await showTimePicker(
                                                      context: context,
                                                      initialTime: selectedTime,
                                                    );
                                                if (tempTime != null) {
                                                  selectedTime = tempTime;
                                                  setBottomSheet(() {});
                                                }
                                              },
                                              label: Text(
                                                "${selectedTime.hour}/${selectedTime.minute}",
                                              ),
                                              icon: Icon(Icons.access_alarm),
                                            ),
                                          ),
                                        ],
                                      ),

                                      SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                AppColors.primaryBtnColor,
                                            foregroundColor: Colors.white,
                                          ),
                                          onPressed: () {
                                            String description =
                                                descriptionController.text;

                                            String title = titleController.text;
                                            if (title.isNotEmpty) {
                                              taskList[index] = TaskModel(
                                                title: title,
                                                description:
                                                    description,
                                                taskdate: DateTime(
                                                  selectedDate.year,
                                                  selectedDate.month,
                                                  selectedDate.day,
                                                  selectedTime.hour,
                                                  selectedTime.minute,
                                                ),
                                                isDone: singleTask.isDone,
                                              );
                                              toSaveTask();
                                              setState(() {});

                                              Navigator.pop(context);
                                            }
                                          },
                                          child: Text("ADD TASK"),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      );
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 1,
                      child: Row(
                        children: [
                          Icon(Icons.delete, color: Colors.red),
                          Text("DELETE", style: TextStyle(color: Colors.black)),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 2,
                      child: Row(
                        children: [
                          Icon(Icons.delete, color: Colors.grey),
                          Text("EDIT", style: TextStyle(color: Colors.black)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.fabIconColor,
        onPressed: () {
          TextEditingController titleController = TextEditingController();
          TextEditingController descriptionController = TextEditingController();
          DateTime selectedDate = DateTime.now();

          TimeOfDay selectedTime = TimeOfDay.now();
          showModalBottomSheet(
            isScrollControlled: true,
            backgroundColor: AppColors.taskCardBgColor,
            isDismissible: false,
            context: context,
            builder: (context) {
              return StatefulBuilder(
                builder: (context, setBottomSheet) {
                  return SafeArea(
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom + 15,
                        top: MediaQuery.of(context).viewInsets.top + 20,
                        left: MediaQuery.of(context).viewInsets.left + 20,
                        right: MediaQuery.of(context).viewInsets.right + 20,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Update Task",
                                style: TextStyle(
                                  color: AppColors.fabIconColor,
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                icon: Icon(
                                  Icons.arrow_drop_down,
                                  color: AppColors.cancelIconColor,
                                  size: 40,
                                ),
                              ),
                            ],
                          ),

                          TextField(
                            controller: titleController,
                            style: TextStyle(
                              fontSize: 20,
                              color: const Color.fromARGB(255, 239, 236, 236),
                            ),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: AppColors.completedText,
                              labelText: "Enter your Title",
                              labelStyle: TextStyle(
                                color: const Color.fromARGB(255, 243, 239, 239),
                                fontSize: 23,
                              ),
                              hintText: "Title",
                              hintStyle: TextStyle(
                                color: const Color.fromARGB(255, 234, 232, 232),
                                fontSize: 20,
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.white,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.white,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                          TextField(
                            controller: descriptionController,
                            maxLines: 8,
                            minLines: 4,
                            style: TextStyle(fontSize: 15, color: Colors.white),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: AppColors.completedText,
                              labelText: "Enter your Description",
                              labelStyle: TextStyle(
                                color: const Color.fromARGB(255, 239, 232, 232),
                                fontSize: 23,
                              ),
                              hintText: "Add Comments Here",
                              hintStyle: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.white,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.white,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                          ),
                          SizedBox(height: 12),

                          //Outlined Button
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () async {
                                    DateTime? tempDate = await showDatePicker(
                                      context: context,
                                      firstDate: DateTime(1910),
                                      lastDate: DateTime(3000),
                                      initialDate: DateTime.now(),
                                    );
                                    if (tempDate != null) {
                                      selectedDate = tempDate;
                                      setBottomSheet(() {});
                                    }
                                  },
                                  label: Text(
                                    "${selectedDate.year}/${selectedDate.month}/${selectedDate.day}",
                                  ),
                                  icon: Icon(Icons.calendar_month),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () async {
                                    TimeOfDay? tempTime = await showTimePicker(
                                      context: context,
                                      initialTime: TimeOfDay.now(),
                                    );
                                    if (tempTime != null) {
                                      selectedTime = tempTime;
                                      setBottomSheet(() {});
                                    }
                                  },
                                  label: Text(
                                    "${selectedTime.hour}/${selectedTime.minute}",
                                  ),
                                  icon: Icon(Icons.access_alarm),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryBtnColor,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () async {
                                String title = titleController.text.trim();
                                String description = descriptionController.text
                                    .trim();

                                if (title.isNotEmpty) {
                                  taskList.add(
                                    TaskModel(
                                      title: title,
                                      description: description.isNotEmpty
                                          ? description
                                          : null,
                                      taskdate: DateTime(
                                        selectedDate.year,
                                        selectedDate.month,
                                        selectedDate.day,
                                        selectedTime.hour,
                                        selectedTime.minute,
                                      ),
                                      isDone: false,
                                    ),
                                  );

                                  setState(() {});

                                  await toSaveTask();

                                  Navigator.pop(context);
                                }
                              },
                              child: Text("ADD TASK"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },

        child: Icon(Icons.add),
      ),
    );
  }
}
//Shared preference
//Task-> Map -> String(json)

//vysor //scrcpy
