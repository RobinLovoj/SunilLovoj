List<UserDetailsList> userDetailsList = [
  UserDetailsList(title: 'Total Order Count:', sub_title: '4050'),
  UserDetailsList(title: 'Amount Pending:', sub_title: '2450'),
  UserDetailsList(title: 'Joining Date:', sub_title: '20/08/20'),
  UserDetailsList(title: 'Role:', sub_title: 'Cutter'),
  UserDetailsList(title: 'ID Proof:', sub_title: 'Aadhar'),
  UserDetailsList(title: 'No / Contact:', sub_title: '1234567890'),
  UserDetailsList(title: 'Own:', sub_title: 'home , other'),
  UserDetailsList(title: 'Email:', sub_title: 'lovoj@gmail.com'),
  UserDetailsList(title: 'User ID:', sub_title: 'lovo1234'),
  UserDetailsList(title: 'Salary:', sub_title: 'Per-Month-20000'),
];

class UserDetailsList {
  String title;
  String sub_title;
  UserDetailsList({required this.title, required this.sub_title});
}
