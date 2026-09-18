import '../../../../Model/data_model.dart';

class DataServices {
  Future<List<DataModel>> getInfo() async {
    List<Map<String, dynamic>> mockData = [
      {
        "id": 1,
        "name": "Banff",
        "description": "Banff National Park is Canada's oldest national park, established in 1885. Located in Alberta's Rocky Mountains, Banff encompasses 6,641 square kilometres of mountainous terrain, with many glaciers, ice fields, and dense coniferous forest.",
        "price": 2999,
        "stars": 4,
        "people": 5,
        "selected_people": 4,
        "img": "8533472_1920.jpg",
        "location": "Canada, Alberta"
      },
      {
        "id": 2,
        "name": "Yasawa",
        "description": "Yasawa is a volcanic archipelago in the Western Division of Fiji. The group, with a total area of 135 square kilometers, consists of about twenty volcanic islands known for pristine beaches.",
        "price": 1500,
        "stars": 5,
        "people": 4,
        "selected_people": 2,
        "img": "4eeb57_e6f835f83fa640c48d991d3f3b8c8017~mv2.jpg",
        "location": "Fiji, Yasawa"
      },
      {
        "id": 3,
        "name": "Moraine Lake",
        "description": "Moraine Lake is a glacially fed lake in Banff National Park, situated in the Valley of the Ten Peaks. It is famous for its brilliant blue-green color resulting from light refracting off rock flour.",
        "price": 3456,
        "stars": 5,
        "people": 5,
        "selected_people": 3,
        "img": "unnamed.webp",
        "location": "Canada, Alberta"
      },
      {
        "id": 4,
        "name": "Santorini",
        "description": "Santorini is one of the Cyclades islands in the Aegean Sea. It was devastated by a volcanic eruption in the 16th century BC, forever shaping its rugged landscape and whitewashed houses.",
        "price": 2500,
        "stars": 4,
        "people": 3,
        "selected_people": 1,
        "img": "47835842.jpg",
        "location": "Greece, Aegean"
      },
      {
        "id": 5,
        "name": "Kyoto Temple",
        "description": "Kyoto, formerly the capital of Japan, is famous for its numerous classical Buddhist temples, gardens, imperial palaces, Shinto shrines and traditional wooden houses.",
        "price": 1800,
        "stars": 5,
        "people": 4,
        "selected_people": 4,
        "img": "4eeb57_e6f835f83fa640c48d991d3f3b8c8017~mv2.jpg",
        "location": "Japan, Kyoto"
      }
    ];

    return mockData.map((e) => DataModel.fromJson(e)).toList();
  }
}








































// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:travel_cubit_app/Core/Model/model.dart';

// class DataServices {
//   String baseUrl = "http://mark.bslmeiyu.com/api";

//   Future<List<DataModel>> getInfo() async {
//     var apiUrl = '/getplaces';
    
//     try {
//       http.Response res = await http.get(Uri.parse(baseUrl + apiUrl));
      
//       if (res.statusCode == 200) {
//         List<dynamic> list = json.decode(res.body);
//         return list.map((e) => DataModel.fromJson(e)).toList();
//       } else {
//         return <DataModel>[];
//       }
//     } catch (e) {
//       debugPrint(e.toString());
//       return <DataModel>[];
//     }
//   }
// }
