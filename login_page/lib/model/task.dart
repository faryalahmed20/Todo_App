class TaskModel {
  String title = '';
  String? description;
  bool isDone = false;
  DateTime? dateTime;
  TaskModel({
    required this.title,
    this.description,
    this.isDone = false,
    DateTime? taskdate,
 }):dateTime= taskdate ?? DateTime.now();

 Map <String,dynamic> toMap(){
   Map <String,dynamic> data =Map <String,dynamic>(); 
   data['title'] = this.title;
   data['description'] = this.description;
   data['isDone'] = this.isDone;
   data['dateTime'] = dateTime.toString();
   return data;
   }

  TaskModel.fromMap(Map <String,dynamic> data){
    title = data['title'];
    description = data['description'];
    isDone = data['isDone'];
    dateTime= DateTime.parse(data['dateTime']);
     

  }


}
