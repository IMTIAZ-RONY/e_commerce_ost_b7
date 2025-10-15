import "package:flutter/material.dart";
import "app_colors.dart";

class AppThemeData{
 static ThemeData get lightThemeData{
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: AppColors.themeColor,
      progressIndicatorTheme: ProgressIndicatorThemeData(color: AppColors.themeColor),
      scaffoldBackgroundColor: Colors.white,
      appBarTheme:AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 3,
      ),
      textTheme: TextTheme(
        titleLarge:TextStyle(
          fontSize:28,
          fontWeight: FontWeight.w600,
        )
      ),
      inputDecorationTheme: InputDecorationTheme(
        fillColor:Colors.white,
        filled: true,
        hintStyle:TextStyle(color: Colors.grey,fontWeight:FontWeight.w400 ) ,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.themeColor,width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.themeColor, width:1 ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.red,width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.themeColor,
          foregroundColor: Colors.white,
          fixedSize: Size.fromWidth(double.maxFinite),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            //side: BorderSide(color: Colors.yellowAccent,width:2 ),
          ),
          padding: EdgeInsets.symmetric(vertical:16 ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: AppColors.themeColor,
      ),),

    );
  }
 static ThemeData get darkThemeData{
   return ThemeData(
     useMaterial3: true,
     colorSchemeSeed: AppColors.themeColor,
     progressIndicatorTheme: ProgressIndicatorThemeData(color: AppColors.themeColor),
     brightness: Brightness.dark,

   );
  }
  //if use without get it code like below
/*static ThemeData lightsThemeData(){
   return ThemeData(
     useMaterial3: true,
     colorSchemeSeed: AppColors.themeColor,
     progressIndicatorTheme: ProgressIndicatorThemeData(color: AppColors.themeColor),
     scaffoldBackgroundColor: Colors.white,


   );
}
static ThemeData darksThemeData(){
   return ThemeData(
     useMaterial3: true,
     colorSchemeSeed: AppColors.themeColor,
     progressIndicatorTheme: ProgressIndicatorThemeData(color: AppColors.themeColor),
     scaffoldBackgroundColor: Colors.white,


   );
}*/

}
/*
📌 কোড বিশ্লেষণ
import "package:flutter/material.dart";
import "app_colors.dart";
এখানে আমরা Flutter এর material.dart (UI বানানোর জন্য) এবং আমাদের নিজের ফাইল app_colors.dart ইমপোর্ট করেছি।
class AppThemeData {

👉 এখানে আমরা একটা class বানিয়েছি যার নাম AppThemeData।
👉 Class মানে হচ্ছে একটা design বা নকশা। এর ভেতরে আমরা বিভিন্ন জিনিস (property, method ইত্যাদি) রাখতে পারি।

 static ThemeData get lightThemeData {

👉 এখানে static মানে হচ্ছে — এই জিনিসটা (property) class-এর সাথে সরাসরি যুক্ত থাকবে।

    মানে তুমি object বানানো ছাড়া সরাসরি ব্যবহার করতে পারবে:

    AppThemeData.lightThemeData

👉 ThemeData হলো Flutter এর একটা class যা theme (রং, background, UI style) ধরে রাখে।

👉 get lightThemeData 👉 এখানে get ব্যবহার করা হয়েছে।

    get মানে হলো, এটাকে আমরা property এর মতো ব্যবহার করতে পারবো, কিন্তু ভেতরে আসলে এটা একটা function (method)।

    উদাহরণ:

    var theme = AppThemeData.lightThemeData;

    এখানে মনে হবে lightThemeData একটা variable, কিন্তু আসলে ভেতরে function call হচ্ছে।

return ThemeData(
  useMaterial3: true,
  colorSchemeSeed: AppColors.themeColor,
  progressIndicatorTheme: ProgressIndicatorThemeData(color: AppColors.themeColor),
  scaffoldBackgroundColor: Colors.white,
);

👉 এখানে আমরা ThemeData নামের একটা object তৈরি করেছি।

    ThemeData Flutter এর একটি predefined class।

    এর ভেতরে আমরা property set করছি (Material 3, color, progress bar color, background color)।

static ThemeData get darkThemeData {
   return ThemeData(
     useMaterial3: true,
     colorSchemeSeed: AppColors.themeColor,
     progressIndicatorTheme: ProgressIndicatorThemeData(color: AppColors.themeColor),
     brightness: Brightness.dark,
   );
}

👉 একইভাবে আমরা dark theme এর জন্য আরেকটা ThemeData object বানালাম।
📌 তাহলে এখানে কোনটা কী?

    Class 👉 AppThemeData

    Method (getter method) 👉 lightThemeData এবং darkThemeData (কারণ এগুলো get ব্যবহার করছে)

    Object 👉 ThemeData(...) (কারণ এখানে new object বানানো হচ্ছে)

    Property/Variable এর মতো ব্যবহার করা যায় 👉 AppThemeData.lightThemeData

📌 get কেন ব্যবহার করা হলো?

👉 get দিলে বাইরে থেকে এটা variable এর মতো দেখাবে, function এর মতো না।

    Without get:

AppThemeData.lightThemeData(); // function এর মতো কল করতে হতো

With get:

    AppThemeData.lightThemeData; // variable এর মতো ব্যবহার করা যায়

এটা কোডকে clean এবং সহজ করে।

🔑 সংক্ষেপে:

    AppThemeData 👉 Class

    lightThemeData & darkThemeData 👉 getter methods (static property এর মতো কাজ করে)

    ThemeData(...) 👉 object তৈরি হচ্ছে

    get ব্যবহার করা হয়েছে যাতে method কে property এর মতো ব্যবহার করা যায়।

    তুমি যদি get ব্যবহার না করো, তাহলে কোডের structure একটু আলাদা হবে। আমি আগে get সহ এবং ছাড়া দুইটা উদাহরণ দেখাই, তারপর ব্যাখ্যা দেই।

✅ ১. get ব্যবহার করলে (তোমার কোডের মতো)
class AppThemeData {
  static ThemeData get lightThemeData {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: Colors.blue,
      scaffoldBackgroundColor: Colors.white,
    );
  }

  static ThemeData get darkThemeData {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: Colors.blue,
      brightness: Brightness.dark,
    );
  }
}

void main() {
  var light = AppThemeData.lightThemeData; // property এর মতো
  var dark = AppThemeData.darkThemeData;   // property এর মতো
}
👉 এখানে তুমি .lightThemeData লিখলেই কাজ হবে, function কল করার দরকার নাই।

✅ ২. get ছাড়া করলে (normal static method হিসেবে)
class AppThemeData {
  static ThemeData lightThemeData() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: Colors.blue,
      scaffoldBackgroundColor: Colors.white,
    );
  }

  static ThemeData darkThemeData() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: Colors.blue,
      brightness: Brightness.dark,
    );
  }
}

void main() {
  var light = AppThemeData.lightThemeData(); // এখানে () দিয়ে কল করতে হবে
  var dark = AppThemeData.darkThemeData();   // এখানে () দিয়ে কল করতে হবে
}
}

👉 এখানে তুমি .lightThemeData() (brackets সহ) কল করতে হবে, কারণ এগুলো method (function)।
📌 পার্থক্য

    get দিলে:

AppThemeData.lightThemeData

(variable এর মতো ব্যবহার হয়)

get না দিলে:

    AppThemeData.lightThemeData()

    (function এর মতো ব্যবহার হয়, অবশ্যই () দিতে হবে)

*/
