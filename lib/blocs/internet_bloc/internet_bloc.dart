import 'dart:async';

import 'package:connectivity/connectivity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'internet_event.dart';  
import 'internet_state.dart';

class InternetBloc extends Bloc<InternetEvent, InternetState>    //bloc<event, state>
{

    Connectivity connectivity = Connectivity();   //connectivity is a package which is used to check the internet connection automatically 
     StreamSubscription ? connectivitySubscription;   //streamsubscription is used to listen the internet connection automatically
   InternetBloc() : super(InternetInitialState())     //initialization of block
   {
    on<InternetlostEvent>((event, emit)     //"on " can checking the event and emit the state
    {
      emit(InternetLostState());    //"emit "is use to change the state ..referesd function of state
    });
    on<InternetGainedEvent>((event, emit) {
      emit(InternetGainedState());
    });

    connectivitySubscription = connectivity.onConnectivityChanged.listen((result) {   //this function is used to check the internet connection automatically
      if (result == ConnectivityResult.mobile || result == ConnectivityResult.wifi) {
        add(InternetGainedEvent());
      } else {
        add(InternetlostEvent());
      }
    });
  }
  @override  //THIS is used when bloc close the subsription close
  Future<void> close() {
    connectivitySubscription?.cancel();
    return super.close();
  }
}