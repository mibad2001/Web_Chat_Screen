import 'package:chat_bubbles/bubbles/bubble_special_one.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen>
    with SingleTickerProviderStateMixin {

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

            Container(
              margin: EdgeInsets.only(top: 10),
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              width: screenWidth * 0.47,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.deepPurple,
              ),
              child: TabBar(
                controller: _tabController,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.white,
                tabs: const [
                  Tab(text: 'DRIVER'),
                  Tab(text: 'PASSENGER'),
                ],
              ),
            ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [

                //Center(child: Text('Driver Chat')),
                DriverScreen(),
                PassengerChat(),
               // Center(child: Text('Passenger Chat')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class DriverScreen extends StatefulWidget {
  const DriverScreen({super.key});

  @override
  State<DriverScreen> createState() => _DriverScreenState();
}

class _DriverScreenState extends State<DriverScreen> {
  List<bool> isChecked = [];
  bool isCheckedAll  = false;
  String selectedUser = "";
  int selectedIndex = -1; // -1 matlab koi select nahi

  String searchQuery = "";
  String drivernumber = "";
  List<Map<String, dynamic>> chatMessages = [];
  TextEditingController messageController = TextEditingController();
  String messageSearchQuery = "";
  Map<String, int> driverMessageCounts =
  {}; // NEW: To track count of messages from drivers
  bool sendingMessage = false;
  String role = "";
  final ScrollController _scrollController = ScrollController();
  List<String> users = [
    "Ali",
    "Ahmed",
    "Sara",
    "Ahmed",
    "Sara",
    "Ayesha",
    "Ayesha",
    "Usman",
    "Ahmed",
    "Sara",
    "Ayesha",
    "Usman",
  ];
  // chatMessages = List<Map<String, dynamic>>

  void deleteMessage(int index) {
    setState(() {
      chatMessages.removeAt(index); // index ke message ko remove karo
    });
  }



  @override
  void initState() {
    super.initState();
    isChecked = List.generate(users.length, (_) => false);
  }



  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Container(
    width: w,
    color: Colors.white,
      padding: const EdgeInsets.all(10),
      child: Row(children: [
        /// LEFT PANEL - USER LIST
        Expanded(
            flex: 1,
            child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(children: [
                  /// Top Driver Section
                  Container(
                      margin: const EdgeInsets.all(
                          10), // Space from edges
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 20),
                      decoration: BoxDecoration(
                         // color: const Color(0xFFBDBDBD),
                        color: Colors.lightBlueAccent,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: const [
                            BoxShadow(
                                color: Colors.black26,
                                blurRadius: 5,
                                offset: Offset(0, 3)),
                          ]),
                      alignment: Alignment.center,
                      child: const Text("DRIVERS",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.white))),

                  /// Search Bar
                  Container(
                      color: const Color(0xFFD9D9D9),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      child: Column(children: [
                        TextField(
                            style:
                            const TextStyle(color: Colors.black),
                            cursorColor: Colors.white,
                            decoration: const InputDecoration(
                                prefixIcon: Icon(Icons.search,
                                    color: Colors.black54),
                                filled: true,
                                fillColor: Color(0xFFD9D9D9),
                                border: InputBorder.none),
                            onChanged: (text) {
                              if (mounted) {
                                setState(() {
                                  searchQuery = text.toLowerCase();
                                });
                              }
                            }),

                        // divider
                        const Padding(
                            padding: EdgeInsets.only(
                                left: 40,
                                right: 10,
                                top: 3,
                                bottom: 5),
                            child: Divider(
                              color:
                              Colors.white, // **White Divider**
                              thickness: 2, // **Thin Line**
                            )),
                      ])),

                  /// User List
                  Expanded(
                      child: ListView.builder(
                        // itemCount: drivers.length,
                          itemCount: users.length,
                          itemBuilder: (context, index) {


                            return Column(
                              children: List.generate(users.length, (index) {
                                return Column(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          selectedIndex = index; // ✅ clicked row index save
                                        });
                                      },
                                      child: Container(
                                        color: selectedIndex == index
                                            ? Colors.lightBlueAccent.withOpacity(0.3) // ✅ highlighted
                                            : Colors.transparent, // normal
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Checkbox(
                                              value: isChecked[index],
                                              onChanged: (val) {
                                                setState(() {
                                                  isChecked[index] = val ?? false;
                                                });
                                              },
                                            ),
                                            Expanded(
                                              child: Text(
                                                users[index],
                                                style: const TextStyle(
                                                    fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                                              ),
                                            ),
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                              decoration: BoxDecoration(
                                                color: Colors.red,
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: const Text(
                                                "Unread",
                                                style: TextStyle(color: Colors.white, fontSize: 12),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 10),
                                      child: Divider(color: Colors.white, thickness: 2),
                                    ),
                                  ],
                                );
                              }),
                            );

                          })),

                  /// Multi Select Checkbox
                  Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(children: [
                        Checkbox(
                            value: isCheckedAll,
                            activeColor: Colors.blue,
                            onChanged: (bool? value) {
                              if (mounted) {
                                setState(() {
                                  isCheckedAll = value ?? false;

                                  // ✅ sab check / uncheck
                                  for (int i = 0; i < isChecked.length; i++) {
                                    isChecked[i] = isCheckedAll;
                                  }
                                });
                              }
                            }),
                        const Text("All select"),

                      ])
                  ),
                 ]
                )
            )
        ),

        VerticalDivider(width: 35,color: Colors.white,),



        /// RIGHT PANEL - CHAT AREA
        // Expanded(
        //   flex: 3,
        //     child: Container(
        //       color: Colors.blueGrey,
        //       child: Center(child: Text("Chats")),)
        // )


        Expanded(
            flex: 3, // Adjusted width
            child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(children: [
                  /// Search Message Bar
                  Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                          //color: Color(0xFFBDBDBD),
                        color: Colors.lightBlueAccent,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20))),
                      child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Align(
                                alignment: Alignment.centerLeft,
                                child: Row(children: [
                                  Icon(Icons.search,
                                      color: Colors.black54),
                                  SizedBox(width: 10),
                                  SizedBox(
                                      width: 200,
                                      child: TextField(
                                          style: TextStyle(
                                              color: Colors.black),
                                          cursorColor: Colors.black,
                                          decoration: InputDecoration(
                                              hintText:
                                              "Search message",
                                              hintStyle: TextStyle(
                                                  color:
                                                  Colors.black54),
                                              border:
                                              InputBorder.none),
                                          onChanged: (val) {
                                            if (mounted) {
                                              setState(() {
                                                messageSearchQuery =
                                                    val;
                                              });
                                            }
                                          })),
                                ])),
                            Align(
                                alignment: Alignment.center,
                                child: Text("Message body",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                        color:Colors.white))),
                            Align(
                                alignment: Alignment.centerRight,
                                child: IconButton(
                                    style: IconButton.styleFrom(
                                        backgroundColor:
                                        Colors.black),
                                    icon: Icon(Icons.refresh,
                                        color:
                                        Colors.white),
                                    onPressed: () {

                                    })),
                          ])),

                  /// Chat Messages
                  Expanded(
                    child: Container(
                      color: const Color(0xFFD9D9D9),
                      child: ListView.builder(
                        reverse: true, // Latest messages on top
                        controller: _scrollController,
                        itemCount: chatMessages
                            .where((msg) {
                          if (messageSearchQuery.isEmpty) return true;
                          String content = (msg["message"] ?? "").toString().toLowerCase();
                          return content.contains(messageSearchQuery.toLowerCase());
                        })
                            .length,
                        itemBuilder: (context, index) {

                          // Filter & reverse messages
                          var filteredMessages = chatMessages
                              .where((msg) {
                            if (messageSearchQuery.isEmpty) return true;
                            String content = (msg["message"] ?? "").toString().toLowerCase();
                            return content.contains(messageSearchQuery.toLowerCase());
                          })
                              .toList()
                              .reversed
                              .toList();

                          var msg = filteredMessages[index];
                          bool isAdmin = msg["from"].toString().toLowerCase() == role.toLowerCase();
                          bool isDriver = msg["from"] == selectedUser;

                          // Wrap bubble with GestureDetector for long press
                          return GestureDetector(
                            onLongPress: () {
                              // ✅ Show confirmation dialog
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: const Text("Delete Message?"),
                                  content: const Text("Are you sure you want to delete this message?"),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context), // Cancel
                                      child: const Text("Cancel"),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        setState(() {
                                          // Remove the message from main list
                                          chatMessages.remove(msg);
                                        });
                                        Navigator.pop(context); // Close dialog
                                      },
                                      child: const Text("Delete"),
                                    ),
                                  ],
                                ),
                              );
                            },
                            child: isAdmin
                                ? adminBubble(
                                msg["message"],
                                msg["timestamp"])

                                : isDriver
                                ? userBubble(
                              msg["message"],
                              msg["timestamp"],
                            )
                                : const SizedBox.shrink(),
                          );
                        },
                      )

                    ),
                  ),


                  /// Template Buttons
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const SizedBox(width: 45),
                            templateButton("Hello! How are you?"),
                            const SizedBox(width: 25),
                            templateButton("Please check this."),
                            const SizedBox(width: 25),
                            templateButton("Thank you!"),
                          ],
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Divider(color: Colors.white, thickness: 2),
                      ),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFD9D9D9),
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(20),
                            bottomRight: Radius.circular(20),
                          ),
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextField(
                                controller: messageController,
                                maxLength: 50,
                                maxLines: null,
                                keyboardType: TextInputType.multiline,
                                decoration: const InputDecoration(
                                  hintText: "Type your message",
                                  hintStyle: TextStyle(color: Colors.black54),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                if (messageController.text.trim().isEmpty) return;

                                setState(() {
                                  chatMessages.add({
                                    "message": messageController.text.trim(),
                                    "from": role,
                                    "timestamp": DateTime.now().toIso8601String(),
                                  });
                                  messageController.clear();
                                });

                                _scrollController.animateTo(
                                  0,
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeOut,
                                );
                              },
                              child: sendingMessage
                                  ? const CircularProgressIndicator(color: Colors.white)
                                  : const Icon(Icons.send, color: Colors.blue),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )

                ]
                )
            )
        ),
      ]
      ),

    );
  }

  String formatDateTime(String isoString) {
    DateTime dateTime = DateTime.parse(isoString);
    return DateFormat('hh:mm a').format(dateTime);
  }


  /// Admin Chat Bubble


  Widget adminBubble(String text, String isoTime) {
    String formattedTime = formatDateTime(isoTime);

    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          BubbleSpecialOne(
            text: text,
            color: Colors.lightBlue, // deep purple
            textStyle: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w200, fontSize: 14),
            isSender: true, // true → right side (admin)
            seen: false,
          ),
          const SizedBox(height: 2),
          Text(formattedTime, style: const TextStyle(fontSize: 10)),
        ],
      ),
    );
  }






  /// Chat Bubble for User
  Widget userBubble(String text, String isoTime) {
    String formattedTime = formatDateTime(isoTime);

    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BubbleSpecialOne(
            text: text,
            color: Colors.deepPurpleAccent, // ✅ change background here
            textStyle: const TextStyle(
                color: Colors.black, // text color bhi change karna mat bhoolna
                fontWeight: FontWeight.bold,
                fontSize: 16),
            isSender: false, // left side
            seen: true,
          ),
          const SizedBox(height: 2),
          Text(formattedTime, style: const TextStyle(fontSize: 10)),
        ],
      ),
    );
  }




  /// Template Button
  Widget templateButton(String text) {
    return ElevatedButton(
      onPressed: () {
        // ✅ Set template text in messageController
        messageController.text = text;

        // Optionally cursor ko end me le jao
        messageController.selection = TextSelection.fromPosition(
          TextPosition(offset: messageController.text.length),
        );
      },
      child: Text(text),
    );
  }

}

