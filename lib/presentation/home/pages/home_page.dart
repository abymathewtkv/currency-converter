import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:country_flags/country_flags.dart';
import 'package:intl/intl.dart';
import '../../../config/routes.dart';
import '../../../core/utils/currency_list.dart';
import '../bloc/currency_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _showCurrencyPicker(
    BuildContext context,
    bool isFrom,
    String selected,
  ) async {
    final choice = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.6,
      ),
      builder: (_) => CurrencyPickerBottomSheet(
        selected: selected,
        heroTag: isFrom ? "fromCurrency" : "toCurrency",
      ),
    );

    if (choice != null) {
      if (isFrom) {
        context.read<CurrencyBloc>().add(ChangeFromCurrency(choice));
      } else {
        context.read<CurrencyBloc>().add(ChangeToCurrency(choice));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final amountController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Currency Converter",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF89CFF0), Color(0xFF6A5ACD)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: BlocConsumer<CurrencyBloc, CurrencyState>(
              listener: (context, state) {
                if (state is CurrencyError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              builder: (context, state) {
                String from = "USD";
                String to = "INR";

                if (state is CurrencyInitial) {
                  from = state.from;
                  to = state.to;
                } else if (state is CurrencyLoading) {
                  from = state.from;
                  to = state.to;
                } else if (state is CurrencyLoaded) {
                  from = state.from;
                  to = state.to;
                }

                return ListView(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () =>
                                _showCurrencyPicker(context, true, from),
                            child: Hero(
                              tag: "fromCurrency",
                              child: CurrencyChip(code: from),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            context.read<CurrencyBloc>().add(SwapCurrencies());
                          },
                          icon: const Icon(
                            Icons.swap_horiz,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () =>
                                _showCurrencyPicker(context, false, to),
                            child: Hero(
                              tag: "toCurrency",
                              child: CurrencyChip(code: to),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    TextField(
                      controller: amountController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      onChanged: (value) {
                        final clean = value.replaceAll(',', '');
                        final parsed = double.tryParse(clean);
                        if (parsed != null) {
                          final formatted = NumberFormat(
                            "#,##0.##",
                          ).format(parsed);
                          amountController.value = TextEditingValue(
                            text: formatted,
                            selection: TextSelection.collapsed(
                              offset: formatted.length,
                            ),
                          );
                        }
                      },
                      decoration: InputDecoration(
                        hintText: "Enter amount",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () {
                        final amount =
                            double.tryParse(
                              amountController.text.replaceAll(',', ''),
                            ) ??
                            0;
                        context.read<CurrencyBloc>().add(
                          ConvertCurrency(amount),
                        );
                      },
                      child: const Text(
                        "Convert",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 20),

                    if (state is CurrencyLoaded) ...[
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFE3F2FD), Color(0xFFD1C4E9)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 10,
                              offset: Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              "${state.from} → ${state.to}",
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TweenAnimationBuilder<double>(
                              tween: Tween<double>(begin: 0, end: state.result),
                              duration: const Duration(seconds: 1),
                              builder: (context, value, child) {
                                return Text(
                                  "₹ ${value.toStringAsFixed(2)}",
                                  style: const TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.deepPurple,
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Rate: ${state.rate.toStringAsFixed(4)}",
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black54,
                              ),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepPurple,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              onPressed: () {
                                Navigator.pushNamed(context, Routes.trend);
                              },
                              icon: const Icon(
                                Icons.show_chart,
                                color: Colors.white,
                              ),
                              label: const Text(
                                "View 5-Day Trend",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ] else ...[
                      const Padding(
                        padding: EdgeInsets.all(20),
                        child: Center(
                          child: Text(
                            "Enter amount and tap Convert",
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class CurrencyChip extends StatelessWidget {
  final String code;
  const CurrencyChip({super.key, required this.code});

  @override
  Widget build(BuildContext context) {
    final country =
        supportedCurrencies.firstWhere(
          (c) => c["code"] == code,
          orElse: () => {"country": "US"},
        )["country"] ??
        "US";

    return Material(
      color: Colors.transparent,
      child: Chip(
        backgroundColor: Colors.white,
        avatar: CountryFlag.fromCountryCode(country, width: 24, height: 24),
        label: Text(code, style: const TextStyle(fontWeight: FontWeight.bold)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),
    );
  }
}

class CurrencyPickerBottomSheet extends StatelessWidget {
  final String selected;
  final String heroTag;
  const CurrencyPickerBottomSheet({
    super.key,
    required this.selected,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    final searchController = TextEditingController();

    supportedCurrencies.where((c) {
      final query = searchController.text.toLowerCase();
      return c["code"]!.toLowerCase().contains(query) ||
          c["name"]!.toLowerCase().contains(query);
    }).toList();

    return StatefulBuilder(
      builder: (context, setState) {
        final filteredList = supportedCurrencies.where((c) {
          final query = searchController.text.toLowerCase();
          return c["code"]!.toLowerCase().contains(query) ||
              c["name"]!.toLowerCase().contains(query);
        }).toList();

        return SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                height: 4,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Hero(
                tag: heroTag,
                child: Material(
                  color: Colors.transparent,
                  child: const Text(
                    "Select Currency",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: TextField(
                  controller: searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: "Search currency",
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: filteredList.length,
                  itemBuilder: (_, i) {
                    final c = filteredList[i];
                    return ListTile(
                      leading: CountryFlag.fromCountryCode(
                        c["country"]!,
                        width: 32,
                        height: 32,
                      ),
                      title: Text("${c["code"]} — ${c["name"]}"),
                      trailing: selected == c["code"]
                          ? const Icon(Icons.check, color: Colors.green)
                          : null,
                      onTap: () => Navigator.pop(context, c["code"]),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
