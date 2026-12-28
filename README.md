# iPhone 4 (2010) jako drugi telefon: natywne aplikacje na iOS 7

Projekt prywatny: stary iPhone 4 z iOS 7.1.2 dostaje aplikacje, które dziś na nim działają, wyglądają jak oryginalne z iOS 7 i oszczędzają baterię.

To repozytorium pokazuje, **co** powstało i **jak** pracuję. Celowo nie zawiera pełnego kodu, konfiguracji budowania ani formatów danych, więc nie da się z niego zbudować aplikacji.

## Co działa
- **Pogoda** w stylu aplikacji z iOS 7: bieżące miejsce z GPS, dodawanie i usuwanie miast, tła zależne od pogody.
- **Mapy:** wyszukiwanie adresów, trasy samochodem i pieszo, lista zakrętów, komunikaty głosowe po polsku, widok jazdy 3D.
- **Mapy offline:** pobieranie obszaru po nazwie miejscowości i rysowanie go bez internetu.
- **Cały Dolny Śląsk bez internetu:** mapa, wyszukiwanie adresów, trasy i prowadzenie, liczone na samym telefonie (dane zajmują mniej niż 200 MB).
- **Najbliższe wyniki na górze:** wyszukiwanie układa miejsca według odległości od telefonu.

## W planach
- Cała Polska bez internetu.
- Kolejne aplikacje potrzebne w telefonie na co dzień.

## Ograniczenia sprzętu, które kształtują rozwiązania
- jeden rdzeń A4, 512 MB RAM, ekran 320×480 punktów,
- systemowe TLS z iOS 7 nie łączy się z większością dzisiejszych serwerów,
- cel: cały dzień lekkiego używania na baterii.

## Technologie
Objective-C (bez ARC), C i C++ (narzędzia na Macu), UIKit, MapKit, OpenGL ES, SQLite. Dane: OpenStreetMap (© autorzy OpenStreetMap, ODbL), OpenFreeMap, Valhalla, Nominatim.

## Jak pracuję
Kod powstaje z pomocą **Claude Code**. Ja określam, co ma powstać i jak ma się zachowywać, sprawdzam to na telefonie i podejmuję decyzje.
- Zaczynam od potrzeby („ma działać jak telefon do codziennego noszenia”), a nie od technologii.
- Bezpieczeństwo przed instalacją: źródło, suma kontrolna, znane podatności.
- Logika jest testowana na Macu bez telefonu; większe zmiany przechodzą osobny przegląd.
- Zadania, które da się rozdzielić, robią równolegle osobni agenci z ustalonym wcześniej interfejsem.
- Warunki darmowych usług są przestrzegane (limity pobierania map).

## Fragmenty kodu
Dwa wybrane, nie działają samodzielnie:
- [odmiana_ulic.m](fragmenty/odmiana_ulic.m): „Oławska” → „w ulicę Oławską” w komunikatach nawigacji,
- [dopasowanie_do_trasy.m](fragmenty/dopasowanie_do_trasy.m): gdzie na trasie jest kierowca, także gdy trasa się krzyżuje.

---
Wszystkie prawa zastrzeżone. Kod można przeglądać; kopiowanie i używanie wymaga zgody autora.
