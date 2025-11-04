import 'package:chatview/chatview.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:leda_app/commons/gradient.dart';
import 'package:leda_app/commons/widgets/app_circle_icon_button.dart';
import 'package:leda_app/commons/widgets/app_image.dart';
import 'package:leda_app/features/profile/presentation/pages/profile_page.dart';
import 'package:leda_app/gen/assets.gen.dart';
import 'package:leda_app/gen/colors.gen.dart';
import 'package:leda_app/gen/fonts.gen.dart';
import 'package:leda_app/gen/locale_keys.g.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  late ChatController chatController;
  List<Message> messageList = <Message>[
    Message(
      id: '1',
      message: 'Hello, how are you?',
      createdAt: DateTime.now().add(const Duration(days: -1)),
      sentBy: '1',
    ),
    Message(
      id: '2',
      message: 'What are you doing?',
      createdAt: DateTime.now().add(const Duration(days: -1)),
      sentBy: '1',
    ),
    Message(
      id: '3',
      message: 'I am fine, thank you!',
      createdAt: DateTime.now(),
      sentBy: '2',
      replyMessage: ReplyMessage(
        messageId: '1',
        message: 'Hello, how are you?',
        replyBy: '2',
        replyTo: '1',
      ),
    ),
    Message(
      id: '4',
      message: 'https://picsum.photos/200/300?random=3',
      messageType: MessageType.image,
      createdAt: DateTime.now(),
      sentBy: '2',
      replyMessage: ReplyMessage(
        messageId: '2',
        message: 'What are you doing?',
        replyBy: '2',
        replyTo: '1',
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();
    chatController = ChatController(
      initialMessageList: messageList,
      scrollController: ScrollController(),
      otherUsers: [
        ChatUser(
          id: '2',
          name: 'Jane Doe',
          profilePhoto: 'https://picsum.photos/200/300?random=1',
        ),
      ],
      currentUser: ChatUser(
        id: '1',
        name: 'John Doe',
        profilePhoto: 'https://picsum.photos/200/300?random=2',
      ),
    );
  }

  @override
  void dispose() {
    chatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: _appBar(context),
      body: Container(
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.only(topRight: Radius.circular(60)),
        ),
        child: ChatView(
          onSendTap:
              (
                String message,
                ReplyMessage? replyMessage,
                MessageType messageType,
              ) {
                _sendMessage(message, messageType, replyMessage);
              },
          chatBubbleConfig: _chatBubbleConfiguration(),
          chatBackgroundConfig: _chatBackgroundConfiguration(context),
          sendMessageConfig: _sendMessageConfiguration(),
          repliedMessageConfig: _repliedMessageConfiguration(),
          messageConfig: _messageConfiguration(),
          swipeToReplyConfig: SwipeToReplyConfiguration(
            replyIconColor: AppColors.pink,
          ),
          chatController: chatController,
          chatViewState: ChatViewState.hasMessages,
        ),
      ),
    );
  }

  AppBar _appBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false,
      centerTitle: false,
      title: PreferredSize(
        preferredSize: Size.fromHeight(40),
        child: Row(
          children: <Widget>[
            AppCircleIconButton(
              icon: AppAssets.images.icArrowLeft.image(
                height: 12,
                width: 12,
                color: AppColors.pink,
              ),
              backgroundColor: AppColors.white.withValues(alpha: 0.1),
              iconSize: 35,
              title: '',
              onTap: () {
                Navigator.of(context).pop();
              },
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => ProfilePage(userId: '1'),
                  ),
                );
              },
              child: SizedBox(
                width: 35,
                height: 35,
                child: AppImage(
                  imgUrl: 'https://picsum.photos/200?random=1',
                  fit: BoxFit.cover,
                  height: 35,
                  width: 35,
                  boxShape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text(
                    'John Doe',
                    style: TextStyle(
                      color: AppColors.white,
                      fontFamily: AppFonts.raleway,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            '●',
                            style: TextStyle(
                              color: AppColors.pink,
                              fontFamily: AppFonts.raleway,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 2),
                          Text(
                            'Online',
                            style: TextStyle(
                              color: AppColors.pink,
                              fontFamily: AppFonts.raleway,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            AppCircleIconButton(
              onTap: () {},
              icon: AppAssets.images.icVideo.image(
                height: 12,
                width: 12,
                color: AppColors.lightGray,
              ),
              iconSize: 35,
              title: '',
            ),
          ],
        ),
      ),
    );
  }

  void _sendMessage(
    String message,
    MessageType messageType,
    ReplyMessage? replyMessage,
  ) {
    chatController.addMessage(
      Message(
        message: message,
        createdAt: DateTime.now(),
        sentBy: chatController.currentUser.id,
        messageType: messageType,
        replyMessage: replyMessage ?? ReplyMessage(),
        id: DateTime.now().millisecondsSinceEpoch.toString(),
      ),
    );
    setState(() {});
  }

  ChatBubbleConfiguration _chatBubbleConfiguration() {
    return ChatBubbleConfiguration(
      padding: EdgeInsets.symmetric(horizontal: 10),
      inComingChatBubbleConfig: ChatBubble(
        color: AppColors.darkGray.withValues(alpha: 0.25),
        margin: EdgeInsets.only(left: 10),
        textStyle: TextStyle(
          color: AppColors.white,
          fontFamily: AppFonts.raleway,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
        senderNameTextStyle: TextStyle(
          color: Colors.transparent,
          fontFamily: AppFonts.raleway,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
      outgoingChatBubbleConfig: ChatBubble(
        color: AppColors.white,
        textStyle: TextStyle(
          color: AppColors.black,
          fontFamily: AppFonts.raleway,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
        margin: EdgeInsets.only(right: 10),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      ),
    );
  }

  ChatBackgroundConfiguration _chatBackgroundConfiguration(
    BuildContext context,
  ) {
    return ChatBackgroundConfiguration(
      backgroundColor: Colors.transparent,
      height: MediaQuery.of(context).size.height - kToolbarHeight,
      defaultGroupSeparatorConfig: DefaultGroupSeparatorConfiguration(
        textStyle: TextStyle(
          color: AppColors.white.withValues(alpha: 0.5),
          fontFamily: AppFonts.raleway,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
      messageTimeTextStyle: TextStyle(
        color: AppColors.white.withValues(alpha: 0.5),
        fontFamily: AppFonts.raleway,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  SendMessageConfiguration _sendMessageConfiguration() {
    return SendMessageConfiguration(
      textFieldBackgroundColor: AppColors.black,
      sendButtonIcon: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(child: AppAssets.images.icSend.image(height: 15)),
      ),
      textFieldConfig: TextFieldConfiguration(
        hintText: LocaleKeys.type_a_message.tr(),
        borderRadius: BorderRadius.only(topRight: Radius.circular(60)),
        padding: EdgeInsets.symmetric(horizontal: 20),
        hintStyle: TextStyle(
          color: AppColors.white.withValues(alpha: 0.5),
          fontFamily: AppFonts.raleway,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
      replyDialogColor: AppColors.darkGray,
      replyTitleColor: AppColors.pink,
      replyMessageColor: AppColors.white,
      voiceRecordingConfiguration: VoiceRecordingConfiguration(
        waveStyle: WaveStyle(
          waveColor: AppColors.pink,
          showMiddleLine: false,
          extendWaveform: true,
        ),
      ),
    );
  }

  RepliedMessageConfiguration _repliedMessageConfiguration() {
    return RepliedMessageConfiguration(
      backgroundColor: AppColors.darkGray.withValues(alpha: 0.25),
      textStyle: TextStyle(
        color: AppColors.white,
        fontFamily: AppFonts.raleway,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
      replyTitleTextStyle: TextStyle(
        color: AppColors.white.withValues(alpha: 0.5),
        fontFamily: AppFonts.raleway,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  MessageConfiguration _messageConfiguration() {
    return MessageConfiguration(
      voiceMessageConfig: VoiceMessageConfiguration(
        playerWaveStyle: PlayerWaveStyle(
          fixedWaveColor: AppColors.lightGray.withValues(alpha: 0.25),
          liveWaveColor: AppColors.pink.withValues(alpha: 0.9),
          liveWaveGradient: LinearGradient(
            colors: gradient.colors,
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ).createShader(Rect.fromLTWH(0, 0, 100, 100)),
        ),
        playIcon: Icon(Icons.play_circle_fill_outlined, color: AppColors.pink),
        pauseIcon: Icon(
          Icons.pause_circle_filled_outlined,
          color: AppColors.pink,
        ),
      ),
    );
  }
}
