import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tasa_cafe/presentation/provider/tasa_provider.dart';
import 'package:tasa_cafe/presentation/screens/cafe/widgets/card_money_info.dart';
import 'package:tasa_cafe/presentation/screens/cafe/widgets/dolar_info.dart';
import 'package:tasa_cafe/presentation/screens/cafe/widgets/service_not_available.dart';

class CafeScreen extends StatelessWidget {
  const CafeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final tasaProvider = context.watch<TasaProvider>();

    final bool errorProbably = tasaProvider.tasa == null;
    final double maxPrecio = tasaProvider.tasa?.stats.max ?? 0.0;
    final allPrices = tasaProvider.tasa?.ads
        .map((elemtn) => elemtn.adv.price)
        .toList();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1e3a8a),
        elevation: 5,
        shadowColor: Colors.black45,
        centerTitle: true,
        leading: Center(
          child: Icon(Icons.coffee_rounded, color: Colors.white, size: 26),
        ),
        title: const Text(
          "TA\$A CAFE",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w900,
            letterSpacing: 2.0,
            fontFamily: 'Inter',
          ),
        ),
        actions: [
          IconButton(
            onPressed: () async {
              await tasaProvider.loadTasas();
            },
            autofocus: true,
            iconSize: 30,
            icon: Icon(Icons.restart_alt, color: Colors.white),
          ),
        ],
      ),
      body: !tasaProvider.isLoading
          ? !errorProbably
                ? Padding(
                    padding: EdgeInsetsGeometry.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                    child: Column(
                      spacing: 30,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CardMoneyInfo(bolivar: maxPrecio),
                        Expanded(
                          child: ListView.builder(
                            itemCount: allPrices?.length ?? 0,
                            padding: EdgeInsets.zero,
                            itemBuilder: (context, index) {
                              final v = allPrices?[index] ?? "0";
                              return DolarInfo(valor: v);
                            },
                          ),
                        ),
                      ],
                    ),
                  )
                : ServiceNotAvailable(
                    onRetry: () async {
                      await tasaProvider.loadTasas();
                    },
                  )
          : const Center(
              child: CircularProgressIndicator(color: Color(0xFF1e3a8a)),
            ),
    );
  }
}
