import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart';

import '../stores/counter_store.dart';

class HomePageCounter extends StatefulWidget {
  final CounterStore counterStore = CounterStore();

  HomePageCounter({super.key});

  @override
  State<HomePageCounter> createState() => _HomePageCounterState();
}

class _HomePageCounterState extends State<HomePageCounter> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Contador com MobX", style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.indigo,
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Observer(
          builder: (_)=>
           Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 350.0),
                child: Text('O botão foi pressionado ${widget.counterStore.count} vezes', style: TextStyle(fontSize: 24),),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 200.0),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 30.0),
                      child: FloatingActionButton(child: Icon(Icons.exposure_plus_1_outlined),onPressed: (){
                        widget.counterStore.increment();
                      }),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 30.0),
                      child: FloatingActionButton(child: Icon(Icons.exposure_minus_1),onPressed: (){
                        widget.counterStore.decrement();
                      }),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 30.0),
                      child: FloatingActionButton(child: Icon(Icons.refresh_outlined),onPressed: (){
                        widget.counterStore.reset();
                      }),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// width: double.infinity,
// height: double.infinity,