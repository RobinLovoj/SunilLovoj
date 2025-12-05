import 'package:flutter/material.dart';
import 'package:lovoj/app/app_color/app_color.dart';
import 'package:lovoj/fabric/presentation/add_fabric/steps/add_fabric_details_step.dart';
import 'package:lovoj/fabric/presentation/add_fabric/steps/add_fabric_roll_step.dart';
import 'package:lovoj/fabric/presentation/add_fabric/steps/add_fabric_rolls_succesfully.dart';
import 'package:lovoj/fabric/presentation/add_fabric/steps/setup_model_step.dart';
import 'package:lovoj/fabric/widget/stepper/add_fabric_stepper.dart';

List<AddFabSteps> addFabSteps = [
  AddFabSteps(
    label: "Setup 3d Model",
    activeColor: AppColor.pinkButton,
    inactiveColor: Color(0xffD9D9D9),
    widget: SetupModelStepPage(),
  ),
  AddFabSteps(
    label: "Add Fabric Details",
    activeColor: AppColor.pinkButton,
    inactiveColor: Color(0xffD9D9D9),
    widget: AddFabricDetailsStep(),
  ),
  AddFabSteps(
    label: "Add Fabric Rolls",
    activeColor: AppColor.pinkButton,
    inactiveColor: Color(0xffD9D9D9),
    widget: AddFabricRollStep(),
  ),
  AddFabSteps(
    label: "Finish",
    activeColor: AppColor.pinkButton,
    inactiveColor: Color(0xffD9D9D9),
    widget: AddFabricRollSuccessPage(),
  ),
];

class ShowFabricDetails {
  final String fabricNumber;
  final String fabricBrand;
  final String fabricCategory;
  final String characters;
  final List<String> colors;
  final String material;
  final String type;
  final String season;
  final String discount;
  final String moreInfo;
  final List<ShowFabRollDetails> rollDetails;

  ShowFabricDetails(
      {required this.fabricNumber,
      required this.fabricBrand,
      required this.fabricCategory,
      required this.characters,
      required this.colors,
      required this.material,
      required this.type,
      required this.season,
      required this.discount,
      required this.moreInfo,
      required this.rollDetails});
}

class ShowFabRollDetails {
  final String rollLength;
  final String rollCount;
  final String fabPrice;
  final String disPrice;
  final String? stockLocation;
  final String? warehouse_Location;

  ShowFabRollDetails({
    required this.rollLength,
    required this.rollCount,
    required this.fabPrice,
    required this.disPrice,
    this.stockLocation,
    this.warehouse_Location,
  });
}

class Fabricomposition {
  String fabriComposition;
  List<String> subFabric;
  Fabricomposition({
    required this.fabriComposition,
    required this.subFabric,
  });
}

List<Fabricomposition> compositionList = [
  Fabricomposition(fabriComposition: 'Cotton', subFabric: [
    "100% Cotton",
    "Cotton Poplin",
    "Cotton Poplin Lycra",
    "Cotton Mulmul (Muslin)",
    "Cotton Voile",
    "Organic Cotton Voile",
    "Cotton Twill",
    "Cotton Twill Lycra",
    "Cotton Lawn",
    "Cotton Cambric",
    "Giza Cotton Satin",
    "Cotton Linen",
    "Cotton Sheeting",
    "Cotton Silk",
    "Cotton Duck Canvas",
    "Cotton Single Jersey",
    "Cotton Lycra Spandex",
    "Cotton French Terry",
    "Cotton Slub",
    "Cotton Slub Jersey",
    "Cotton Jersey Pique",
    "Cotton Flex",
    "Cotton Satin",
    "Cotton Satin Lycra",
    "Premium Cotton Satin",
    "Cotton Lurex",
    "Cotton Drill",
    "Seersucker Cotton",
  ]),
  Fabricomposition(fabriComposition: 'Viscose', subFabric: [
    "100% Viscose",
    "Viscose Crepe",
    "Viscose Royal Crepe",
    "Viscose Moss Crepe",
    "Viscose Moss Satin",
    "Viscose Georgette",
    "Viscose Cotton Georgette",
    "Viscose Chiffon",
    "Viscose Lycra Spandex",
    "Viscose Slub",
    "Viscose Twill",
    "Viscose Lawn",
    "Viscose Poplin",
    "Viscose Marocaine",
    "Viscose Satin",
  ]),
  Fabricomposition(fabriComposition: 'Silk', subFabric: [
    "Silk Satin",
    "Silk Chanderi",
    "Silk Habotai",
    "Silk Tabby",
    "Silk Flat Chiffon",
    "Silk Crepe",
    "Silk Organza",
    "Silk Georgette",
    "Silk Twill",
    "Raw Silk",
    "Silk Crepe",
    "Mulberry Silk",
    "Peace Silk (Ahimsa)",
    "Silk Brocade",
    "Silk Jersey",
    "Silk Wool",
    "Taffeta Silk",
    "Silk Velvet",
  ]),
  Fabricomposition(fabriComposition: 'Rayon', subFabric: ["100% Rayon", "Rayon Flex", "Rayon Challis", "Rayon Crepe"]),
  Fabricomposition(fabriComposition: 'Polyester', subFabric: [
    "100% Polyester",
    "Polyester Satin",
    "Polyester Velvet",
    "Polyester Lycra Spandex",
    "Polyester Georgette",
    "Poly Georgette Satin",
    "Polyester Chiffon",
    "Polyester Crepe",
    "Polyester Duck",
    "Polyester Taffeta",
    "100% Polyester Herpa",
    "Polyester Mesh",
  ]),
  Fabricomposition(fabriComposition: 'Modal', subFabric: ["100% Modal", "Modal Muslin", "Modal Satin"]),
  Fabricomposition(fabriComposition: 'Bamboo', subFabric: [
    "100% Bamboo",
    "100% Bamboo Stripe",
    "Bamboo Muslin",
    "Bamboo Silk",
    "Bamboo Lycra",
    "Bamboo Jersey",
    "Bamboo Lycra Jersey",
    "Bamboo Lyocell",
  ]),
  Fabricomposition(fabriComposition: '100% Linen', subFabric: ["100% Linen", "Linen Cotton Canvas"]),
  Fabricomposition(fabriComposition: '100% Tencel Satin', subFabric: ["100% Tencel Satin"]),
  Fabricomposition(fabriComposition: 'Nylon', subFabric: ["Nylon", "Nylon mesh"]),
  Fabricomposition(fabriComposition: 'Denim', subFabric: ["Polyester Denim", "Cotton Denim"]),
  Fabricomposition(fabriComposition: 'Leather', subFabric: ["Leather"]),
  Fabricomposition(fabriComposition: 'Oxford', subFabric: ["Oxford"]),
  Fabricomposition(fabriComposition: 'Wool', subFabric: ["100% Wool"]),
];

List<String> fabricProductList = [
  "Anarkali Suit",
  "Blazers",
  "Blouse",
  "Dress",
  "Gown",
  "Joggers",
  "Jeans",
  "Kurtis",
  "Kurtas Set",
  "Lehenga",
  "Nehru Jacket",
  "Pants",
  "Suits",
  "Shirt",
  "Sherwani Set",
  "Sweatshirt",
  "Shorts",
  "Sarees",
  "Skirt",
  "T-Shirt",
  "Top",
  "Tuxedo",
  "Vest",
  "Abaya",
];