/// PassengerChat
class PassengerChat extends StatefulWidget {
  const PassengerChat({super.key});

  @override
  State<PassengerChat> createState() => _PassengerChatState();
}

class _PassengerChatState extends State<PassengerChat> {
  List<bool> isChecked = [];
  bool isCheckedAll  = false;
  String selectedUser = "";
  int selectedIndex = -1; // -1 matlab koi select nahi

  String searchQuery = "";
  String drivernumber = "";
  List<Map<String, dynamic>> chatMessages = [];
  TextEditingController messageController = TextEditingController();
  String messageSearchQuery = "";
  Map<String, int> driverMessageCounts =
  {}; // NEW: To track count of messages from drivers
  bool sendingMessage = false;
  String role = "";
  final ScrollController _scrollController = ScrollController();
  List<String> users = [
    "Ali",
    "Ahmed",
    "Sara",
    "Ahmed",
    "Sara",
    "Ayesha",
    "Ayesha",
    "Usman",
    "Ahmed",
    "Sara",
    "Ayesha",
    "Usman",
  ];
  // chatMessages = List<Map<String, dynamic>>

  void deleteMessage(int index) {
    setState(() {
      chatMessages.removeAt(index); // index ke message ko remove karo
    });
  }



  @override
  void initState() {
    super.initState();
    isChecked = List.generate(users.length, (_) => false);
  }


