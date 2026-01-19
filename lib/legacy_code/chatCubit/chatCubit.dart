// import 'dart:async';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:scholar_chat/chatCubit/chatStates.dart';
// import 'package:scholar_chat/constants.dart';
// import 'package:scholar_chat/models/message.dart';

// class Chatcubit extends Cubit<ChatStates> {
//   Chatcubit() : super(ChatIntialStates());
//   static Chatcubit get(context) => BlocProvider.of(context);
//   List<Message> messagesList = [];
//   CollectionReference messages =
//       FirebaseFirestore.instance.collection(kMessagesCollections);

//   StreamSubscription<QuerySnapshot>? _messagesSubscription;

//   void SendMessage({required String data, required String email}) {
//     messages.add(
//       {kMessage: data, kCreatedAt: DateTime.now(), 'id': email},
//     );
//      emit(ChatSuccessStates());
//   }

//   void getMessage() {
//     _messagesSubscription = messages
//         .orderBy(kCreatedAt, descending: true)
//         .snapshots()
//         .listen((event) {
//       messagesList.clear(); // Clear the list to avoid duplicates
//       for (var doc in event.docs) {
//         messagesList.add(Message.fromJson(doc));
//       }
//       emit(ChatSuccessStates()); // Emit state after receiving messages
//     });
//   }

//   @override
//   Future<void> close() {
//     _messagesSubscription?.cancel(); // Cancel subscription when cubit is closed
//     return super.close();
//   }
// }
