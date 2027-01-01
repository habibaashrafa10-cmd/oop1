class Holiday{
String name="" ;
int day =0;
String month="";

Holiday(this.name, this.day, this.month);
  static bool inSameMonth(Holiday h1, Holiday h2) {
  return h1.month == h2.month;
}

static double avgDate(List<Holiday> holidays) {
  int sum = 0;

  for (int i = 0; i < holidays.length; i++) {
    sum += holidays[i].day;
  }

  return sum / holidays.length;
}

}
void main(){
  Holiday h1 = Holiday("Labor Day", 1, "May");
  Holiday h2 = Holiday("Child Day", 20, "November");
  print(Holiday.inSameMonth(h1, h2));

  // Test avgDate
  List<Holiday> holidays = [
    h1,
    h2,
    Holiday("Independence Day", 4, "July")
  ];

  print(Holiday.avgDate(holidays));
}


  




