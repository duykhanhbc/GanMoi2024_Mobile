import 'package:dichvucapnuoc/controls/survey_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardLocation extends StatefulWidget {
  const CardLocation({super.key});

  @override
  State<CardLocation> createState() => _CardLocationState();
}

class _CardLocationState extends State<CardLocation> {
  @override
  Widget build(BuildContext context) {
    SurveyController surveyCtl = Get.find();

    return Container(

      margin: EdgeInsets.all( 10),
      child: Obx(()=> surveyCtl.isLoadingLocation.value==true?Container(
        width: 40,
          height: 40,
          child: CircularProgressIndicator(


          )):
    Column(

        children: [
        Container(
          margin: EdgeInsets.only(bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Container(
              margin: EdgeInsets.only(right: 10),
                  child: Text("Kinh độ:")),
              Expanded(child: Obx(()=>Text(surveyCtl.locationData!.value.longtitude==null?"":surveyCtl.locationData!.value!.longtitude!.toString()  ))),
              Container(
                  margin: EdgeInsets.only(right: 10),
                  child: Text("Vĩ độ:")),
              Expanded(child: Obx(()=>Text(surveyCtl.locationData!.value.latitude==null?"":surveyCtl.locationData!.value!.latitude!.toString()  ))),
            ],
          ),
        ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 150,
                child: ElevatedButton(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        "Lấy vị trí",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),
                      Icon(
                        Icons.location_on,
                        color: Colors.white,
                      ),
                    ],
                  ),
                  onPressed: () async{
                    surveyCtl.getLocation();
                  },
                  style: ElevatedButton.styleFrom(
                      minimumSize: Size.fromHeight(40),
                      backgroundColor: Color(0xFF1182C6),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20))),
                ),

              ),
            ],
          )
        ],
      ),
      )
    );
  }
}