  @override
  Widget build(BuildContext context) {
    // final screenWidth = MediaQuery.of(context).size.width;
    // final screenHeight = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;
    // double h = MediaQuery.of(context).size.height;

    return Container(
        width: w,
        color: Colors.white,
        child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(children: [
              /// LEFT PANEL - USER LIST
              Expanded(
                  flex: 1,
                  child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(children: [
                        /// Top Driver Section
                        Container(
                            margin: const EdgeInsets.all(
                                10), // Space from edges
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 20),
                            decoration: BoxDecoration(
                              // color: const Color(0xFFBDBDBD),
                                color: Colors.lightBlueAccent,
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: const [
                                  BoxShadow(
                                      color: Colors.black26,
                                      blurRadius: 5,
                                      offset: Offset(0, 3)),
                                ]),
                            alignment: Alignment.center,
                            child: const Text("PASSENGERS",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Colors.white))),

                        /// Search Bar
                        Container(
                            color: const Color(0xFFD9D9D9),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            child: Column(children: [
                              TextField(
                                  style:
                                  const TextStyle(color: Colors.black),
                                  cursorColor: Colors.white,
                                  decoration: const InputDecoration(
                                      prefixIcon: Icon(Icons.search,
                                          color: Colors.black54),
                                      filled: true,
                                      fillColor: Color(0xFFD9D9D9),
                                      border: InputBorder.none),
                                  onChanged: (text) {
                                    if (mounted) {
                                      setState(() {
                                        searchQuery = text.toLowerCase();
                                      });
                                    }
                                  }),

                              // divider
                              const Padding(
                                  padding: EdgeInsets.only(
                                      left: 40,
                                      right: 10,
                                      top: 3,
                                      bottom: 5),
                                  child: Divider(
                                    color:
                                    Colors.white, // **White Divider**
                                    thickness: 2, // **Thin Line**
                                  )),
                            ])),

                        /// User List
                        Expanded(
                            child: ListView.builder(
                              // itemCount: drivers.length,
                                itemCount: users.length,
                                itemBuilder: (context, index) {


                                  return Column(
                                    children: List.generate(users.length, (index) {
                                      return Column(
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                selectedIndex = index; // ✅ clicked row index save
                                              });
                                            },
                                            child: Container(
                                              color: selectedIndex == index
                                                  ? Colors.lightBlueAccent.withOpacity(0.3) // ✅ highlighted
                                                  : Colors.transparent, // normal
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Checkbox(
                                                    value: isChecked[index],
                                                    onChanged: (val) {
                                                      setState(() {
                                                        isChecked[index] = val ?? false;
                                                      });
                                                    },
                                                  ),
                                                  Expanded(
                                                    child: Text(
                                                      users[index],
                                                      style: const TextStyle(
                                                          fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black),
                                                    ),
                                                  ),
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                    decoration: BoxDecoration(
                                                      color: Colors.red,
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    child: const Text(
                                                      "Unread",
                                                      style: TextStyle(color: Colors.white, fontSize: 12),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          const Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 10),
                                            child: Divider(color: Colors.white, thickness: 2),
                                          ),
                                        ],
                                      );
                                    }),
                                  );

                                })),

                        /// Multi Select Checkbox
                        Padding(
                            padding: const EdgeInsets.all(10),
                            child: Row(children: [
                              Checkbox(
                                  value: isCheckedAll,
                                  activeColor: Colors.blue,
                                  onChanged: (bool? value) {
                                    if (mounted) {
                                      setState(() {
                                        isCheckedAll = value ?? false;

                                        // ✅ sab check / uncheck
                                        for (int i = 0; i < isChecked.length; i++) {
                                          isChecked[i] = isCheckedAll;
                                        }
                                      });
                                    }
                                  }),
                              const Text("All select"),

                            ])
                        ),
                      ]
                      )
                  )
              ),


              // Container(width: 20, color: const Color(0xFFFAF3EC)),

              VerticalDivider(width: 20,color: Colors.white,),

            /// Right panel
              Expanded(
                  flex: 3, // Adjusted width
                  child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9D9D9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(children: [
                        /// Search Message Bar
                        Container(
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              //color: Color(0xFFBDBDBD),
                                color: Colors.lightBlueAccent,
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(20),
                                    topRight: Radius.circular(20))),
                            child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Align(
                                      alignment: Alignment.centerLeft,
                                      child: Row(children: [
                                        Icon(Icons.search,
                                            color: Colors.black54),
                                        SizedBox(width: 10),
                                        SizedBox(
                                            width: 200,
                                            child: TextField(
                                                style: TextStyle(
                                                    color: Colors.black),
                                                cursorColor: Colors.black,
                                                decoration: InputDecoration(
                                                    hintText:
                                                    "Search message",
                                                    hintStyle: TextStyle(
                                                        color:
                                                        Colors.black54),
                                                    border:
                                                    InputBorder.none),
                                                onChanged: (val) {
                                                  if (mounted) {
                                                    setState(() {
                                                      messageSearchQuery =
                                                          val;
                                                    });
                                                  }
                                                })),
                                      ])),
                                  Align(
                                      alignment: Alignment.center,
                                      child: Text("Message body",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18,
                                              color:Colors.white))),
                                  Align(
                                      alignment: Alignment.centerRight,
                                      child: IconButton(
                                          style: IconButton.styleFrom(
                                              backgroundColor:
                                              Colors.black),
                                          icon: Icon(Icons.refresh,
                                              color:
                                              Colors.white),
                                          onPressed: () {

                                          })),
                                ])),

                        /// Chat Messages
                        Expanded(
                          child: Container(
                              color: const Color(0xFFD9D9D9),
                              child: ListView.builder(
                                reverse: true, // Latest messages on top
                                controller: _scrollController,
                                itemCount: chatMessages
                                    .where((msg) {
                                  if (messageSearchQuery.isEmpty) return true;
                                  String content = (msg["message"] ?? "").toString().toLowerCase();
                                  return content.contains(messageSearchQuery.toLowerCase());
                                })
                                    .length,
                                itemBuilder: (context, index) {

                                  // Filter & reverse messages
                                  var filteredMessages = chatMessages
                                      .where((msg) {
                                    if (messageSearchQuery.isEmpty) return true;
                                    String content = (msg["message"] ?? "").toString().toLowerCase();
                                    return content.contains(messageSearchQuery.toLowerCase());
                                  })
                                      .toList()
                                      .reversed
                                      .toList();

                                  var msg = filteredMessages[index];
                                  bool isAdmin = msg["from"].toString().toLowerCase() == role.toLowerCase();
                                  bool isDriver = msg["from"] == selectedUser;

                                  // Wrap bubble with GestureDetector for long press
                                  return GestureDetector(
                                    onLongPress: () {
                                      // ✅ Show confirmation dialog
                                      showDialog(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          title: const Text("Delete Message?"),
                                          content: const Text("Are you sure you want to delete this message?"),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(context), // Cancel
                                              child: const Text("Cancel"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                setState(() {
                                                  // Remove the message from main list
                                                  chatMessages.remove(msg);
                                                });
                                                Navigator.pop(context); // Close dialog
                                              },
                                              child: const Text("Delete"),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                    child: isAdmin
                                        ? adminBubble(msg["message"], msg["timestamp"])
                                        : isDriver
                                        ? chatBubble(
                                      msg["message"],
                                      msg["timestamp"],
                                      Colors.blueAccent,
                                      Colors.lightBlueAccent,
                                    )
                                        : const SizedBox.shrink(),
                                  );
                                },
                              )

                          ),
                        ),


                        /// Template Buttons
                        Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  const SizedBox(width: 45),
                                  templateButton("Congratulations.... "
                                      "promo code "),
                                  // const SizedBox(width: 25),
                                  // templateButton("Please check this."),
                                  // const SizedBox(width: 25),
                                  // templateButton("Thank you!"),
                                ],
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Divider(color: Colors.white, thickness: 2),
                            ),
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFD9D9D9),
                                borderRadius: const BorderRadius.only(
                                  bottomLeft: Radius.circular(20),
                                  bottomRight: Radius.circular(20),
                                ),
                              ),
                              child: Row(
                                children: [
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: TextField(
                                      controller: messageController,
                                      maxLength: 50,
                                      maxLines: null,
                                      keyboardType: TextInputType.multiline,
                                      decoration: const InputDecoration(
                                        hintText: "Type your message",
                                        hintStyle: TextStyle(color: Colors.black54),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      if (messageController.text.trim().isEmpty) return;

                                      setState(() {
                                        chatMessages.add({
                                          "message": messageController.text.trim(),
                                          "from": role,
                                          "timestamp": DateTime.now().toIso8601String(),
                                        });
                                        messageController.clear();
                                      });

                                      _scrollController.animateTo(
                                        0,
                                        duration: const Duration(milliseconds: 300),
                                        curve: Curves.easeOut,
                                      );
                                    },
                                    child: sendingMessage
                                        ? const CircularProgressIndicator(color: Colors.white)
                                        : const Icon(Icons.send, color: Colors.blue),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )

                      ]
                      )
                  )
              ),
            ]
            ),

        ));
    }

  String formatDateTime(String isoString) {
    DateTime dateTime = DateTime.parse(isoString);
    return DateFormat('hh:mm a').format(dateTime);
  }


  /// Admin Chat Bubble
  Widget adminBubble(String text, String isoTime) {
    String formattedTime = formatDateTime(isoTime);
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SizedBox(
                width: 300,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Colors.deepPurple, Colors.blueAccent]),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    Text(formattedTime, style: const TextStyle(fontSize: 10)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.person, color: Colors.red),
            ],
          ),
        ],
      ),
    );
  }




  /// Chat Bubble for User
  Widget chatBubble(String text, String time, Color startColor, Color endColor) {
    String formattedTime = formatDateTime(time);
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          const Icon(Icons.person, color: Colors.blue),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 300,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [startColor, endColor]),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  text,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
              Text(formattedTime, style: const TextStyle(fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }



  /// Template Button
  Widget templateButton(String text) {
    return ElevatedButton(
      onPressed: () {
        // ✅ Set template text in messageController
        messageController.text = text;

        // Optionally cursor ko end me le jao
        messageController.selection = TextSelection.fromPosition(
          TextPosition(offset: messageController.text.length),
        );
      },
      child: Text(text),
    );
  }

}


