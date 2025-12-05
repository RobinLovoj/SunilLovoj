List<Map<String, String>> addressData = [
  {
    "name": "John Doe",
    "street": "Suite 685 28736 Ober brunner \nVillage, Koeppshire,",
    "city": "ND 14321",
  },
  {
    "name": "Jane Smith",
    "street": "Suite 685 28736 Ober brunner \nVillage, Koeppshire,",
    "city": "ND 14321",
  },
];

class FactoryDetailsList {
  final String factoryName;
  final String email;
  final String contactNumber;

  FactoryDetailsList({
    required this.factoryName,
    required this.email,
    required this.contactNumber,
  });
}

List<FactoryDetailsList> factoryDetailsList = [
  FactoryDetailsList(
    factoryName: 'Factory Demo',
    email: 'factory.demo@gmail.com',
    contactNumber: '7989748563',
  ),
  FactoryDetailsList(
    factoryName: 'Factory Huse',
    email: 'factory.house@gmail.com',
    contactNumber: '8998892482',
  )
];
