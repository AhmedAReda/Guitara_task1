import 'package:flutter/material.dart';
import 'package:guitara_task/Core/Constant/AppBar/Main_AppBar.dart';
import 'package:stream_video_flutter/stream_video_flutter.dart';

class StartStreamView extends StatefulWidget {
  const StartStreamView({super.key});

  @override
  State<StartStreamView> createState() => _StartStreamViewState();
}

class _StartStreamViewState extends State<StartStreamView> {
  late StreamVideo client;
  late Call call;

  @override
  void initState() {
    super.initState();

    const apiKey = 'e7k84qthwurc';
    const callId = 'default_11b53726-464c-4ec7-b5e0-fefc58405f25';
    const userId = 'Ahmed';
    const userName = 'Ahmed';
    const userToken =
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiQWhtZWQifQ.t9_eXi2aU4d0xsu5niFjcbA0nsRFnpAZYXcvfrqyCdU';

    client = StreamVideo(
      apiKey,
      user: User.regular(userId: userId, name: userName),
      userToken: userToken,
    );

    call = client.makeCall(
      callType: StreamCallType.defaultType(),
      id: callId,
    );

    call.join();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(
        title: "Live Room",
        showBackButton: false,
      ),
      body: StreamCallContainer(call: call),
      floatingActionButton: FloatingActionButton(
        heroTag: 'endCallBtn',
        backgroundColor: Colors.red,
        onPressed: () => call.leave(),
        child: const Icon(Icons.call_end),
      ),
    );
  }

  @override
  void dispose() {
    client.dispose();
    super.dispose();
  }
}
