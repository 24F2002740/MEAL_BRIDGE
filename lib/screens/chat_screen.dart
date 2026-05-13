import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {

  final List<Map<String, String>> messages = [
    {
      "type": "bot",
      "text": "Hi 👋 How can I help you?"
    }
  ];

  final TextEditingController controller = TextEditingController();

  void sendMessage(String text) {
    setState(() {
      messages.add({"type": "user", "text": text});
      messages.add({
        "type": "bot",
        "text": getResponse(text),
      });
    });
  }
   String getResponse(String text) {
  text = text.toLowerCase();

  // 🔥 SPECIFIC FIRST

  if (text.contains("volunteer")) {
    return "You can become a volunteer by clicking on the Volunteer Pickup option on the home screen.";
  } 
  else if (text.contains("ngo")) {
    return "The system selects the nearest NGO based on demand, distance, and urgency.";
  } 
  else if (text.contains("pickup")) {
    return "A nearby volunteer will be assigned to pick up the food.";
  } 
  else if (text.contains("urgent")) {
    return "Urgent means the food must be picked up immediately.";
  } 
  else if (text.contains("expire")) {
    return "Food is categorized as Fresh, Expiring Soon, or Urgent based on time.";
  } 
  else if (text.contains("donate")) {
    return "You can donate food using the Donate button on the home screen.";
  }

  // 🔥 GENERAL LAST
  else if (text.contains("how")) {
    return "You can use the app features like Donate, Request, or Volunteer from the home screen.";
  }

  // DEFAULT
  else {
    return "I'm here to help! Try asking about donation, NGO, or volunteering.";
  }
}
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text("Help Assistant"),
        backgroundColor: Colors.green,
      ),

      body: Column(
        children: [

          // 💬 CHAT LIST
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];

                return Align(
                  alignment: msg["type"] == "user"
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: msg["type"] == "user"
                          ? Colors.green
                          : Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 4)
                      ],
                    ),
                    child: Text(
                      msg["text"]!,
                      style: TextStyle(
                        color: msg["type"] == "user"
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // ✍️ INPUT BOX
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: "Ask something...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.green),
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      sendMessage(controller.text);
                      controller.clear();
                    }
                  },
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}