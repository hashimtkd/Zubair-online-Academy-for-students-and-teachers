import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/live_class_bloc.dart';

class LiveClassroomScreen extends StatelessWidget {
  final String batchName;
  final bool isTeacher;

  const LiveClassroomScreen({
    super.key,
    required this.batchName,
    this.isTeacher = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LiveClassBloc()..add(StartLiveSessionEvent(batchName)),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Column(
            children: [
              _buildTopBar(context),
              Expanded(child: _buildVideoFeed(context)),
              _buildControls(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          BlocBuilder<LiveClassBloc, LiveClassState>(
            builder: (context, state) {
              return Column(
                children: [
                  Text(
                    state.batchName ?? '',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    state.formattedDuration,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              );
            },
          ),
          BlocBuilder<LiveClassBloc, LiveClassState>(
            builder: (context, state) {
              if (state.isRecording) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.circle, color: Colors.white, size: 8),
                      SizedBox(width: 4),
                      Text('REC', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                    ],
                  ),
                );
              }
              return const SizedBox(width: 40);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildVideoFeed(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(24),
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1516321318423-f06f85e504b3?q=80&w=2070&auto=format&fit=crop'),
          fit: BoxFit.cover,
          opacity: 0.6,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.videocam_off, color: Colors.white54, size: 64),
            const SizedBox(height: 16),
            Text(
              isTeacher ? 'You are Live' : 'Waiting for Teacher...',
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControls(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildControlButton(Icons.mic, "Mute", () {}),
          _buildControlButton(Icons.videocam, "Camera", () {}),
          if (isTeacher)
            BlocBuilder<LiveClassBloc, LiveClassState>(
              builder: (context, state) {
                return _buildControlButton(
                  state.isRecording ? Icons.stop_circle : Icons.fiber_manual_record,
                  state.isRecording ? "Stop Rec" : "Record",
                  () => context.read<LiveClassBloc>().add(ToggleRecordingEvent()),
                  color: state.isRecording ? Colors.red : Colors.white,
                );
              },
            ),
          _buildControlButton(Icons.chat_bubble_outline, "Chat", () {}),
          _buildControlButton(Icons.more_horiz, "More", () {}),
        ],
      ),
    );
  }

  Widget _buildControlButton(IconData icon, String label, VoidCallback onTap, {Color color = Colors.white}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          backgroundColor: Colors.white10,
          child: IconButton(
            icon: Icon(icon, color: color),
            onPressed: onTap,
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10)),
      ],
    );
  }
}
