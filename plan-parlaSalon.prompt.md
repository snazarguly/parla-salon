## Plan: Parla Business dizaýn syny

TL;DR: Iň esasy ýalňyşlyklar `lib/main.dart`, `lib/core/router/app_router.dart`, we `lib/core/supabase/supabase_client.dart`-de. `main.dart` diňe `CalendarProvider` berýär, emma ekranda `ClientsProvider`, `AppointmentsProvider`, `CheckoutProvider` ýaly köp sanly provider talap edilýär. Mundan başga-da, ruting diňe `/calendar` üçin meýilleşdirilen we app üçin giňişleýin ýol derejesi ýok.

**Gerekli tapylmalar**
- `lib/main.dart`: Çözgüt `ChangeNotifierProvider` diňe `CalendarProvider` bilen çäklenýär.
- `lib/core/router/app_router.dart`: GoRouter diňe `/calendar` ýoluna eýe.
- `lib/widgets/layout/bottom_nav.dart` we `lib/widgets/layout/main_layout.dart`: Bu ýerde `/clients`, `/reports`, `/settings`, `/checkout`, `/appointments`, `/sales` we beýleki ýol ady gerekli.
- `lib/core/supabase/supabase_client.dart`: Initialize funksiýasy bar, ýöne `main()`-de çagyrma ýok.
- `lib/screens` we beýleki ýerlerde köp sanly `Provider.of<...>` ulanylýar, şonuň üçin global provider üpjünçiligi möhüm.

**Iş tertibi**
1. `main.dart`-i düzetmek: `WidgetsFlutterBinding.ensureInitialized()` we `ParlaSupabase.initialize()` goşmak, soňra `MultiProvider` bilen ähli gerek providerleri (Calendar, Clients, Appointments, Checkout we mümkin bolan başga providerler) döretmek.
2. `app_router.dart`-i giňeltmek: `MainLayout`-iň we `BottomNav`-iň talap edýän ähli ekrany üçin ýollar goşmak we `/calendar`-dan başga app basgançaklaryna geçişi işleýän etmek.
3. Repozitoriler we dummy data: Eger supabase integrasiýasy planlansa, `ClientsRepository`, `AppointmentsRepository`, `SalesRepository` ýaly siniflere real backend wariantlaryny goşmak ýa-da dummy görnüşini dogry saýlamak.
4. Test we barlag: `flutter analyze` we app-i açyp, `/clients`, `/reports`, `/settings`, `/checkout` ýaly ekranda `ProviderNotFound`, `NoSuchMethod`, we ruting säwlikleriniň ýokdugyny barlamak.

**Howa we görnüş taýdan gerek dälsyz zatlar**
- `ParlaSupabase` initialize edilmeýän bolsa, bu funksiýasy bar bolsa-da amaly ýagdaýy ýok. Eger backend isleýän bolsa, ony `main()`-e girizmeli; eger islemeýän bolsa, bu modul we onuň çyzykly kodlary aýyrmak mümkin.
- `app_router.dart`-de ýalňyşan ýa-da ýitgizilen ýol adlaryny goýmak, ekranyň mening tutan ýerine ýetmesiniň öňüni alýar.

**Syn edilen kod ýollary**
- `lib/main.dart` — global provider we Supabase başlangyjy
- `lib/core/router/app_router.dart` — GoRouter konfigurasiýasy
- `lib/widgets/layout/main_layout.dart` — ýollaryň we appbar/ FAB görkezileriniň logikasy
- `lib/widgets/layout/bottom_nav.dart` — bar bolan ýol adlarynyň appRouter bilen utgaşdyrylmagy
- `lib/core/supabase/supabase_client.dart` — backend başlangyç funksiýasy

**Barlag usullary**
1. `flutter analyze` geçir.
2. App-i öçürip-gaçyrmak, aşakdaky ekrana geçmek we `ProviderNotFoundException` ýa-da `GoRouter` ýalňyşlyklaryny gözlemek.
3. Supabase URL we anon key bilen işledilse, `ParlaSupabase.initialize()`-iň çagyrylandygyny we backend birleşigini barlamak.

**Çäräniň çägi**
- Bu meýilnama diňe Flutter app-ynyň dizaýn gurluşyny we ruting/provider düzgünini düzeltmäge niýetlenendir.
- Server tarapy (Supabase DB schema, REST API) ýa-da tassewisi bolmadyk tomadasylaryň çözülişi bu meýilnama girerok.
