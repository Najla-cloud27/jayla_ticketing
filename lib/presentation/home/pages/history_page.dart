import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:jayla_ticketing/core/core.dart';
import 'package:jayla_ticketing/presentation/home/model/history_model.dart';
import 'package:jayla_ticketing/presentation/home/widget/history_card.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Key dan ada value
    // Key => Mei 2026
    // Value => List<HistoryModel> yaitu kumpulan transaksi di bulan tersebut
    // Jadi groupedHistory dipakai buat mengelompokkan transaksi berdasarkan 
    //bulan dan tahun
    Map<String, List<HistoryModel>> groupedHistory = {};

// for itu looping. 
// Jadi kita mau buat perulangan terhadap semua data yang ada di histories
    for (var data in histories) {
      // Ini buat bikin bulan dan tahun dari tanggal transaksi
      final monthYear =
      // Di ubah fomrat nya jadi Mei 2026
          '${data.dateTime.toFormattedMonth()} ${data.dateTime.year}';

// Ini buat ngecek, apakah bulan dan tahun tersebut belum ada, maka akan dibuat daftar
// kosong untuk menyimpan transaksi di bulan tersebut
      if (!groupedHistory.containsKey(monthYear)) {
        // Mei 2026 = []
        // Juni 2026 = []
        // Juli 2026 = []
        groupedHistory[monthYear] = [];
      }

// Ini buat masukin data transaksi ke dalam kelompok bulan yang sesuai
      groupedHistory[monthYear]!.add(data);
      // Mei 2026 = [ data1, data 2, data3]
      // Juni 2026 = [ data2, data 3, data 4]
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Transaction History'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),

        // groupHistory.entries = Itu buat ambil semua data key dan value dari map
        //contoh isinya = 
        //[ Mei 2026 = [ data1, data 2, data3],
        // Juni 2026 = [ data2, data 3, data 4] ]
        children: groupedHistory.entries.map((entry) {
          // Untuk ambil key dari Map => Mei 2026
          final monthYear = entry.key;
          // Buat ambil data value dari map => [ data1, data 2, data3]
          // Isinya list transaksi di bulan tersebut
          final data = entry.value;

          // ini buat ngitung total harga transaksi yang ada di bulan tersebut
          // fold itu buat menghitung total harga transaksi dalam bulan tersebut
          final total = data.fold(
              0, (previousValue, element) => previousValue + element.price);
              // 0 itu nilai awal
              // previousValue itu nilai sementara
              // element itu nilai dari 1 data transaksi
              // element.price itu harga transaksi

              // transaksi data 1 = 50.000
              // transaksi data 2 = 100.000
              // transaksi data 3 = 150.000
              // total = 300.000

          return Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      monthYear,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      total.currencyFormatRp,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
                Divider(
                  thickness: 3,
                  color: AppColors.primary,
                  endIndent: context.deviceWidth - 60,
                ),
                // ... itu spread operator
                // Artinya ini buat nambahin semua data transaksi di bulan tersebut
                // Jadi kita gapake itu, hasilnya cuma dianggap 1 list dalam list, 
                // Bukan kumpulan widget history
                // data itu kan isinya list transaksi
                // Map fungsinya buat mengubah list transaksi jadi widget history card
                // Pake to.list itu buat nambahin semua widget history card ke dalam list
                ...data.map((item) => HistoryCard(itemHistory: item)).toList(),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
