import 'dart:io';

void main() {
  print("selamat datang di konversi suhu");
  print("apa yang ingin anda pilih? ");

  while (true) {
    print("1. celcius");
    print("2. Farenheit");
    print("3. Kelvin");
    print("4. keluar");

    stdout.write("apa yang anda pilih? ");
    String pilihan = stdin.readLineSync()!;

    switch (pilihan) {
      case "1":
        celsius();
        break;
      case "2":
        farenheit();
        break;
      case "3":
        kelvin();
        break;
      case "4":
        print("terima kasih sudah menggunakan program ini :) ");
        exit(0);
    }
  }
}

void celsius() {
  stdout.write("berapa celcius? ");
  double c = double.parse(stdin.readLineSync()!);

  double fromCeltoFar = (c * 9 / 5) + 32;
  double fromCeltoKel = c + 273.15;

  print("hasil konversi : ");
  print("$c °C = $fromCeltoFar °F");
  print("$c °C = $fromCeltoKel K");
}

void farenheit() {
  stdout.write("berapa farenheit? ");
  double f = double.parse(stdin.readLineSync()!);

  double fromFartoCel = (f - 32) * 5 / 9;
  double fromFartoKel = fromFartoCel + 273.15;

  print("hasil konversi : ");
  print("$f °F = $fromFartoCel °C");
  print("$f °F = $fromFartoKel K");
}

void kelvin() {
  stdout.write("berapa kelvin? ");
  double k = double.parse(stdin.readLineSync()!);

  double fromKeltoCel = k - 273.15;
  double fromKeltoFar = (fromKeltoCel * 9 / 5) + 32;

  print("hasil konversi : ");
  print("$k K = $fromKeltoCel °C");
  print("$k K = $fromKeltoFar °F");
}
