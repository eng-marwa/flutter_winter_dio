import 'package:flutter/material.dart';
import 'package:flutter_winter_dio/model/quotes.dart';
import 'package:flutter_winter_dio/network/api_exception.dart';
import 'package:flutter_winter_dio/network/api_result.dart';
import 'package:flutter_winter_dio/network/api_services.dart';

import 'widgets/quote_view.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder(
          future: ApiServices.instance.fetchQuotes(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              ApiResult<Quotes> result = snapshot.data!;
              if (result is Success) {
                return QuoteView(
                  quotes: (result as Success<Quotes>).data!.quotes,
                );
              } else {
                ApiException exception = (result as Failure).error!;
                return Center(
                  child: Text(exception.message ?? 'Something went wrong'),
                );
              }
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }
}
