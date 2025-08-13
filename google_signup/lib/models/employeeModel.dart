class EmployeeData{


final String employeeId;
final String name;
final String branch;
final String designation;
final String email;

EmployeeData({

  required this.employeeId,
   required this.name,
    required this.branch,
     required this.designation,
      required this.email,
});

Map<String, dynamic> toJson()=>{

  'employeeId':employeeId,
  'name':name,
  'branch':branch,
 'designation': designation,
 'email':email,
};
factory EmployeeData.fromJson(Map<String,dynamic> json){

return EmployeeData(
  employeeId: json['employeeId']??'', 
  name: json['name']??'',  
  branch: json['branch']??'', 
  designation:json['designation']??'', 
   email: json['email']??'', 
);
}

}