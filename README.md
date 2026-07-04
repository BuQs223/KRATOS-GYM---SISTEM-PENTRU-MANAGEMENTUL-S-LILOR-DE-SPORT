# KRATOS-GYM---SISTEM-PENTRU-MANAGEMENTUL-S-LILOR-DE-SPORT

Acest repository contine un extras public si sanitizat din aplicatia KRATOS Gym, folosit pentru documentatia lucrarii de licenta.

Din motive de confidentialitate, codul sursa complet al aplicatiei nu este publicat. In acest repo este inclus doar ecranul de istoric check-in, impreuna cu un wrapper minim Flutter si date demonstrative locale.

## Continut

- `lib/check_in_history_screen.dart` - ecranul de istoric check-in pentru client.
- `lib/main.dart` - pornire minima a aplicatiei demo.
- `pubspec.yaml` - configuratie Flutter minima pentru rularea ecranului.

## Functionalitate demonstrata

- Afisarea istoricului de check-in grupat pe zile.
- Carduri pentru vizite in sali diferite.
- Badge vizual pentru metoda de acces: QR, NFC sau manual.
- Design dark, aliniat cu identitatea vizuala KRATOS Gym.
- Stare de refresh si stare goala pentru istoric.

## Rulare locala

```bash
flutter pub get
flutter run
```

## Nota

Acest proiect este un extract public. Conexiunile reale la backend, baza de date, autentificare si sincronizare offline au fost eliminate din aceasta versiune pentru a proteja informatiile private ale proiectului complet.
