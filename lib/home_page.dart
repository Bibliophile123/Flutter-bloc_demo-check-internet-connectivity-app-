import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/internet_bloc/internet_bloc.dart';
import 'blocs/internet_bloc/internet_state.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Homepage')),
      body: SafeArea(
        child: Center(
          // blocbuilder used when ui build only
          // blocconsumer used when ui build and background process
          child: BlocConsumer<InternetBloc, InternetState>(
            listener: (context, state)   //listener check state in backgrung
             {
              if (state is InternetGainedState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Internet Connected'),
                    backgroundColor: Colors.green,
                  ),
                );
              } else if (state is InternetLostState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Internet Disconnected'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            builder: (context, state) //builder check state in ui
              {
              if (state is InternetGainedState) {
                return const Text(
                  'Internet Connected',
                  style: TextStyle(color: Colors.green, fontSize: 30),
                );
              } else if (state is InternetLostState) {
                return const Text(
                  'Internet Disconnected',
                  style: TextStyle(color: Colors.red, fontSize: 30),
                );
              } else {
                return const Text(
                  'Loading...',
                  style: TextStyle(color: Colors.blue, fontSize: 30),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}