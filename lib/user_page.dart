import 'package:flutter/material.dart';

class UserPage extends StatelessWidget {
  final Map<String, dynamic> data;

  const UserPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${data['firstName']} ${data['lastName']}"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(
                  data['image'] ??
                      "https://via.placeholder.com/150",
                ),
              ),
            ),

            const SizedBox(height: 20),

            bigTitle("Basic Info"),
            info("ID", data["id"]),
            info("First Name", data["firstName"]),
            info("Last Name", data["lastName"]),
            info("Maiden Name", data["maidenName"]),
            info("Username", data["username"]),
            info("Email", data["email"]),
            info("Phone", data["phone"]),
            info("Age", data["age"]),
            info("Gender", data["gender"]),
            info("Birth Date", data["birthDate"]),
            info("Blood Group", data["bloodGroup"]),
            info("Height", data["height"]),
            info("Weight", data["weight"]),
            info("Eye Color", data["eyeColor"]),
            info("IP", data["ip"]),
            info("MAC Address", data["macAddress"]),
            info("University", data["university"]),
            info("Role", data["role"]),

            
            info("Color", data["hair"]?["color"]),
            info("Type", data["hair"]?["type"]),

            
            info("Street", data["address"]?["address"]),
            info("City", data["address"]?["city"]),
            info("State", data["address"]?["state"]),
            info("Postal Code", data["address"]?["postalCode"]),
            info("Country", data["address"]?["country"]),

            
            info("Card Type", data["bank"]?["cardType"]),
            info("Card Number", data["bank"]?["cardNumber"]),
            info("Expire", data["bank"]?["cardExpire"]),
            info("Currency", data["bank"]?["currency"]),
            info("IBAN", data["bank"]?["iban"]),

            
            info("Name", data["company"]?["name"]),
            info("Department", data["company"]?["department"]),
            info("Title", data["company"]?["title"]),
            info("Company Address",
                data["company"]?["address"]?["address"]),

        
            info("Coin", data["crypto"]?["coin"]),
            info("Wallet", data["crypto"]?["wallet"]),
            info("Network", data["crypto"]?["network"]),
          ],
        ),
      ),
    );
  }

  Widget info(String title, dynamic value) {
    if (value == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        "$title: $value",
        style: const TextStyle(fontSize: 16),
      ),
    );
  }

  Widget bigTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
