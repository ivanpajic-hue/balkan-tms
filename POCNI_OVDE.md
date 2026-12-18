# BALKAN TMS – POČNI OVDE

Program 3.2.2 · baza 1.9 + dopune 02 (amortizacija), 03 (reversi) i 04 (prava korisnika, verzija 1.1) · servisna funkcija 1.0 · 18.12.2026

## Šta je u paketu

| Fajl | Čemu služi |
|---|---|
| `01_BAZA_TMS.sql` | Osnovna baza 1.9 za ceo program (vozni park, partneri sa ulogama, ture, nalozi, fakture, ručne fakture, zaduženja, naplata, ulazni računi, obračun vozača, opomene i IOS, kasa i kartice, prava pristupa, skladište dokumenata). Sme da se pokrene više puta. **Do sada se zvao `01_BAZA_TMS_LITE.sql`** – sadržaj je isti, menja se samo ime; nije deo ove isporuke (preimenujte postojeći fajl). |
| `02_BAZA_TMS_AMORTIZACIJA.sql` | **Novo u 3.0.** Dopuna baze za vrednost vozila i amortizaciju: tabela sa vrednošću vozila (vide je samo Administrator i Finansije), šifarnik „Amortizacione grupe“ sa godišnjim stopama, zaštita grupe koja se koristi. Pokreće se posle `01_BAZA_TMS.sql` (korak 2b). Sme da se pokrene više puta; postojeće podatke ne menja. |
| `03_BAZA_TMS_REVERSI.sql` | **Novo u 3.1.** Dopuna baze za reverse: zaglavlje i stavke reversa (broj RV0001/2026; sačuvan revers se ne menja – izmena je novi revers), provera i čuvanje celog reversa odjednom, lista korisnika za izbor odgovornog zaposlenog, šifarnici „Revers – stavke vozača / vozila / tekst izjave“ sa početnim stavkama. Pokreće se posle `01_BAZA_TMS.sql` (korak 2c); ne zavisi od 02. Sme da se pokrene više puta; postojeće podatke ne menja. |
| `04_BAZA_TMS_PRAVA.sql` | **Novo u 3.2.** Dopuna baze za pojedinačna prava korisnika: kolona sa pravima korisnika (samo razlika u odnosu na ulogu), čuvanje korisnika i prava jednim pozivom (samo Administrator), 21 dodatno pravilo pristupa – pravo koje administrator doda korisniku baza zaista i dozvoljava (vozila, vozači sa rokovima i dokumentima, brisanje partnera i reversa, naše firme, šifarnici, stavke reversa, vrednost vozila), brisanje fajlova vozila i vozača iz skladišta, četiri početna linka ka aplikacijama. **Verzija 1.1:** početni linkovi se upisuju samo pri prvom pokretanju – ponovno pokretanje ne vraća linkove koje ste obrisali ili promenili. Pokreće se posle 01, 02 i 03 (korak 2d). Sme da se pokrene više puta; postojeća pravila i podatke ne menja. |
| `index.html` | Program 3.2.2: **brže otvaranje** – pri prijavi se svi osnovni podaci učitavaju odjednom (ranije u 4 koraka, a rokovi dva puta); Rokovi i alarmi, Vozila, Vozači i Partneri prikazuju se odmah, a sveži podaci stižu u pozadini. Sve iz 3.2.1: **Administracija → Linkovi ka aplikacijama** (izmena, isključivanje i brisanje i aktivnih linkova, boja i slova ikonice, redosled; linkovi u meniju **iznad** podataka o prijavi). Sve iz 3.2: **pojedinačna prava korisnika** (Administracija → Korisnici → klik na korisnika: šta vidi, šta unosi i menja, šta briše), **meni sa padajućim grupama** (Operativa, Vozni park, Finansije, Administracija) i **linkovi ka ostalim aplikacijama** (FlowCore, Planer NOVA, Servis, Analiza ture). Sve iz 3.1.1: štampa izveštaja A4 položeno. Sve iz 3.1: **Reversi** (novo, meni odmah ispod „Rokovi i alarmi“: šta je zaduženo kod svakog vozača i u svakom vozilu i od kog datuma, šta nedostaje, kartica „Revers“ kod vozača i vozila, štampa reversa, zbirne liste i spiska nedostataka, administracija stavki). Sve iz 3.0: **Finansije → Bilans uspeha** (period i kvartali, firma, ukupno ili po mesecima, poređenje sa prethodnim periodom ili istim periodom prošle godine, klik na stavku → dokumenti, CSV, štampa) i **vrednost i amortizacija vozila** (kartica u vozilu, pregled po vozilu). Sve iz 2.8: kasa u RSD i EUR, kartice, ručni nalozi, ture, nalozi, fakturisanje, SEF, e-račun, e-pošta, ručne fakture, opomene i IOS, ulazni računi, izveštaji sa grafikonima, uvoz iz Excela. **U njemu su već upisani vaš URL i ključ** (iz fajla koji ste poslali). |
| `00_DIJAGNOSTIKA_BRZINE.sql` | **Novo u 3.2.2.** Provera brzine i stanja baze; **samo čita**, ništa ne menja. Pokrenite je kada program deluje sporo ili pre većih izmena (vidi „Rešavanje problema“) i pošaljite tabelu rezultata. |
| `sablon_uvoz.xlsx` | Excel šablon za prenos podataka iz starih evidencija (vozila, vozači, partneri, ture, nalozi, ulazni računi). Ide na GitHub **pored** `index.html`. **U 2.5 se ne menja** – ostaje fajl iz 2.4 koji je već na GitHub-u. |
| `tms-servis/index.ts` | Servisna funkcija za Supabase (SEF i e-pošta). Postavlja se u Supabase, **ne na GitHub/Vercel** (korak 9). U sebi nema nijednog ključa. |
| `POCNI_OVDE.md` | Ovo uputstvo. |

Ukupno vreme: oko 30–40 minuta. Potrebni su samo pregledač i Notepad.

---

## Već koristite raniju verziju?

Ništa se ne briše; postojeći podaci ostaju.

**Prelazak sa 3.2.1 na 3.2.2 (brže otvaranje):**
1. Na GitHub-u zamenite `index.html` i `POCNI_OVDE.md` i dodajte `00_DIJAGNOSTIKA_BRZINE.sql` (korak 5.2, prevlačenjem). **Bazu ne pokrećete.** URL i ključ su već upisani u `index.html`.
2. Posle oko minut osvežite program (Ctrl+F5). Proverite: u meniju levo, ispod naziva BALKAN TMS, piše „verzija 3.2.2“; prijava i Rokovi i alarmi otvaraju se brže; Vozila, Vozači i Partneri pojavljuju se odmah.
3. Na računaru obrišite (ili preimenujte u `STARO_…`) fajl `01_BAZA_TMS_LITE.sql` ako ga još imate – to je baza **1.8**. Važeća je `01_BAZA_TMS.sql` (baza **1.9**, sa kasom i karticama) sa GitHub-a. Pokretanje stare 1.8 bi pokušalo da vrati starije preglede.

**Prelazak sa 3.2 na 3.2.1 (administracija linkova):**
1. Na GitHub-u zamenite `index.html`, `POCNI_OVDE.md` i `04_BAZA_TMS_PRAVA.sql` (korak 5.2, prevlačenjem). **Bazu ne pokrećete ponovo** – nova verzija 04 menja samo upisivanje početnih linkova na novoj bazi.
2. U programu: **Administracija → Linkovi ka aplikacijama** – izmenite boje, slova i redosled (vidi „Meni i linkovi ka aplikacijama“). Ako je lista prazna, kliknite **Dodaj početne linkove**.
3. U 3.2.1 meni prikazuje samo linkove iz ove liste – nema više ugrađenih linkova koji se nisu mogli menjati.

Ako još niste prešli na 3.2, prvo uradite tri koraka ispod.

**Prelazak sa 3.1.1 na 3.2 (prava korisnika, meni, linkovi):**
1. Pokrenite `04_BAZA_TMS_PRAVA.sql` (korak 2d, 2 minuta). Program 3.2 radi i bez nje: meni i linkovi rade, uloge rade kao do sada, ali pojedinačna prava ne mogu da se sačuvaju (program to kaže porukom).
2. Na GitHub-u zamenite `index.html` i `POCNI_OVDE.md` i dodajte `04_BAZA_TMS_PRAVA.sql` (korak 5.2, prevlačenjem). URL i ključ su već upisani u `index.html`.
3. U programu (administrator): **Administracija → Korisnici** → klik na korisnika → označite dodatna prava → **Sačuvaj**. Korisnik ih dobija kada osveži stranicu ili se ponovo prijavi (vidi „Prava korisnika (3.2) – kako se radi“).

Ako još niste prešli na 3.1, prvo uradite korake ispod, pa zatim tri koraka iznad.

**Prelazak sa 3.0 na 3.1 (reversi):**
1. Pokrenite `03_BAZA_TMS_REVERSI.sql` (korak 2c, 2 minuta). Program 3.1 radi i bez nje, ali tada strana Reversi i kartica „Revers“ prikazuju poruku da baza nije dopunjena.
2. Na GitHub-u zamenite `index.html` i `POCNI_OVDE.md` i dodajte `03_BAZA_TMS_REVERSI.sql` (korak 5.2, prevlačenjem). URL i ključ su već upisani u `index.html`.
3. U programu (administrator): **Reversi → Administracija reversa** – prilagodite stavke i tekst izjave, pa za svakog vozača i svako vozilo unesite prvi revers (vidi „Reversi (3.1) – kako se radi“).

Ako još niste prešli na 3.0, prvo uradite korake ispod, pa zatim tri koraka iznad.

**Prelazak sa 2.8 na 3.0:**
1. **Preimenujte** `01_BAZA_TMS_LITE.sql` u `01_BAZA_TMS.sql` – na računaru (desni klik → Rename) i na GitHub-u (klik na fajl → ikonica olovke → u polju sa imenom fajla obrišite `_LITE` → **Commit changes**). Sadržaj se ne menja i baza 1.9 se **ne pokreće ponovo**. Ako ste na starijoj bazi od 1.9 (program 2.8 vam još nije radio), prvo pokrenite `01_BAZA_TMS.sql` (korak 2).
2. Pokrenite `02_BAZA_TMS_AMORTIZACIJA.sql` (korak 2b, 2 minuta). Program 3.0 radi i bez nje, ali tada Bilans uspeha nema amortizaciju i prikazuje upozorenje.
3. Na GitHub-u zamenite `index.html` i `POCNI_OVDE.md` i dodajte `02_BAZA_TMS_AMORTIZACIJA.sql` (korak 5.2, prevlačenjem). URL i ključ su već upisani u `index.html` – korak 5.3–5.4 **nije potreban**. `sablon_uvoz.xlsx` ostaje isti.
4. U programu: **Šifarnici → Amortizacione grupe (vozila)** – proverite stope; zatim za svako vozilo **Vozila → vozilo → Vrednost i amortizacija** (vidi „Bilans uspeha i amortizacija (3.0)“).
5. Imena projekta na Supabase-u, GitHub-u i Vercel-u (`balkan-tms-lite`) **ne menjajte** – to su adrese, ne naslov programa; promena imena prekida vezu GitHub → Vercel, a ime `balkan-tms` već zauzima stari repozitorijum.
6. Kada budete spremni za SEF i e-poštu: koraci 8 i 9. Do tada sve ostalo radi, a PDF se šalje iz vašeg programa za poštu.

## Korak 1 – Novi Supabase projekat (5 min)

1. Otvorite **supabase.com** → **Sign in**.
2. **Odluka o planu (pročitajte pre klika):**
   - **Free**: projekat se **pauzira posle 7 dana bez korišćenja** i **nema automatskih rezervnih kopija**. Dozvoljena su samo 2 aktivna besplatna projekta.
   - **Pro ($25 mesečno po organizaciji)**: ne pauzira se, dnevne rezervne kopije se čuvaju 7 dana.
   - **Preporuka:** dok probate – Free. **Pre unosa prve prave fakture – Pro.** Fakture su poslovna dokumentacija; gubitak baze bez kopije nije prihvatljiv rizik.
   - Ako već imate 2 aktivna besplatna projekta, stari TMS projekat pauzirajte (njegov projekat → **Project Settings → General → Pause project**). Ne brišite ga.
3. **New project** → izaberite organizaciju.
4. Popunite:
   - **Project name:** npr. `balkan-tms-app` (postojeći projekat zadržava svoje ime – ne menjajte ga)
   - **Database password:** kliknite **Generate a password** i sačuvajte lozinku (npr. u menadžer lozinki).
   - **Region:** **Central EU (Frankfurt)**.
   - Ako forma nudi **Security options**, ostavite podrazumevano (Data API + Connection string, `public` schema).
5. **Create new project** i sačekajte 1–2 minuta da se projekat napravi.

## Korak 2 – Pokretanje baze (3 min)

1. Levo: **SQL Editor** → **New query**.
2. Na računaru: desni klik na `01_BAZA_TMS.sql` → **Open with → Notepad** → **Ctrl+A**, **Ctrl+C**.
3. U Supabase polje: **Ctrl+V** → dugme **Run** (dole desno).
4. Ako Supabase upozori na „destructive operations“ → **Run this query** (skripta samo zamenjuje sopstvena pravila, podaci se ne brišu).
5. Dole se pojavljuje rezultat. Ispravno je:

| rezultat | tabela | pravila_rls | pravila_dokumenti | stavki_sifarnika | ispravljeno_eur_kurseva | kasa_i_kartice |
|---|---|---|---|---|---|---|
| BAZA SPREMNA | 26 | 94 | 3 | 115 | broj ispravljenih EUR kurseva (na novoj bazi 0) | DA |

Na postojećoj bazi `stavki_sifarnika` može biti drugačiji broj (vaše dopune i brisanja) – to je u redu. Posle dopuna 02, 03 i 04 brojevi „tabela“ i „pravila_rls“ mogu biti veći (02: za 1 i 4; 03: za 3 i 3; 04: za 0 i 21) – i to je u redu. Bitno je **BAZA SPREMNA** i **kasa_i_kartice = DA**.

Ako je **pravila_dokumenti = 0**, uradite i korak 3b.

## Korak 2b – Dopuna baze za amortizaciju vozila (2 min)

1. **SQL Editor** → **New query**.
2. Desni klik na `02_BAZA_TMS_AMORTIZACIJA.sql` → **Open with → Notepad** → **Ctrl+A**, **Ctrl+C** → u Supabase polje **Ctrl+V** → **Run**.
3. Ako Supabase upozori na „destructive operations“ → **Run this query** (skripta samo dodaje; postojeći podaci se ne menjaju).
4. Ispravan rezultat:

| rezultat | pravila_amortizacija | amortizacione_grupe | vozila | vozila_sa_vrednoscu |
|---|---|---|---|---|
| DOPUNA SPREMNA | 4 | 3 (ili više) | broj vaših vozila | 0 na početku |

Poruka „Prvo pokrenite 01_BAZA_TMS.sql…“ znači da osnovna baza nije postavljena – prvo korak 2. Ako je **amortizacione_grupe = 0**, upišite grupe ručno u Šifarnici → Amortizacione grupe (vozila).
Kada ubuduće ponovo pokrenete `01_BAZA_TMS.sql` (nova verzija baze), posle njega pokrenite i `02_BAZA_TMS_AMORTIZACIJA.sql`, `03_BAZA_TMS_REVERSI.sql` i `04_BAZA_TMS_PRAVA.sql` – tim redom.

## Korak 2c – Dopuna baze za reverse (2 min)

1. **SQL Editor** → **New query**.
2. Desni klik na `03_BAZA_TMS_REVERSI.sql` → **Open with → Notepad** → **Ctrl+A**, **Ctrl+C** → u Supabase polje **Ctrl+V** → **Run**.
3. Ako Supabase upozori na „destructive operations“ → **Run this query** (skripta samo dodaje; postojeći podaci se ne menjaju).
4. Ispravan rezultat:

| rezultat | pravila_reversi | stavke_vozila | stavke_vozaca | tekst_izjave | reversi |
|---|---|---|---|---|---|
| DOPUNA SPREMNA | 3 | 13 | 7 | 2 | 0 na početku |

Poruka „Prvo pokrenite 01_BAZA_TMS.sql…“ znači da osnovna baza nije postavljena – prvo korak 2. Brojevi stavki posle vaših izmena mogu biti drugačiji – to je u redu. Početne stavke upisuju se samo dok je lista prazna: ponovno pokretanje ne vraća stavke koje ste obrisali.

## Korak 2d – Dopuna baze za pojedinačna prava korisnika (2 min)

1. **SQL Editor** → **New query**.
2. Desni klik na `04_BAZA_TMS_PRAVA.sql` → **Open with → Notepad** → **Ctrl+A**, **Ctrl+C** → u Supabase polje **Ctrl+V** → **Run**.
3. Ako Supabase upozori na „destructive operations“ → **Run this query** (skripta samo dodaje; postojeća pravila i podaci se ne menjaju).
4. Ispravan rezultat:

| rezultat | pravila_prava | pravilo_skladiste | amortizacija | reversi | linkovi_aplikacija | korisnici_sa_pravima |
|---|---|---|---|---|---|---|
| PRAVA SPREMNA | 21 | 1 | DA | DA | 4 pri prvom pokretanju, kasnije broj vaših linkova | 0 na početku |

- **pravila_prava = 16** i „NE – pokrenite 02/03“: dopune 02 ili 03 još nisu pokrenute. Pokrenite ih (koraci 2b i 2c), pa ponovo ovu skriptu.
- Poruka „Prvo pokrenite 01_BAZA_TMS.sql…“ znači da osnovna baza nije postavljena – prvo korak 2.
- **pravilo_skladiste = 0**: **Storage → Policies → dokumenti → New policy → For full customization**, operacija **DELETE**, uloga `authenticated`, ime `prava_dok_brisanje`, izraz:
  `bucket_id = 'dokumenti' and ((split_part(name, '/', 1) = 'VOZILO' and (public.ima_pravo('vozila', 'm') or public.ima_pravo('vozila', 'b'))) or (split_part(name, '/', 1) = 'VOZAC' and (public.ima_pravo('vozaci', 'm') or public.ima_pravo('vozaci', 'b'))))`
  Bez ovog pravila sve radi, samo fajl ostaje u skladištu kada korisnik sa dodatim pravom obriše dokument vozila ili vozača.
- Početni linkovi se upisuju samo pri prvom pokretanju ove skripte: ponovno pokretanje ne vraća linkove koje ste obrisali ili promenili.

## Korak 3 – Prvi korisnik i zaključavanje registracije (3 min)

1. Levo: **Authentication → Users → Add user → Create new user**.
2. Upišite svoj e-mail i lozinku, uključite **Auto Confirm User** → **Create user**.
   Prvi korisnik u sistemu automatski postaje **Administrator**.
3. Zaključajte samostalnu registraciju (korisnike pravi samo administrator):
   **Authentication → Sign In / Providers** → isključite **Allow new users to sign up** → **Save**.
   (Dodavanje korisnika iz koraka 1 i dalje radi.)

**3b – samo ako je pravila_dokumenti = 0:** pokrenite skriptu ponovo (korak 2). Ako je i dalje 0:
**Storage → New bucket** → ime `dokumenti`, **Public bucket isključen** → **Create**. Zatim **Storage → Policies → dokumenti → New policy → For full customization** i napravite tri pravila za ulogu `authenticated`:
- SELECT i INSERT, izraz: `bucket_id = 'dokumenti' and public.moja_uloga() is not null`
- DELETE, izraz: `bucket_id = 'dokumenti' and public.moja_uloga() in ('ADMIN','FINANSIJE')`

## Korak 4 – Adresa baze i javni ključ (3 min)

1. **Project Settings → API Keys** → kopirajte **Publishable key** (počinje sa `sb_publishable_`).
   Ako ga nema, otvorite karticu **Legacy API keys** i kopirajte **anon public**.
2. **Project Settings → Data API** (ili dugme **Connect** na početnoj strani projekta) → kopirajte **Project URL** (`https://xxxx.supabase.co`).
3. **Nikada** ne koristite **secret** ni **service_role** ključ u programu – on zaobilazi sva prava pristupa.

Ova dva podatka upisujete u `index.html` u koraku 5.4. Publishable ključ je javni po prirodi; podatke štite prijava i prava pristupa u bazi.

## Korak 5 – GitHub i Vercel (10 min)

1. **github.com** → **New repository** → ime npr. `balkan-tms-app` (postojeći repozitorijum ne preimenujte) → **Private** → **Create repository**.
2. Kliknite **uploading an existing file** → prevucite `index.html`, `sablon_uvoz.xlsx`, `01_BAZA_TMS.sql`, `02_BAZA_TMS_AMORTIZACIJA.sql` i `POCNI_OVDE.md` → **Commit changes**.
3. U repozitorijumu kliknite `index.html` → ikonica olovke (**Edit**).
4. Pri vrhu skripte (oko 230. reda; pretraga Ctrl+F → KONFIG) nađite blok `KONFIG` i zamenite samo tekst između navodnika:
   ```
   SUPABASE_URL:   'https://xxxx.supabase.co',
   SUPABASE_KLJUC: 'sb_publishable_...'
   ```
   Navodnici i zarez na kraju prvog reda ostaju. → **Commit changes**.
5. **vercel.com** → **Add New → Project** → **Import** pored imena vašeg repozitorijuma.
   **Framework Preset: Other**, ostalo ne dirajte → **Deploy**.
6. Posle oko 30 sekundi dobijate adresu, npr. `https://balkan-tms-app.vercel.app`. Svaka buduća izmena fajla na GitHub-u sama se objavljuje za oko minut.
7. Opciono: **Supabase → Authentication → URL Configuration → Site URL** = ta Vercel adresa.

## Korak 6 – Prva podešavanja u programu (10 min)

Otvorite Vercel adresu i prijavite se.

1. **Naše firme** – dopunite obe firme: adresa, PIB, matični broj, PDV broj, IBAN, banka, tekst u podnožju fakture. Ovi podaci idu na svaku fakturu (faza 3).
2. **Šifarnici**:
   - **Valute i kursevi** – proverite kurs RSD (upisan je okviran 117,2 – unesite važeći srednji kurs NBS).
   - **PDV stope** – za stopu 0 % neka knjigovođa upiše tačan osnov oslobođenja (taj tekst se štampa na fakturi).
   - **Rokovi – vozila / vozači** – podesite koliko dana ranije stiže upozorenje.
   - **Pravila i podešavanja** – koja firma uvek izdaje internu i gotovinsku fakturu (BA; obrišete li kod firme, firma se bira slobodno), posle čije dinarske fakture se dodaje interna (BT), umanjenje po jedinici (50 EUR) i **VOZAC_KM_CENA** – iznos po pređenom km za obračun vozača u EUR, sa dve decimale (npr. 0,12; 0 = ne računa se).
   - **Brisanje:** dugme „Obriši“ (samo administrator) radi samo za stavku koja se nigde ne koristi; inače program kaže gde se koristi – takvu stavku isključite (Aktivno). Stavke na koje se program oslanja (podešavanja, osnovne vrste faktura, EUR i RSD…) ne mogu se obrisati.
   - **Tipovi faktura** – kolona „Serija broja“: `{FIRMA}-FAK` za RSD, EUR i internu fakturu, `GOT-FAK` za gotovinsku. Ista serija = zajednički niz brojeva. Menjajte samo uz dogovor sa knjigovođom, pre prve prave fakture.
   - **Amortizacione grupe (vozila)** – godišnja stopa amortizacije po grupi (početno: kamioni, tegljači i autotransporteri 15 %, prikolice 10 %, putnička i ostala vozila 20 %). Uskladite ih sa knjigovođom pre prvog bilansa.
3. **Korisnici** – nove korisnike dodajte kao u koraku 3.1–3.2, pa ovde kliknite na korisnika i dodelite mu ulogu. Uloga daje osnovna prava (tabela ispod); pojedinačno dodavanje i oduzimanje prava opisano je u „Prava korisnika (3.2) – kako se radi“.

| Uloga | Može |
|---|---|
| Administrator | sve, uključujući vozni park, šifarnike i korisnike, vrednost vozila i stope amortizacije, brisanje promena u kasi i ručnih naloga, administraciju reversa i brisanje pogrešno unetog reversa |
| Dispečer | ture, nalozi i stavke prihoda, partneri, **reversi (pregled, unos, štampa)**; pregled voznog parka, alarma i troškova ture (bez rezultata, obračuna vozača, bilansa i vrednosti vozila) |
| Finansije | sve kao dispečer + troškovi ture, obračun vozača, izdavanje i storno faktura, ručne fakture, SEF i e-pošta, potraživanja, naplata, opomene i IOS, ulazni računi, izveštaji, kasa (unos i izmena), kartice, ručni nalozi, **bilans uspeha, pregled vrednosti i amortizacije vozila** |
| Svi (sve tri uloge) | **Reversi**: pregled, unos novog reversa i štampa; stavke i tekst izjave uređuje samo Administrator |

4. Unesite vozila i vozače, za svakog **Rokovi** (registracija, tehnički, osiguranje, vozačka, lekarski…) i po potrebi **Dokumenti** (skenirana saobraćajna, polisa…). Za vozila administrator upisuje i **Vrednost i amortizacija** (nabavna vrednost, datum nabavke, grupa). Zatim za svakog vozača i svako vozilo unesite **Revers** (vidi „Reversi (3.1) – kako se radi“).
5. Unesite partnere (nalogodavce i klijente) – za svakog **ulogu** (kupac, nalogodavac, dobavljač, ostalo; može više) i bar jedan **kontakt za naplatu**.
6. **Šifarnici → Kategorije troškova** – prilagodite listu. Iste kategorije koriste se za ulazne račune i za troškove ture.

## Korak 6b – Početno stanje potraživanja (jednom, pri prelasku)

1. Izaberite **dan prelaska** (npr. poslednji dan u mesecu) i od knjigovođe uzmite **spisak otvorenih stavki kupaca na taj dan** (po dokumentu: broj, datum, dospeće, preostali iznos).
2. **Potraživanja → Novo zaduženje** – jedan unos po **svakom otvorenom dokumentu**, ne jedan zbirni iznos po partneru. Samo tako rade delimične uplate i pregled starosti duga.
   - **Broj dokumenta iz starog sistema** – broj fakture iz knjigovodstva (sprečava dupli unos).
   - **Klijent** – na koga glasi stara faktura; **Nalogodavac** – samo ako dug plaća neko drugi.
   - **Iznos** – preostali neplaćeni iznos na dan prelaska (sa PDV).
3. **Kontrola:** Potraživanja → status „Otvoreno“, period „Ceo period“ → zbir „Preostalo“ mora biti jednak saldu kupaca u knjigovodstvu na dan prelaska.
4. Uplate posle dana prelaska unosite u kartici **Uplate** (delimično) ili označavanjem u listi i dugmetom **Označi plaćeno** (ceo ostatak).

Zaduženje je evidencija postojećeg duga – nije nova faktura i ne ulazi u prihode novog perioda. Za nove usluge koje nisu prevoz potrebna je prava faktura (faza 3).

## Prava korisnika (3.2) – kako se radi

**Administracija → Korisnici** → klik na korisnika. U fioci su ime, uloga, „Aktivan“ i tabela **Prava pristupa**: za svaki deo programa kolone **Vidi**, **Unos i izmena** i **Brisanje**.

- Kvačice su postavljene prema ulozi. Dodajte ili uklonite pojedinačna prava i kliknite **Sačuvaj**. **Zeleno** polje = dodato iznad uloge, **žuto** = oduzeto od uloge; u listi korisnika piše npr. „+3 dodato −1 oduzeto“ ili „po ulozi“.
- „Unos i izmena“ i „Brisanje“ traže „Vidi“: kada isključite „Vidi“, isključuju se i ostala dva; kada ga ponovo uključite, vraćaju se prava uloge.
- **Vrati na prava uloge** briše sve izuzetke tog korisnika.
- Korisnik dobija nova prava kada **osveži stranicu ili se ponovo prijavi**. U meniju mu ispod imena piše „Finansije · prilagođena prava“.
- **Administrator** uvek ima sva prava – tabela je zaključana. Za ograničen pristup izaberite ulogu Dispečer ili Finansije i dodajte samo ono što treba.

**Šta može da se doda iznad uloge** (baza to zaista dozvoljava kroz `04_BAZA_TMS_PRAVA.sql`):

| Deo programa | Može da se doda |
|---|---|
| Vozila, Vozači | unos i izmena, brisanje – uz to rokovi (alarmi) i dokumenti vozila odnosno vozača |
| Vrednost i amortizacija vozila | pregled, unos i izmena |
| Partneri, Reversi | brisanje |
| Stavke reversa | administracija stavki i teksta izjave |
| Naše firme, Šifarnici i linkovi ka aplikacijama | pregled, unos i izmena (brisanje stavke šifarnika i linka ostaje samo Administratoru) |

**Šta može samo da se oduzme:** ture, nalozi, troškovi ture, obračun vozača, kasa, kartice, fakture i potraživanja, ulazni računi, opomene i IOS, bilans, izveštaji. Te delove baza proverava po ulozi. Kome trebaju finansije, dajte ulogu **Finansije** i isključite ono što ne treba.

**Samo Administrator** (ne dodeljuje se pojedinačno): Korisnici i prava, Uvoz iz Excela, Rezervna kopija, brisanje faktura, opomena, stavki šifarnika i linkova ka aplikacijama, brisanje promena u kasi i ručnih naloga.

**Primer – Finansije koje unose vozila, alarme i reverse:** uloga **Finansije** + kvačice **Vozila – Unos i izmena**, **Vozači – Unos i izmena** i po potrebi **Stavke reversa**. Unos reversa već imaju sve uloge.

**Važno o oduzimanju:** oduzeto pravo program sprovodi u meniju i na dugmadima, a baza i dalje štiti podatke po ulozi. Korisnik koji zna da programira mogao bi do podataka svoje uloge da dođe i mimo programa. Zato za osetljive podatke birajte ulogu (npr. Dispečer umesto Finansija sa oduzetim pravima), a oduzimanje koristite za pregledniji meni. Bilans uspeha uvek uključuje amortizaciju, i kada je korisniku oduzet pregled „Vrednost i amortizacija“ – inače bi rezultat bio pogrešan.

## Meni i linkovi ka aplikacijama (3.2 / 3.2.1)

- Grupe **Operativa, Vozni park, Finansije i Administracija** otvaraju se i zatvaraju klikom na naslov; broj pored naslova je broj stavki. Grupa u kojoj je otvorena strana sama se otvori, a zatvorena grupa sa otvorenom stranom ima žutu oznaku sa leve strane. Program pamti koje su grupe otvorene na tom računaru. Na telefonu se prikazuju sve stavke, kao do sada.
- **Linkovi ka aplikacijama** su u bočnom meniju **iznad** imena, uloge i dugmadi **Promeni lozinku / Odjava**; otvaraju se u novoj kartici.
- Uređuju se u **Administracija → Linkovi ka aplikacijama**. Svaki red ima: pregled ikonice, **Naziv**, **Adresu** (mora da počne sa `https://`), **Slova** (do tri, npr. FC; prazno = početna slova naziva), **Boju** i **Aktivan**.
  - **Izmena:** promenite polja u redu → **Sačuvaj** (dugme postaje istaknuto kada ima nesačuvanih izmena). Važi i za aktivne linkove; meni se osveži odmah.
  - **Isključivanje:** skinite kvačicu **Aktivan** → **Sačuvaj**. Link nestaje iz menija, a u listi ostaje bled i može ponovo da se uključi.
  - **Brisanje:** **Obriši** (samo Administrator). Ako vam link možda opet zatreba, bolje ga isključite.
  - **Boja:** klik na polje boje – Chrome i Edge prvo nude boje programa, a može se izabrati i bilo koja druga. Slova na ikonici su bela ili tamna, šta je čitljivije na izabranoj boji.
  - **Redosled:** strelice **↑ ↓**.
  - **Nov link:** prvi red tabele → naziv, adresa, po želji slova i boja → **Dodaj**; dodaje se na kraj.
- Prazna lista: dugme **Dodaj početne linkove** upisuje FlowCore, Planer NOVA, Servis i Analiza ture.
- Ko sme: pregled – pravo „Šifarnici i linkovi ka aplikacijama – Vidi“; izmena, isključivanje i redosled – „Unos i izmena“; brisanje – samo Administrator. Linkove u meniju vide svi korisnici.
- Linkovi više nisu u **Šifarnicima** – imaju svoju stranu.

## Štampa izveštaja i pregleda (3.1.1)

- **Izveštaji i pregledi** (zbirne liste reversa, spisak nedostataka, Bilans uspeha, amortizacija, dnevnik kase, kartice, Izveštaji, kao i štampa bilo kog ekrana preko **Ctrl+P**) štampaju se na **A4 položeno**.
- Ako je tabela šira od strane, prikaz se sam umanji tako da **cela širina stane na jednu stranu**; po visini ide na koliko god strana treba, a zaglavlje tabele se ponavlja na svakoj strani. U traci prozora za štampu piše koliko je umanjeno (npr. „umanjen na 82 %“).
- **Dokumenti** (faktura, nalog, revers, opomena, IOS, nalog kase) ostaju A4 uspravno.
- Chrome i Edge sami biraju položeno. Ako vaš pregledač (npr. Safari) u dijalogu ponudi „Uspravno / Portrait“, izaberite **Položeno / Landscape** – umanjenje po širini je već urađeno za položenu stranu.
- Štampa ekrana preko Ctrl+P ima zbijenije tabele nego ekran. Za pregled reversa jasnija je štampa dugmetom **Štampaj zbirnu listu** (manje umanjenje, „NEDOSTAJE“ velikim slovima).

## Reversi (3.1) – kako se radi

Meni **Reversi**, odmah ispod „Rokovi i alarmi“. Vide ga i unose sve tri uloge. Stavke i tekst izjave uređuje Administrator; pogrešno unet revers briše samo Administrator.

**Prvi put (administrator, jednom)**
1. Korak 2c – pokrenite `03_BAZA_TMS_REVERSI.sql`.
2. **Reversi → Administracija reversa** → „Stavke reversa vozača“ i „Stavke reversa vozila“. Početne stavke su predlog (7 za vozače, 13 za vozila) – prilagodite ih pre prvog unosa:
   - **Naziv** – kako se štampa na reversu.
   - **Obavezna** – ako nije zadužena, u pregledu i na štampi piše „nedostaje“.
   - **Važi za tipove vozila** – ništa označeno = sva vozila. Primer: licenca, aparat i prva pomoć samo za motorna vozila, ne za prikolice (tako je već podešeno).
   - **Redosled** i **Aktivna**. Izmenu u redu potvrdite dugmetom **Sačuvaj** u tom redu; novu stavku upišite u prvi red → **Dodaj**.
   - Stavka koja je bar jednom zadužena ne može da se obriše – isključite je (Aktivna). Promena naziva važi za pregled i nove reverse; stari reversi zadržavaju naziv iz trenutka potpisa.
3. Isto mesto, dole: **Tekst izjave na štampanom reversu** (posebno za vozača i za vozilo) → **Sačuvaj tekst**. Prazno polje = revers bez izjave. Vidi „Važno“ ispod.

**Unos reversa (svakodnevno)**
1. **Reversi → Vozači** ili **Vozila** → klik na red. Isto se otvara i iz Vozni park → vozač ili vozilo → kartica **Revers**.
2. **Unesi revers** (prvi put) ili **Izmeni revers**.
3. **Odgovorni zaposleni** – ko vrši sravnjenje i predaju (lista korisnika programa; podrazumevano vi). **Datum reversa** – podrazumevano danas. Za vozilo obavezno: **Vozač koji preuzima vozilo i potvrđuje revers**.
4. Čekirajte svaku zaduženu stavku – datum zaduženja se sam upiše (datum reversa); promenite ga na stvarni datum predaje. Po potrebi **Kol.**, **Broj / oznaka** (broj kartice, serijski broj, broj ključeva) i **Napomena**. Kvačica u zaglavlju tabele označava sve.
5. Vraćena stavka: skinite kvačicu – program u napomenu upiše „Vraćeno dd.mm.gggg“.
6. **Sačuvaj i štampaj** → u prozoru za štampu **Štampaj** (ili „Sačuvaj kao PDF“) → potpisuju odgovorni zaposleni i vozač. Potpisan revers čuvajte u fascikli ili ga skenirajte u karticu **Dokumenti**.

**Pravila**
- Sačuvan revers se ne menja. Svaka izmena je novi revers sa novim brojem (RV0001/2026, RV0002/2026…); prethodni ostaje u **Istoriji reversa** i štampa se sa oznakom „više ne važi“. Novi revers na štampi navodi koji revers zamenjuje.
- Važeći je poslednji revers po datumu. Datum novog reversa ne može biti u budućnosti ni pre važećeg reversa; datum zaduženja ne može biti posle datuma reversa.
- Ako je drugi korisnik u međuvremenu sačuvao revers za isto vozilo ili vozača, program to javi i ništa ne prepisuje – zatvorite i ponovo otvorite karticu.
- Revers bez ijedne zadužene stavke je dozvoljen – tako se radi razduženje kada vozač odlazi ili vozilo izlazi iz upotrebe.
- Kartica „Revers“ vozača pokazuje i vozila koja je preuzeo po važećem reversu vozila.

**Pregled, filteri i štampa**
- Dva odvojena pregleda: **Vozači** (aktivni) i **Vozila** (u upotrebi). U kolonama su stavke: ✓ sa datumom zaduženja; **nedostaje** – obavezna stavka nije zadužena (i kad revers još nije unet); – nije zaduženo; **n/p** – ne odnosi se na tip vozila. Tačka pored naziva kolone = obavezna stavka. Pređite mišem preko ćelije za količinu, oznaku i napomenu.
- Filteri: pretraga, firma, **Svi / Sa nedostacima / Bez reversa / Kompletni**, filter po stavci (ikonica pored naziva kolone – npr. sva vozila kojima nedostaje polisa). Klik na red otvara revers.
- Crveno upozorenje: neaktivan vozač ili vozilo van upotrebe još ima zadužene stavke – razdužite ih (ili ih prikažite u tabeli kvačicom u upozorenju).
- Dugmad poštuju izabrane filtere: **Štampaj zbirnu listu** (A4 položeno, cela širina na jednoj strani, „NEDOSTAJE“ označeno, zbir nedostataka po stavci, potpisi Sastavio / Kontrolisao), **Spisak nedostataka** (A4 položeno, šta kome nedostaje, kolona „Rešeno“ za ručni upis), **Pojedinačni reversi** (svaki na svojoj strani; kome revers nije unet dobija prazan obrazac), **Izvoz (CSV)**.
- Prazan obrazac za popunjavanje rukom: kartica Revers → **Štampaj prazan obrazac**.
- Štampa se otvara u novom prozoru – pregledač mora da dozvoli iskačuće prozore za adresu programa.

**Važno**
- **Tekst izjave:** predloženi tekst ne sadrži odgovornost za štetu ni odbijanje od zarade. Takvu odredbu ne upisujte bez provere pravnika (BT – srpski propisi o radu; BA – slovenački) i bez osnova u ugovoru o radu.
- Revers se štampa na srpskom, i za vozače i vozila BA. Ako je za BA potrebna slovenačka verzija – javite.
- Revers ne zamenjuje rokove: rok važenja polise, registracije ili vozačke i dalje se vodi u kartici **Rokovi**.

## Bilans uspeha i amortizacija (3.0) – kako se radi

Meni **Finansije → Bilans uspeha**. Vide ga Administrator i Finansije. Iznosi su u EUR bez PDV-a. Ovo je upravljački pregled – nije zamena za zvanični bilans knjigovođe.

**Prvi put (administrator, jednom)**
1. Korak 2b – pokrenite `02_BAZA_TMS_AMORTIZACIJA.sql`.
2. **Šifarnici → Amortizacione grupe (vozila)** – proverite godišnje stope sa knjigovođom. Ako stope odgovaraju onima iz knjiga, upravljački rezultat je blizu knjigovodstvenog. Za BA je poreski maksimum za vozila 20 % (ZDDPO-2, član 33); srpske poreske grupe važe samo za poreski bilans.
3. Za svako vozilo: **Vozila → vozilo → kartica „Vrednost i amortizacija“** → nabavna vrednost **bez PDV-a** (sa carinom, prevozom, prvom registracijom), valuta (za dinare: srednji kurs NBS na dan nabavke), **datum nabavke**, grupa (predlaže se po tipu vozila), po potrebi posebna stopa i preostala vrednost → **Sačuvaj**. Odmah se vide mesečna amortizacija, otpisano do danas, sadašnja vrednost i plan po godinama.
4. Prodato ili rashodovano vozilo: upišite **datum prodaje** (vrednost ne brišite) – amortizacija staje posle tog meseca, a prošli periodi ostaju ispravni.

**Kako se računa amortizacija**
- Linearno, posebno za svako vozilo: mesečno = (nabavna − preostala vrednost) / kurs × godišnja stopa / 12.
- Počinje 1. dana meseca posle datuma nabavke; završava se kad se otpiše cela osnovica ili zaključno sa mesecom prodaje.
- Deo meseca računa se srazmerno danima, pa zbir meseci uvek daje isti iznos kao cela godina.
- U bilansu se računa **najkasnije do danas** – za „Ovu godinu“ nema amortizacije budućih meseci.
- Primer: tegljač 11.720.000 RSD, kurs 117,2 = 100.000 EUR, stopa 15 %, nabavka 10.03.2026 → od 01.04.2026 po 1.250,00 EUR mesečno; za 2026. do 29.10. = 8.669,35 EUR; potpuno otpisan 11.2032.

**Bilans uspeha – filteri i struktura**
- **Period**: ovaj ili prošli mesec, kvartal, godina, ceo period ili od–do. **Firma**: „Sve“ ne računa interne fakture; za jednu firmu interna faktura je prihod firme koja je izdaje i trošak firme koja je prima.
- **Prikaz**: ukupno za period ili po mesecima (do 24 meseca, sa grafikonom). **Poređenje** (uz „Ukupno“): prethodni period ili isti period prošle godine, sa razlikom u EUR i %. Period u toku poredi se do istog dana (npr. 1.–29. oktobar sa 1.–29. septembrom).

| Deo bilansa | Šta ulazi |
|---|---|
| Poslovni prihodi | fakture iz naloga i ručne fakture po vrsti (osnovica bez PDV-a, po datumu prometa; bez storniranih i zaduženja – početnih stanja), ostali prihodi iz kase i ručnih naloga |
| Troškovi poslovanja | po kategoriji: ulazni računi bez PDV-a, troškovi tura (trošak povezan sa ulaznim računom samo jednom), troškovi iz kase i ručni nalozi na kartice troškova |
| Troškovi vozača | obračun vozača po vrsti: zarada, dnevnice, bonusi, dodaci, odbici (akontacije i isplate nisu trošak) |
| Interni troškovi | samo za jednu firmu: interne fakture primljene od firme u grupi |
| Rezultat pre amortizacije | isti broj kao Izveštaji → Rezultat po mesecima (ista godina i firma) |
| Amortizacija vozila | po amortizacionoj grupi; vozila firme vlasnika |
| Poslovni rezultat | rezultat posle amortizacije, sa maržom (% prihoda) |

- **Klik na stavku** (npr. „Gorivo“) otvara spisak dokumenata od kojih je nastala; klik na dokument otvara fakturu, ulazni račun, turu, kasu, ručni nalog ili obračun. Klik na grupu amortizacije pokazuje vozila.
- **Izvoz u Excel (CSV)** i **Štampaj** (A4 položeno, potpisi Sastavio / Odobrio) poštuju izabrane filtere.
- Kartica **Amortizacija vozila**: po vozilu nabavna vrednost, mesečno, u periodu, otpisano, sadašnja vrednost i status (u amortizaciji, otpisano, prodato, nepotpuni podaci). „I vozila bez upisane vrednosti“ pokazuje šta još treba uneti.
- Bilans uspeha više nije u Karticama – sve je na jednom mestu u meniju Finansije.

**Važno – da bilans bude tačan**
- **Lizing:** za vozilo na finansijskom lizingu upisuje se vrednost vozila, a rate lizinga ne unose se kao trošak u punom iznosu (trošak je samo kamata). Inače se vozilo u bilansu računa dva puta. Vozilo na operativnom lizingu ili zakupu nema amortizaciju.
- **Promena stope** menja amortizaciju i za prošle periode. Posle zaključenja godine stope ne menjajte; za jedno vozilo koristite „Posebnu stopu“.
- **Prodaja vozila:** prihod od prodaje unesite kao ručnu fakturu. Neotpisana vrednost u trenutku prodaje (gubitak ili dobitak od prodaje) nije automatski u bilansu – po dogovoru sa knjigovođom unesite je ručnim nalogom na karticu troška.
- Nisu obuhvaćeni kamate, kursne razlike ni porez na dobit.


## Kasa i kartice (2.8) – kako se radi

Meni **Finansije → Kasa** i **Finansije → Kartice**. Vide ih Administrator i Finansije.

**Šta je šta**
- **Kasa** = gotovina. Vodi se posebno za svaku firmu (BA, BT) – dugme „Kasa firme“ na vrhu – u **RSD i EUR**. Stanje ne može da padne ispod nule **ni na jedan dan** (ni kad se naknadno unese promena sa ranijim datumom). Isto proverava i baza, pa ni dva korisnika istovremeno ne mogu isplatiti isti novac.
- **Kartica** = sve promene za jednog vozača, partnera, kategoriju troška, vrstu prihoda ili ostalu karticu (npr. Banka, Početno stanje). Kartice se **ne unose posebno** – nastaju same iz obračuna vozača, troškova ture, faktura i uplata, ulaznih računa i plaćanja, kase i ručnih naloga.
- **Ulaz** na kartici = odobrenje (zarada vozača, uplata kupca, obaveza prema dobavljaču, prihod). **Izlaz** = zaduženje (isplata, faktura kupcu, trošak). **Saldo = ulaz − izlaz**; uz saldo piše „dugujemo“ (obaveza firme), „duguje nama“ (potraživanje) ili „trošak“.

**Prvi put (jednom po firmi)**
1. Kasa → izaberite firmu → **Uplata u kasu** → Valuta EUR → Iznos = gotovina u kasi danas → Kartica – vrsta **Ostalo** → Kartica **Početno stanje** → **Sačuvaj**.
2. Isto za RSD.
3. Šifarnici → **Kategorije troškova** (npr. Rezervni delovi je dodat), **Vrste prihoda**, **Ostale kartice (kasa)** – dopunite po potrebi.
4. Partneri: svakom partneru označite **Ulogu** (kupac, nalogodavac, dobavljač, ostalo; može više). Postojećim partnerima uloge su upisane same iz naloga, faktura i ulaznih računa – proverite ih (Partneri → filter po koloni „Uloga“ → „bez uloge“). Uloga je obavezna za novog partnera; nalog i faktura sami dodaju ulogu nalogodavca i kupca.

**Šablon za unos u kasi** – redom: Uplata ili Isplata → datum → valuta → iznos → kartica (vrsta, pa sama kartica) → po potrebi veza → opis → **Sačuvaj**. Ispod forme se odmah vidi „Stanje posle ove promene“; ako novca nema dovoljno, piše crveno i Sačuvaj je zaključan. Posle čuvanja šablon ostaje spreman za sledeću promenu (zadržava datum, valutu i vrstu kartice). **Sačuvaj i štampaj nalog** odmah otvara nalog za uplatu / isplatu (dva primerka na A4, iznos i slovima, mesta za potpis).

| Šta se desilo | Uplata / Isplata | Kartica – vrsta | Kartica | Veza | Šta program uradi sam |
|---|---|---|---|---|---|
| Isplata vozaču | Isplata | Vozač | vozač | – | upiše „Isplata iz kase“ u obračun vozača (obračunski list i kartica se slažu) |
| Vozač vraća novac | Uplata | Vozač | vozač | – | upiše „Uplata vozača u kasu“ u obračun vozača |
| Kupac plaća fakturu gotovinom | Uplata | Partner | kupac (dužnik) | faktura | upiše uplatu na fakturu (Potraživanja); valuta mora biti ista kao na fakturi |
| Plaćen račun dobavljača | Isplata | Partner | dobavljač | ulazni račun | upiše plaćanje računa (Ulazni računi) |
| Kupljen deo, kancelarijski materijal… | Isplata | Trošak | kategorija (npr. Rezervni delovi) | – | trošak na kartici kategorije |
| Trošak za turu (parking, trajekt…) | Isplata | Trošak | kategorija | tura | i trošak ture („Gotovina iz kase“) – ulazi u rezultat ture |
| Podizanje gotovine sa računa | Uplata | Ostalo | Banka | – | – |
| Zamena EUR ↔ RSD | dugme **Konverzija valute** | | Konverzija valute | – | izlaz u jednoj i ulaz u drugoj valuti, sa stvarnim kursom zamene |

**Izmena i brisanje.** Klik na red u tabeli učitava promenu u šablon (naslov „Izmena BT-K0003/2026“) → ispravite → **Sačuvaj izmene**; broj ostaje isti, a sa njom se menja i povezana uplata / plaćanje / obračun / trošak ture. **Brisanje** samo administrator (dugme Obriši u izmeni); broj ostaje preskočen. Stavke nastale kroz kasu u obračunu vozača, troškovima ture, uplatama i plaćanjima su zaključane – menjaju se samo u Kasi. Konverzija se ne menja: administrator je obriše, pa se unese ponovo.

**Pregled kase**: period (podrazumevano ovaj mesec), red „Prenos“ sa stanjem pre perioda, kolone Ulaz RSD, Ulaz EUR, Izlaz RSD, Izlaz EUR, Saldo RSD, Saldo EUR, a na dnu promet i stanje na kraju perioda. Istog dana prvo idu uplate, pa isplate. Filteri: vrsta kartice, kartica, uplate / isplate, pretraga, filter po koloni. Kad je uključen neki od tih filtera, saldo po redovima se ne prikazuje (važi samo za celu kasu). **Štampaj dnevnik kase** (A4 položeno, potpisi Blagajnik i Kontrolisao) i **Izvoz u Excel (CSV)** poštuju filtere.

**Kartice**
- **Pregled kartica**: za izabrani period i vrstu (Vozači, Kupci, Nalogodavci, Dobavljači, Ostali partneri, Troškovi, Prihodi, Ostale kartice) prenos, ulaz, izlaz i saldo u EUR, i saldo po valutama. „I kartice bez prometa“ pokazuje sve. Klik na karticu → sve njene promene.
- **Promene na karticama**: sa izabranom jednom karticom (filter „Kartica“ ili klik u Pregledu) – analitička kartica sa prenosom i saldom po valutama, kao kasa; bez izabrane kartice – sve promene sa filterima (izvor: kasa, ručni nalog, obračun vozača, trošak ture, faktura, uplata, ulazni račun, plaćanje). **Klik na promenu otvara dokument iz kog je nastala.** Štampa kartice vozača i partnera ima mesta za potpis.
- **Bilans uspeha** je od verzije 3.0 poseban meni: **Finansije → Bilans uspeha** (vidi „Bilans uspeha i amortizacija (3.0)“). Izveštaji → Rezultat po mesecima uključuje troškove plaćene iz kase i ručne naloge i daje isti „rezultat pre amortizacije“.
- **Ručni nalog** (kompenzacija, otpis, preknjiženje, početno stanje partnera…): Kartice → **Ručni nalog** → firma, datum, smer (Izlaz = zaduženje, Ulaz = odobrenje), kartica, po potrebi **protivna kartica** (ista promena u suprotnom smeru, npr. zaduženje kupca za štetu → protivna kartica Prihod „Ostali prihodi“), valuta, iznos, opis. Broj: BT-RN0001/2026. Za **vozača** se upisuje u obračun vozača kao „Dodatak“ (ulaz) ili „Zaduženje vozača“ (izlaz).
- U fioci vozača i partnera nova kartica **Kartica** – sve promene i saldo, uz dugme „Otvori u Karticama“.

**Važno – da ne bude duplo**
- Gotovinu vozaču isplaćujte **samo kroz kasu**. Ako se ista isplata unese i kao „Akontacija“ u obračunu, vozač je zadužen dva puta.
- Trošak plaćen iz kase **ne unosite ponovo** kao trošak ture ili ulazni račun – izaberite turu u kasi. Ako za njega postoji i ulazni račun, unesite račun u Ulazne račune, a u kasi izaberite Partner (dobavljač) i vezu sa tim računom.
- Interna faktura BA → BT ne unosi se kao ulazni račun kod BT – trošak primaoca nastaje sam (isto kao do sada u izveštaju Rezultat).
- Ulazni račun ide na karticu kategorije troška **bez PDV-a**, a na karticu dobavljača **sa PDV-om** (PDV je prethodni porez, nije trošak).
- Zaduženje kupca koje treba naplatiti i pratiti u Potraživanjima (opomene, IOS) unosite kao zaduženje u Potraživanjima – ono se samo pojavi i na kartici. Ručni nalog je samo za ispravke na kartici.

## Ulazni računi – kratko

- **Ulazni računi → Novi ulazni račun**: dobavljač, broj, datum, kategorija i iznos bez PDV. Ako je već plaćen, upišite datum uplate (i iznos, ako je delimično).
- **PDV i bruto se popunjavaju sami:** za BA (Slovenija) 22 %, za BT (Srbija) 20 %; po potrebi izaberite 0 % ili drugu stopu. Ukupan iznos = iznos bez PDV + PDV; ručno ga ispravite samo ako se na računu razlikuje zbog zaokruživanja.
- **Valuta i kurs:** za BA se predlaže EUR, za BT RSD (ili valuta dobavljača ako je upisana kod partnera). Kurs se upisuje sam iz **Šifarnici → Valute i kursevi** – tamo ga ažurirajte, a ne na svakom računu.
- Posle čuvanja otvara se kartica **Dokumenti** – učitajte sken ili PDF računa.
- Kasnija plaćanja: kartica **Plaćanja** (delimično) ili grupno dugme **Označi plaćeno**.
- Isti broj računa istog dobavljača ne može se uneti dva puta.
- Filteri: period, status, dobavljač, kategorija, firma, pretraga; prikaz **po dobavljaču** ili **po kategoriji**; **Izvoz u Excel (CSV)**.

## Svakodnevni rad – od ture do naplate

1. **Ture → Nova tura**, redom: firma i status → vozilo, prikolica, vozač(i) → datum polaska i povratka, km na polasku i povratku → relacija i napomena. Firma ture se predlaže po izabranom vozilu. Ako vozilo ili vozač ima istekao rok, tura to prikazuje crveno.
2. U turi, kartica **Nalozi → Novi nalog u ovoj turi**: nalogodavac (plaća, na njega se vodi dug), klijent (na njega glasi faktura), utovar, istovar, teret / VIN.
   **Nalozi uneti bez ture:** Nalozi → status „Bez ture“ → označite naloge (ili „izaberi sve“) → **Dodaj u turu** → izaberite otvorenu turu. Isto iz ture: kartica Nalozi → „Pridruži naloge bez ture“ → označite → „Pridruži izabrane“.
3. U nalogu, odeljak **Stavke i fakture**: opis, količina i cena stavke, a ispod nje fakture koje se izdaju (vidi „Fakturisanje naloga“).
4. U turi: **Troškovi** (gorivo, putarine… – ako je trošak stigao i kao ulazni račun, povežite ga) i **Obračun vozača** (zarada, dnevnice – broj dana se predlaže, bonusi, odbici, akontacije). Kartica **Podaci** ture pokazuje prihod, troškove i rezultat.
   **Dodatak ili zaduženje vozača bez ture** (nagrada, šteta, pozajmica…): Izveštaji → Obračun vozača → **+ Dodatak / zaduženje** (ili isto dugme u obračunskom listu vozača) → vozač, vrsta, datum, iznos bez znaka, opis. „Dodatak“ uvećava, „Zaduženje vozača“ umanjuje iznos za isplatu; mogu se izabrati i ostale vrste (bonus, odbitak, akontacija…). Stavka ulazi u obračunski list i saldo „Za isplatu“ za period u koji pada njen datum, a u izveštaju „Rezultat po mesecima“ kao trošak firme vozača. Ručnu stavku menjate ili brišete klikom na nju u obračunskom listu; stavke iz ture menjaju se u turi.
   **Obračun po km je automatski:** kad tura ima vozača i km na polasku i povratku, u obračunu vozača sam nastaje red „Zarada po pređenom km“ = (km na povratku − km na polasku) × cena po km iz Šifarnika. Promena km ili vozača ga menja. Kad promenite cenu u Šifarnicima, postojeće ture zadržavaju staru cenu – u turi kliknite „Preračunaj po važećoj ceni“ (finansije). Ture sa statusom „Obračunata“ se ne menjaju. Računa se samo prvi vozač.
5. **Nalozi** → status „Za fakturisanje“ → označite naloge → **Fakturiši**. Program pokaže koliko će faktura nastati i upozori na nepotpune podatke; uključite „Jedna faktura po kupcu“ za zbirnu fakturu. Posle izdavanja: **Štampaj sve** → u dijalogu za štampu „Sačuvaj kao PDF“.
6. Fakture se same pojavljuju u **Potraživanjima**, sa dugom na nalogodavcu. Naplata: delimično u kartici „Uplate“ ili grupno dugmetom „Označi plaćeno“. Pogrešna faktura: **Storniraj…** (broj ostaje zauzet, stavke naloga se oslobađaju za novu fakturu).
7. **Izveštaji**: rezultat po mesecima (prihod, ulazni računi, troškovi tura, vozači – pre amortizacije), obračun vozača sa obračunskim listom za štampu. Ture po vozilu ili vozaču: lista Ture → „Po vozilu“ / „Po vozaču“. **Finansije → Bilans uspeha**: rezultat sa amortizacijom za bilo koji period, sa poređenjem.
8. **Izveštaji → Rezervna kopija** (samo administrator): ceo sadržaj baze u jedan Excel fajl. Preporuka: jednom nedeljno.

**Fakture za domaće PDV obveznike u Srbiji** moraju ići kroz SEF – PDF iz programa nije dovoljan. Posle koraka 8 i 9: faktura → **Pošalji u SEF**. Dok SEF nije podešen: unesite fakturu u SEF portalu i upišite SEF broj u polje „Broj u SEF / e-račun sistemu“. PDF je ispravan za inostrane klijente, fizička lica i interne fakture.

## Fakturisanje naloga (2.5)

**Nalog je jedan ekran.** Redom: nalogodavac i kupac → utovar i istovar (datumi jedan pored drugog, pa mesta) → tura i napomena → **Stavke i fakture**. Sve se čuva jednim klikom na „Sačuvaj“. Kartice „Fakture“ (izdate fakture) i „Dokumenti“ ostaju.

**Vrste faktura i brojevi**

| Vrsta | Ko izdaje | Valuta | Broj | Napomena |
|---|---|---|---|---|
| RSD faktura | podrazumevano BT | uvek RSD | BT-FAK-0001/2026 | domaćem kupcu sa PIB-om ide u SEF |
| EUR faktura | podrazumevano BA | uvek EUR | BA-FAK-0001/2026 | isti niz kao interna faktura BA |
| INTERNA faktura | uvek BA | uvek EUR | BA-FAK-0002/2026 | isti niz kao EUR faktura BA |
| GOTOVINSKA faktura | uvek BA | izbor (obično EUR) | GOT-FAK-0001/2026 | ne ide u SEF, ne šalje se e-poštom; dug nalogodavca dok se ne označi plaćenom |
| Zaduženje (početno stanje) | izbor | izbor | ZAD-0001/2026 | evidencija starog duga, nije nova faktura |

- **Vrstu fakture birate vi** (polje je istaknuto dok je ne izaberete). Firma se predlaže po državi kupca i može se promeniti. Kad izaberete internu ili gotovinsku, firma se sama postavi na BA i zaključa se. RSD i EUR faktura same određuju valutu (polje je zaključano).
- Brojač kreće od 0001 svake godine, zato godina ostaje u broju. Fakture izdate pre verzije 2.5 zadržavaju svoje brojeve (F-0001/2026, INT-0001/2026); nove serije počinju od 0001.
- Storno ne oslobađa broj. Administrator može da obriše **poslednju** fakturu u seriji (Potraživanja → faktura → Obriši…) – tada se njen broj ponovo koristi.

**Uz svaku stavku definišete koje se fakture izdaju** – jedan red po fakturi: firma, vrsta, kupac (unapred je izabran kupac sa naloga – vidi se njegov naziv; za internu naša druga firma, npr. BALKAN TRANSPORT d.o.o.), valuta, kurs, **količina**, cena po jedinici, PDV. **Iznos = količina × cena.** Opis i teret / VIN prelaze sa stavke na fakturu.
- **Količina** se predlaže sa stavke i može se promeniti za svaku fakturu posebno (npr. 5 vozila na stavci, a fakturiše se 3). Ručno upisana količina se više ne menja kad promenite količinu stavke. Interna prati količinu svoje RSD fakture.
- **Nova stavka:** opis „Transport vozila na relaciji Bar – Subotica“ (iz mesta utovara i istovara naloga; dok ga ne promenite, prati izmene mesta) i jedan red fakture u kome birate vrstu.
- Kad izaberete **RSD fakturu firme BT**, sama se dodaje i **interna BA → BT**: dinarska cena / kurs − 50 EUR po jedinici (red možete obrisati). Kad promenite cenu stavke ili kurs, cene se preračunavaju; ručno upisana cena ostaje.
- **„+ Dodaj fakturu“**: ako stavka ima RSD fakturu BT bez interne, dodaje internu; inače dodaje novi red u kome birate vrstu.
- **PDV se predlaže:** RSD faktura – **Bez PDV / oslobođeno**; EUR i gotovinska – kupac iz iste države kao firma: opšta stopa (BA 22 %), iz druge države: 0 %; interna – 0 %. Osnov oslobođenja upisuje knjigovođa (korak 8). Proverite pre čuvanja.
- Primer: stavka „Prevoz vozila“ 5 × 500 EUR, fakturiše se 3 vozila → BT RSD faktura 3 × 59.000 RSD (kurs 118) = 177.000 RSD + interna BA 3 × 450 EUR = 1.350 EUR; stavka „Parking“ 1 × 100 EUR → gotovinska BA 100 EUR. Prihod naloga 1.600 EUR.

**Fakturiši.** U listi naloga označite naloge → **Fakturiši** (ili u nalogu dugme „Fakturiši“). Program izdaje fakture tačno kako su definisane: jedna faktura po firmi, vrsti, kupcu, nalogodavcu i valuti (opciono jedna faktura po kupcu za više naloga). Pre izdavanja vidite pregled; može se upisati datum, datum prometa i kurs za dinarske fakture.
- **Dospeće** = datum fakture + rok plaćanja **nalogodavca** (Partneri → Rok plaćanja).
- Izdata faktura zaključava svoje redove (i količinu) i stavku; **storno** ih oslobađa (nalog ponovo čeka fakturisanje), a storno RSD fakture povlači i njenu internu.
- **Jezik štampe:** EUR i interna faktura BA – **slovenački / engleski** (naslov „RAČUN / INVOICE“, DDV); RSD i gotovinska – srpski, a za kupca iz druge države srpski / engleski. Interna se štampa kao obična faktura – na dokumentu nema reči „interna“.
- Status u listi naloga: „za fakturisanje“, „delimično“, „fakturisano“ i „fakture nisu definisane“ (filter „Fakture nisu definisane“).

**Prihod naloga i ture** = izdate fakture kupcima (bez internih, preračunate u EUR) + još neizdate definisane fakture. U izveštaju za jednu firmu interna je prihod firme koja je izdaje i trošak firme koja je prima.

## Novo u 2.6 – štampa

- **Štampa naloga:** u nalogu dugme „Štampaj nalog“; grupno: Nalozi → označite → „Štampaj naloge“, ili u turi kartica Nalozi → „Štampaj naloge ture“. Na nalogu su nalogodavac, kupac, utovar i istovar, tura, vozilo, prikolica, vozač, stavke sa teretom / VIN i mesta za potpise. Cene su skrivene; u prozoru za štampu uključite „Prikaži cene“ kad su potrebne (npr. potvrda nalogodavcu).
- **Grupna štampa faktura:** Potraživanja → označite fakture (sada se mogu označiti i plaćene) → **Štampaj** (štampač ili „Sačuvaj kao PDF“) ili **Preuzmi PDF** (jedan PDF fajl sa svim izabranim fakturama). Zaduženja (početna stanja) se preskaču. Iste dve komande postoje u nalogu, kartica „Fakture“.
- PDF se pravi u pregledaču i za veći broj faktura traje nekoliko sekundi po fakturi – za 50 i više faktura bolje je „Štampaj → Sačuvaj kao PDF“.

## Novo u 2.5 – filteri po kolonama i grupna izmena

- **Filter po koloni, kao u Excelu, na svim listama** (Vozila, Vozači, Partneri, Ture, Nalozi, Potraživanja, Ulazni računi, Rokovi i alarmi). Kliknite ikonicu pored naziva kolone → izaberite vrednosti → „Primeni“. **Lista nudi samo ono što je stvarno uneto**, sa brojem zapisa (npr. Vozila → Tip: Autotransporter 2, Prikolica 1, Tegljač 2). Prazne ćelije su „(prazno)“.
- Filteri se kombinuju: lista u jednoj koloni pokazuje samo vrednosti koje preostaju posle ostalih filtera. Aktivni filteri se vide iznad tabele – „×“ uklanja jedan, „Poništi filtere“ sve. Izvoz u CSV i zbirovi poštuju filtere.
- Kolone sa iznosima nemaju filter (koristite period, status i pretragu). Radi lakšeg filtriranja razdvojene su kolone Marka / Model (vozila) i Mesto / Država (partneri), a partneri imaju kolonu „Oznaka“ (dobavljač, naša firma).
- **Grupna izmena** (nepromenjeno iz 2.4): označite redove → **Grupna izmena** → podatak i nova vrednost → „Primeni“. Radi i nad filtriranim redovima (npr. filter Tip = Prikolica → izaberi sve → grupna izmena).

**Uvoz iz Excela:** šablon je isti kao u 2.3 i 2.4. Uvezenim nalozima koji nisu označeni kao „fakturisano u starom programu“ program uz stavke predlaže fakture po novim vrstama – proverite ih pre komande „Fakturiši“.

## Novo u 2.2 – kratko

- **Relacija ture** se popunjava sama iz naloga na turi: mesta utovara – mesta istovara, redom utovara (npr. „Graz, Beč – Ljubljana, Kraljevo“). Dok tura nema naloge, relaciju upisujete ručno.
- **Teret / VIN** se unosi uz svaku stavku prihoda i štampa ispod te stavke na fakturi. Teret upisan ranije u osnovnim podacima naloga i dalje se štampa za stavke bez sopstvenog tereta.
- **Evri se nikad ne preračunavaju kursom.** Kada je valuta EUR, kurs je uvek 1 i polje je zaključano – i u programu i u bazi. To je bio uzrok pogrešnih iznosa (400 € prikazano kao 3,42 €): uz stavku u evrima ostao je upisan dinarski kurs.
- **PDV po državi firme:** Šifarnici → PDV stope imaju kolonu **Država** (RS, SI ili prazno = obe). Za BA se nude samo slovenačke stope, za BT samo srpske. Dodata je stopa **Brez DDV / oproščeno (Slovenija)** – njen tekst za fakturu upišite u kolonu „Tekst na fakturi“. Tekst o PDV-u se pamti na fakturi pri izdavanju.
- **Brisanje (samo administrator):** faktura i zaduženje (dugme „Obriši…“, uz upis broja za potvrdu), ulazni račun zajedno sa plaćanjima, opomena i IOS. Ako se obriše poslednja faktura u seriji, njen broj se ponovo koristi; inače u numeraciji ostaje rupa – za fakturu koju je kupac već dobio koristite storno.
- **Izveštaji → Pregled poslovanja:** pokazatelji (prihod, rezultat i marža, potraživanja i obaveze sa dospelim delom, ture i km, prihod po km) i grafikoni: prihod, troškovi i rezultat po mesecima, starost potraživanja, najveći nalogodavci, troškovi po kategorijama, rezultat po vozilu, prihod po vozaču. Grafikon je dodat i u „Rezultat po mesecima“ i „Obračun vozača“.

## Uvoz iz Excela (prelazak sa starih evidencija)

1. Otvorite `sablon_uvoz.xlsx`. List **Uputstvo** opisuje svaku kolonu; red 2 na svakom listu je **primer** i ne uvozi se.
2. Popunite listove koje imate (prazni se preskaču):
   - **Vozila** i **Vozači** – sa datumima isteka; svaki datum postaje rok sa alarmom.
   - **Partneri** – nije obavezno; partneri iz naloga i ulaznih računa prave se sami (naziv i PIB).
   - **Ture** – „Oznaka ture“ je broj iz starog programa; program daje novi broj, a stari čuva (polje „Broj iz starog programa“).
   - **Nalozi** – jedan red = jedna stavka prihoda; više redova sa istom „Oznakom naloga“ = jedan nalog sa više stavki. „Oznaka ture“ povezuje nalog sa turom.
   - **Ulazni računi** – ukupan iznos se računa sam ako je prazan; „Plaćeno“ upisuje plaćanje.
3. Program → **Administracija → Uvoz iz Excela** → izaberite fajl. Program proverava sve redove i pokazuje šta će biti uvezeno, šta već postoji i koji redovi imaju grešku (sa brojem reda i razlogom). **Ništa se ne upisuje pre klika na „Uvezi“.**
4. **Uvezi.** Redovi sa greškom se preskaču; ispravite ih u Excelu i uvezite isti fajl ponovo – sve što je već uvezeno se preskače, pa nema duplikata.
5. Posle uvoza dopunite podatke u programu (adrese i kontakti partnera, dokumenti vozila…).

Preporuka: prvo uvezite mali deo (npr. 5 vozila i 10 naloga), proverite rezultat, pa tek onda ceo fajl.

## Nove mogućnosti u 2.1 – kratko

- **Ručna faktura:** Potraživanja → **Nova ručna faktura**. Za usluge koje nisu prevoz po nalogu (zakup, prefakturisanje, servis…). Kupac, tip, valuta, stavke sa PDV-om; broj ide u istu seriju kao ostale fakture tog tipa. Posle izdavanja otvara se faktura – štampa, e-pošta, SEF kao i za ostale.
- **Elektronsko slanje** (u fakturi, deo „Elektronsko slanje“):
  - **Pošalji e-poštom** – PDF u prilogu; adrese se predlažu iz „E-mail za fakture“ i kontakata za naplatu. Za fakture BA uz PDF ide i e-račun (XML).
  - **Pošalji u SEF / Osveži status iz SEF-a** – samo BT, domaći kupac sa PIB-om, faktura u RSD.
  - **Preuzmi UBL za SEF** (BT) ili **Preuzmi e-račun (UBL / Peppol)** (BA) – XML za ručno slanje ili za posrednika.
- **Opomene i IOS** (meni Finansije):
  - **Opomene** – dužnici sa dospelim neplaćenim fakturama i zaduženjima. Označite → **Napravi opomene**. Nivo se predlaže sam: podsetnik → opomena → opomena pred utuženje (ako je prethodna poslata u poslednjih 60 dana).
  - **IOS** – izaberite firmu i **stanje na dan** (npr. 31.12. za godišnje usaglašavanje). Obuhvata naše fakture i ulazne račune tog partnera, sa delom za odgovor („potvrđujemo / osporavamo“).
  - Svaki dokument dobija broj (OP-0001/2026, IOS-0001/2026), čuva se u „Poslati dokumenti“ i može se ponovo odštampati ili poslati e-poštom.

## Korak 7 – Kontrola rada (15 min, pre prvih pravih faktura)

- [ ] Prijava radi, u meniju vidite svoje ime i ulogu „Administrator“.
- [ ] Dodajte probno vozilo i rok sa datumom od juče → na „Rokovi i alarmi“ se pojavljuje crveno, a u meniju crveni brojač.
- [ ] Učitajte jedan PDF u „Dokumenti“ → dugme **Otvori** ga prikazuje.
- [ ] Prijavite se kao dispečer → ne vidi Šifarnike, Korisnike ni Finansije, vozila može samo da pregleda.
- [ ] Korak 2d → rezultat **PRAVA SPREMNA**, pravila_prava = 21. Korisnici → dispečer → **Vozila – Unos i izmena** → Sačuvaj → dispečer osveži stranicu → ima dugme **Novo vozilo** i u vozilu **Dodaj rok**; probno vozilo sačuva bez poruke „Nemate pravo“. Zatim **Vrati na prava uloge** → Sačuvaj.
- [ ] Meni: klik na **Finansije** zatvara i otvara grupu; posle osvežavanja stranice grupa ostaje kako ste je ostavili. Link **FlowCore** otvara FlowCore u novoj kartici.
- [ ] **Administracija → Linkovi ka aplikacijama** → FlowCore: promenite boju → **Sačuvaj** → ikonica u meniju je u novoj boji; skinite **Aktivan** → **Sačuvaj** → FlowCore nestaje iz menija i ostaje bled u listi; vratite **Aktivan** → **Sačuvaj**.
- [ ] Probna tura sa jednim nalogom i stavkom → **Nalozi → Fakturiši** → proverite broj (BT-FAK-… ili BA-FAK-…) i PDF: podaci naše firme, kupac, PDV tekst, iznos.
- [ ] Tu probnu fakturu **stornirajte** (Potraživanja → faktura → Storniraj…) i proverite da je nalog ponovo „za fakturisanje“.
- [ ] **Pre prve prave fakture** administrator obriše probne fakture (Potraživanja → faktura → Obriši…, od poslednje ka prvoj) – tako prava numeracija kreće od 0001.
- [ ] Vozila → ikonica pored „Tip“ → nude se samo tipovi vaših vozila; izaberite jedan → u tabeli ostaju samo ta vozila.
- [ ] Probna EUR faktura BA → štampa je na slovenačkom i engleskom („RAČUN / INVOICE“, DDV). Probna RSD faktura BT → PDV „Bez PDV / oslobođeno“ i tekst osnova sa knjigovođom (korak 8).
- [ ] Šifarnici → Pravila i podešavanja → VOZAC_KM_CENA (npr. 0,12) → probna tura sa vozačem i km → kartica Obračun vozača ima red „Zarada po pređenom km“.
- [ ] Nalog → „Štampaj nalog“; Potraživanja → označite 2 fakture → „Preuzmi PDF“ → otvara se jedan PDF sa obe fakture.
- [ ] **Izveštaji → Rezervna kopija** → otvara se Excel fajl sa listovima po tabelama.
- [ ] Probna **ručna faktura** → u fakturi **Pošalji e-poštom** → **Preuzmi prilog** → PDF se otvara, slova č ć š ž đ su ispravna.
- [ ] **Opomene i IOS → IOS** za jednog partnera → **Štampaj sve** → proverite iznose sa knjigovodstvom.
- [ ] Novi ulazni račun za BA: PDV 22 %, EUR; za BT: PDV 20 %, RSD i kurs iz Šifarnika; bruto se računa sam.
- [ ] **Kasa:** početno stanje 1.000 EUR (Ostalo → Početno stanje) → stanje EUR 1.000,00. Isplata 2.000 EUR → crvena poruka „Nema dovoljno novca“ i Sačuvaj zaključan.
- [ ] Kasa → isplata vozaču 300 EUR → Izveštaji → Obračun vozača → obračunski list ima red „Isplata iz kase −300“; u fioci vozača kartica **Kartica** pokazuje isti saldo.
- [ ] Kasa → uplata kupca sa vezom na probnu fakturu → u Potraživanjima faktura je delimično / potpuno plaćena; uplata je zaključana („menja se u Kasi“).
- [ ] Klik na red u kasi → izmena iznosa → broj ostaje isti. **Štampaj nalog** → dva primerka, iznos slovima.
- [ ] Kartice → Pregled → Vrsta „Kupci“ → nema dobavljača; klik na kupca → promene sa prenosom i saldom; klik na promenu otvara fakturu ili kasu.
- [ ] **Finansije → Bilans uspeha** (ova godina, sve firme) → red „Rezultat pre amortizacije“ je isti kao Izveštaji → Rezultat po mesecima, red Ukupno.
- [ ] Korak 2b → rezultat **DOPUNA SPREMNA**, amortizacione_grupe = 3.
- [ ] Probno vozilo → **Vrednost i amortizacija**: 120.000 EUR, datum nabavke 15.01. ove godine, grupa „Kamioni, tegljači i autotransporteri“ (15 %) → mesečna amortizacija **1.500,00 €**, amortizacija počinje od februara.
- [ ] Bilans uspeha → kartica **Amortizacija vozila** → probno vozilo ima isti iznos „U periodu“ kao red amortizacije u bilansu.
- [ ] Bilans uspeha → klik na red „Gorivo“ (ili drugu kategoriju) → spisak dokumenata; klik na dokument ga otvara.
- [ ] Poređenje „Isti period prošle godine“ → pojavljuju se kolone Uporedno, Razlika EUR i Razlika %.
- [ ] Prijava kao dispečer → nema Bilansa u meniju; u vozilu nema kartice „Vrednost i amortizacija“.
- [ ] Pre pravog rada obrišite probnu vrednost vozila (dugme **Obriši vrednost**) i probno vozilo.
- [ ] Prijava kao dispečer → nema Kase ni Kartica u meniju.
- [ ] **Pre pravog rada** administrator obriše probne promene u kasi (od poslednje ka prvoj), pa se unese pravo početno stanje.

## Korak 8 – PDV podaci za elektronske fakture (knjigovođa, 15 min)

SEF i e-račun zahtevaju za svaku PDV stopu **kategoriju**, a za stope od 0 % i **šifru osnova** oslobođenja. Program ih ne izmišlja – bez njih ne dozvoljava slanje.

1. **Šifarnici → PDV stope.** Kolone „Kategorija“ i „Šifra osnova (SEF / VATEX)“.
2. Stope 20 %, 10 %, 22 %, 9,5 % i 5 % već imaju kategoriju **S** – ne dirati.
3. Za svaku vrstu 0 % napravite **posebnu stavku** (dugme „Dodaj“), jer različiti poslovi imaju različit osnov. Primeri koje knjigovođa proverava i dopunjuje:

| Kod (primer) | Naziv | Stopa | Tekst na fakturi | Država | Kategorija | Šifra osnova |
|---|---|---|---|---|---|---|
| `0_RS_IZVOZ` | Oslobođeno – izvoz usluge (RS) | 0 | tačan član Zakona o PDV | RS | Z | šifra sa liste SEF-a (oblik PDV-RS-…) |
| `0_SI_AE` | Obrnuta davčna obveznost (SI) | 0 | „Obrnuta davčna obveznost …“ | SI | AE | VATEX-EU-AE |
| `0_SI_IZVOZ` | Izvoz izvan EU (SI) | 0 | tekst po zakonu | SI | G | VATEX-EU-G |

Kolona **Država** određuje za koju firmu se stopa nudi i čiji se tekst štampa. Postojeća stopa „Bez PDV / oslobođeno“ (kod 0) označena je kao RS, a nova „Brez DDV / oproščeno (Slovenija)“ (kod 0_SI) kao SI.

Spisak važećih SEF šifara knjigovođa ima u SEF portalu. Stavku „Bez PDV / oslobođeno“ (kod 0) posle toga isključite, da se ne bi birala greškom.

## Korak 9 – Servisna funkcija: SEF i e-pošta (30–45 min, jednom)

Ključevi za SEF i e-poštu ne smeju biti u `index.html`, jer je taj fajl javan. Zato ih čuva mala funkcija u Supabase-u, a program je samo poziva.

**9.1 Postavljanje funkcije**
1. Supabase → **Edge Functions** → **Deploy a new function** → **Via Editor**.
2. Ime funkcije: `tms-servis` (tačno tako).
3. Obrišite primer koda u editoru. Otvorite `tms-servis/index.ts` u Notepad-u → **Ctrl+A, Ctrl+C** → nalepite u editor → **Deploy function**.
4. U podešavanjima funkcije (**Details**) isključite **Verify JWT** / „Enforce JWT verification“ → **Save**. Funkcija sama proverava prijavu i ulogu (samo Administrator i Finansije).

**9.2 Ključevi projekta** – Supabase → **Edge Functions → Secrets → Add new secret**:

| Ime | Vrednost |
|---|---|
| `TMS_SECRET_KEY` | **Settings → API Keys → Secret keys** – kopirajte secret key (`sb_secret_…`; ako ga nema, „Create new secret key“) |
| `TMS_PUBLIC_KEY` | isti Publishable key kao u `index.html` |
| `SEF_OKRUZENJE` | `demo` (dok probate) |

**9.3 SEF (samo BT)**
1. Prijavite se na **demoefaktura.mfin.gov.rs** (probni SEF) kao BT → **Podešavanja → Upravljanje API** → generišite API ključ.
2. Secrets → `SEF_API_KEY_BT` = taj ključ. (Za drugu firmu u SEF-u: `SEF_API_KEY_<KOD FIRME>`.)
3. Program → **Naše firme → BT** → uključite **Šalje fakture u SEF**; proverite PIB (9 cifara), matični broj, adresu i tekući račun.
4. **Proba na DEMO-u:** domaća faktura u RSD kupcu sa PIB-om → faktura → **Pošalji u SEF** (program upozorava da je DEMO) → u demoefaktura portalu proverite fakturu → u programu **Osveži status iz SEF-a**.
5. **Tek posle uspešnih proba:** u produkcionom SEF-u (**efaktura.mfin.gov.rs**) generišite pravi ključ, zamenite `SEF_API_KEY_BT` i postavite `SEF_OKRUZENJE` = `prod`.

Napomene: iz programa se šalju samo fakture u RSD; domaću fakturu u stranoj valuti unesite ručno u SEF portalu. Storno ili otkazivanje fakture poslate u SEF radite i u SEF portalu – program na to upozorava.

**9.4 E-pošta (servis Resend)**
1. Napravite nalog na **resend.com** → **Domains → Add domain** (npr. `balkantransport.rs`, pa posebno `balkanavto.si`).
2. Resend prikazuje DNS zapise (SPF / DKIM). Upišite ih kod registra domena (ili ih prosledite osobi koja vodi domen) → u Resend-u **Verify** (potvrda može trajati do nekoliko sati).
3. Resend → **API Keys → Create API key** → Secrets → `RESEND_API_KEY`.
4. Program → **Naše firme** → za svaku firmu: **E-pošta pošiljaoca** (adresa na potvrđenom domenu, npr. `fakture@balkantransport.rs`) i po želji **Skrivena kopija** (npr. knjigovodstvo). Odgovori kupaca stižu na opštu e-poštu firme.
5. Proba: faktura → **Pošalji e-poštom** na svoju adresu.

Pre potvrde domena slanje neće raditi; do tada dugme u dijalogu otvara vaš program za poštu, a PDF priložite ručno („Preuzmi prilog“).

**9.5 Slovenija – e-računi od 1.1.2028**
Program za BA pravi e-račun u evropskom formatu (UBL / Peppol BIS 3.0) – dugme **Preuzmi e-račun** i XML prilog uz e-poštu. Od 2028. račun slovenačkim firmama ne sme da ide samo e-poštom, već preko ovlašćenog posrednika (ponudnik e-poti) ili Peppol mreže. Do kraja 2027. izaberite posrednika; XML iz programa je ulaz za njega.

## Rešavanje problema

| Šta vidite | Uzrok | Rešenje |
|---|---|---|
| Program deluje sporo | Spor internet, mnogo podataka u nekoj listi ili spor pregled u bazi | SQL Editor → pokrenite `00_DIJAGNOSTIKA_BRZINE.sql` (samo čita) i pošaljite tabelu rezultata, uz naziv strane i okvirno vreme u sekundama |
| Ekran „Povezivanje sa bazom“ | U `index.html` nisu upisani URL i ključ | Korak 5.3–5.4 |
| „Reversi još nisu uključeni“ ili „Baza nije dopunjena za reverse“ | Nije pokrenut `03_BAZA_TMS_REVERSI.sql` | Korak 2c |
| „U međuvremenu je sačuvan novi revers …“ | Drugi korisnik je sačuvao revers za isto vozilo ili vozača | Zatvorite i ponovo otvorite karticu „Revers“ i izmenu unesite u novi revers |
| „Datum reversa ne može biti pre datuma važećeg reversa“ | Unosite stariji papirni revers posle novijeg | Upišite datum važećeg reversa ili kasniji; stari papir skenirajte u karticu Dokumenti |
| „Stavka … je zadužena u reversima“ pri brisanju | Stavka je korišćena | Isključite je (Aktivna) – ne nudi se u novim reversima |
| „Vozilo ili vozač ima sačuvane reverse…“ | Brisanje vozila ili vozača koji ima reverse | Isključite ga (U upotrebi / Aktivan) |
| U reversu nema stavki ili neke nedostaju | Stavke nisu definisane, isključene su ili ne važe za taj tip vozila | Reversi → Administracija reversa |
| Štampa reversa se ne otvara | Pregledač blokira iskačuće prozore | Dozvolite iskačuće prozore za adresu programa i pokušajte ponovo |
| Izveštaj se štampa uspravno i tabela izlazi van strane | Pregledač ne prihvata zadatu orijentaciju (npr. Safari) | U dijalogu za štampu izaberite **Položeno / Landscape**; skaliranje „Podrazumevano / 100 %“ |
| „Pogrešan e-mail ili lozinka“ | Pogrešna lozinka ili korisnik nije potvrđen | U Supabase-u obrišite korisnika i dodajte ponovo sa **Auto Confirm User** |
| „Nalog … nema dodeljenu ulogu“ | Admin još nije dodelio ulogu | Admin: **Korisnici** → klik na korisnika → uloga → **Sačuvaj** |
| „Baza nije dopunjena za pojedinačna prava“ ili „Pojedinačna prava još nisu uključena…“ | Nije pokrenut `04_BAZA_TMS_PRAVA.sql` | Korak 2d. Do tada se čuvaju samo ime, uloga i status (kliknite **Vrati na prava uloge**) |
| Korisnik ne vidi dodato pravo | Program još ima stara prava | Korisnik osveži stranicu (F5) ili se odjavi i ponovo prijavi |
| „Nemate pravo za ovu radnju“ iako je pravo dodato | Dopuna 04 nije pokrenuta ili je posle nje ponovo pokrenuta 01/02/03 | Pokrenite `04_BAZA_TMS_PRAVA.sql` (korak 2d) |
| Kvačica je siva i ne može da se označi | To pravo daje samo druga uloga (npr. Kasa – Finansije) ili prvo treba „Vidi“ | Zadržite pokazivač na polju – piše razlog; po potrebi promenite ulogu |
| U meniju se ne vidi stavka koja postoji | Grupa je zatvorena | Kliknite na naslov grupe (npr. Finansije) |
| Link ka aplikaciji ne postoji ili ne radi | Link je isključen ili adresa ne počinje sa `https://` | **Administracija → Linkovi ka aplikacijama** – uključite **Aktivan** ili ispravite adresu |
| U meniju nema nijednog linka (posle prelaska na 3.2.1) | Lista linkova je prazna (04 nije pokrenuta ili su linkovi obrisani) | **Administracija → Linkovi ka aplikacijama → Dodaj početne linkove** |
| „Sačuvaj“ i „Obriši“ ne postoje na strani linkova | Nemate pravo izmene (brisanje: samo Administrator) | Administrator dodaje pravo „Šifarnici i linkovi ka aplikacijama – Unos i izmena“ |
| „Profil nije pronađen“ | SQL nije pokrenut ili je korisnik napravljen u drugom projektu | Ponovite korak 2 u ISTOM projektu |
| „Nemate pravo za ovu radnju“ | Uloga nema tu dozvolu | Proverite tabelu uloga u koraku 6.3 |
| Dokument se ne učitava | Nema pravila za skladište | Korak 3b |
| „Ovaj dobavljač već ima unet račun sa tim brojem“ | Račun je već evidentiran | Potražite ga u Ulaznim računima (status „Sve“, period „Ceo period“) |
| „Za ovog dužnika već postoji zaduženje po dokumentu …“ | Početno stanje je već uneto | Potražite ga u Potraživanjima |
| Program se ne učitava, baza „Paused“ | Free projekat pauziran posle 7 dana | Supabase → projekat → **Restore project**; trajno: Pro plan |
| Korisnik zaboravio lozinku | Ugrađeni e-mail Supabase-a šalje poruke samo članovima tima | Admin obriše korisnika i doda ga ponovo, pa mu ponovo dodeli ulogu |
| „Servisna funkcija nije postavljena ili nije dostupna“ | Funkcija ne postoji ili se ne zove `tms-servis` | Korak 9.1 |
| „Sesija nije važeća“ pri slanju | Uključena je provera JWT na funkciji ili je tajna `TMS_PUBLIC_KEY` pogrešna | Korak 9.1 tačka 4 i 9.2 |
| „Servisna funkcija nije podešena: nedostaje TMS_SECRET_KEY“ | Nije upisan secret key | Korak 9.2 |
| „Za firmu BT nije upisan SEF API ključ“ | Nema tajne `SEF_API_KEY_BT` | Korak 9.3 |
| „SEF ne prihvata API ključ“ | Ključ je iz drugog okruženja (demo/prod) ili je istekao | Uskladite `SEF_OKRUZENJE` i ključ |
| „SEF: …“ sa opisom polja | SEF je odbio fakturu (npr. kupac nije u SEF-u, nedostaje podatak) | Ispravite navedeni podatak; isti dokument se može poslati ponovo bez duplikata |
| „PDV stopa … nema kategoriju ili šifru osnova“ | Nije popunjen korak 8 | Šifarnici → PDV stope |
| „E-pošta nije poslata: … domain …“ | Domen u Resend-u nije potvrđen ili adresa pošiljaoca nije na tom domenu | Korak 9.4 |
| PDF se ne pravi | Nema interneta za učitavanje biblioteke | Proverite vezu i pokušajte ponovo |
| Kurs je zaključan na 1 | Valuta je EUR – evri se ne preračunavaju | Tako je ispravno; za drugu valutu izaberite valutu, kurs se upisuje iz Šifarnika |
| Na fakturi BA nema teksta o oslobođenju od PDV-a | Stopa 0_SI nema „Tekst na fakturi“ | Šifarnici → PDV stope → 0_SI → upišite tekst |
| Grafikoni se ne prikazuju | Nema interneta za učitavanje biblioteke | Proverite vezu; tabele i pokazatelji rade i bez grafikona |
| Uvoz: „kolona … nije prepoznata“ | Promenjen naziv kolone u šablonu | Vratite naziv kao u šablonu ili koristite novi šablon |
| Uvoz: „nepoznata vrednost … (vidi list Šifre)“ | Vrednost ne postoji u Šifarnicima programa | Ispravite u Excelu ili dodajte vrednost u Šifarnike, pa uvezite ponovo |
| Kasa ili Kartice: „relation … kasa does not exist“ / „v_kartice_stavke“ | Program je postavljen, a baza nije nadograđena na 1.9 | Korak 2 – pokrenite `01_BAZA_TMS.sql` |
| „Amortizacija još nije uključena: baza nije dopunjena…“ (Bilans uspeha, vozilo) | Nije pokrenut `02_BAZA_TMS_AMORTIZACIJA.sql` | Korak 2b |
| „Baza nije dopunjena za amortizaciju…“ pri čuvanju vrednosti vozila | Isto | Korak 2b |
| „Amortizacija se ne računa za vozila sa nepotpunim podacima: …“ | Vozilu nedostaje grupa ili stopa, kurs ili datum nabavke, ili je grupa obrisana | Vozila → vozilo → Vrednost i amortizacija → dopunite |
| „Proverite vrednost vozila: …“ | Preostala vrednost nije manja od nabavne, datum prodaje je pre nabavke ili stopa veća od 100 % | Ispravite polje i sačuvajte |
| „Stavka „…“ se koristi (Vozila – amortizacija n)“ | Brisanje amortizacione grupe koju koristi vozilo | Isključite grupu (Aktivno) ili vozilima prvo promenite grupu |
| Nema „Bilansa uspeha“ u Karticama | Od 3.0 je poseban meni | Finansije → Bilans uspeha |
| Bilans uspeha i Rezultat po mesecima se razlikuju | Bilans oduzima i amortizaciju vozila | Uporedite red „Rezultat pre amortizacije“ – on je isti |
| Amortizacija za tekuću godinu je manja od godišnje | Računa se najkasnije do danas | Tako je ispravno; plan po godinama je u vozilu |
| Posle promene stope promenili su se i prošli meseci | Stopa važi za ceo vek vozila | Za jedno vozilo koristite „Posebnu stopu“; posle zaključenja godine stope ne menjajte |
| „Poređenje“ je sivo | Izabran je prikaz „Po mesecima“ ili „Ceo period“ | Izaberite „Ukupno za period“ i period sa početnim datumom |
| „Kasa BT ne može u minus: posle ove promene stanje na dan … bilo bi …“ | Isplata (ili brisanje uplate, ili izmena datuma) bi tog dana spustila kasu ispod nule | Proverite datum; ako je novac zaista ušao, prvo unesite uplatu sa tačnim datumom |
| „Ova stavka je nastala kroz kasu (BT-K…) i menja se ili briše samo u Kasi“ | Pokušaj izmene uplate, plaćanja, isplate vozaču ili troška ture koji je unet kroz kasu | Kasa → klik na tu promenu → izmena (ili brisanje – administrator) |
| „Isplate i uplate vozača gotovinom unose se u Kasi“ | Ručno izabrana vrsta „Isplata iz kase“ u obračunu | Unesite isplatu u Kasi, kartica Vozač |
| „Faktura … je u RSD, a promena u kasi u EUR“ | Valuta naplate se razlikuje od valute fakture | Izaberite istu valutu; ako je kupac platio u drugoj valuti, unesite uplatu bez veze i dogovorite se sa knjigovođom |
| „Iznos … je veći od preostalog duga po fakturi“ | Naplata kroz kasu veća od duga | Upišite preostali iznos; višak unesite kao posebnu uplatu partnera bez veze (avans) |
| „Promene u kasi briše samo administrator“ | Finansije pokušavaju brisanje | Pogrešan unos ispravite izmenom (klik na red) |
| „Konverzija valute (…) se ne menja“ | Pokušaj izmene konverzije | Administrator je obriše (oba dela), pa se unese ponovo |
| U Veza nema fakture | Faktura je u drugoj valuti, već plaćena ili se dug vodi na drugog partnera (nalogodavca) | Izaberite valutu fakture i partnera koji je dužnik |
| Partner se ne vidi među „Kupcima“ na Karticama | Partner nema ulogu Kupac | Partneri → partner → označite ulogu (ili grupna izmena) |
| „Izaberite bar jednu stavku: „Uloga partnera““ | Novi partner bez uloge | Označite bar jednu ulogu |
| Uz RSD fakturu se ne dodaje interna | Faktura nije BT + RSD faktura, interna već postoji, ili nedostaju podešavanja | Šifarnici → Pravila i podešavanja: kodovi BT i BA i umanjenje; ili „+ Dodaj fakturu“ → vrsta INTERNA |
| „Vrstu „…“ uvek izdaje firma BA“ | Interna ili gotovinska je postavljena na drugu firmu | Izaberite vrstu ponovo (firma se sama postavlja); pravilo menjate u Šifarnici → Pravila i podešavanja |
| „Stavka „…“ se koristi (Vozila 2…)“ pri brisanju iz šifarnika | Stavka je upisana u postojećim podacima | Isključite je (Aktivno) – više se ne nudi, a stari podaci ostaju ispravni |
| „Stavku „…“ program koristi u svom radu…“ | Podešavanje ili osnovna stavka (npr. EUR, RSD faktura) | Takva stavka se ne briše; možete je preimenovati ili isključiti |
| U obračunu vozača nema reda po km | Cena po km je 0, tura nema vozača ili nema km na polasku i povratku, ili je tura „Obračunata“ | Šifarnici → Pravila i podešavanja → VOZAC_KM_CENA; u turi upišite vozača i km i sačuvajte |
| „Cena po km nije upisana…“ | Kliknuto „Preračunaj“ bez cene u Šifarniku | Upišite VOZAC_KM_CENA |
| Štampa se ne otvara | Pregledač blokira novi prozor | Dozvolite iskačuće prozore za adresu programa |
| Dodatak / zaduženje se ne vidi u obračunskom listu | Datum stavke je van izabranog perioda | Izaberite period koji obuhvata datum (dijalog sam predlaže datum iz izabranog perioda) |
| Uneti obračun vozača se ne vidi u Izveštaji → Obračun vozača | Izveštaj prikazuje samo izabrani period (podrazumevano tekući mesec), a stavka ima datum van njega | Izaberite period; poruka u izveštaju kaže koliko stavki je van perioda i nudi „Ovaj mesec“, „Prošli mesec“, „Ceo period“ |
| „Količina na fakturi ne može biti 0“ | U koloni Količina reda fakture je 0 ili prazno | Upišite količinu ili obrišite red fakture |
| SQL poruka „Postoje fakture sa istim brojem u istoj seriji…“ | U starim fakturama dve vrste su imale istu oznaku u broju | Javite se – zaštita od duplog broja tada nije uključena, ostalo radi |
| „cena interne fakture mora biti veća od 0“ | Dinarska cena / kurs je manja od umanjenja (50 EUR) | Proverite cenu ili obrišite red interne |
| „Nalozi nemaju fakture za izdavanje“ | Uz stavke nisu definisane fakture | U nalogu, uz stavku: „+ Dodaj fakturu“, pa Sačuvaj |
| Filter po koloni ne nudi neku vrednost | Ta vrednost ne postoji u prikazanim podacima (ili je isključuju drugi filteri, period ili „Prikaži i neaktivne“) | Proširite period, uklonite ostale filtere ili uključite „Prikaži i neaktivne“ |
| „Faktura … je već izdata za ovu stavku“ | Stavka je fakturisana | Izmena je moguća posle storna fakture |
| Uvoz: „vozilo … ne postoji“ | Registracija u turi ne postoji ni u programu ni na listu Vozila | Dodajte vozilo na list Vozila ili ispravite registraciju |

## Status i mogući dalji razvoj

Završeno: sve četiri faze, dopune 2.1 (SEF, e-račun, e-pošta, ručna faktura, opomene, IOS), 2.2 (izveštaji sa grafikonima, uvoz iz Excela, ispravke), 2.3–2.4 (fakture uz stavke naloga, Fakturiši, grupna izmena) 2.5 (vrste i serije faktura, količina po fakturi, filteri po kolonama) 2.6 (štampa naloga, grupna štampa i PDF faktura, slovenački jezik faktura BA, dodela naloga u turu, obračun po km, brisanje iz šifarnika), 2.7 (dodatak i zaduženje vozača bez ture), 2.8 (kasa i kartice, ručni nalozi, uloge partnera) 3.0 (Bilans uspeha sa poređenjem i prikazom po mesecima, vrednost i amortizacija vozila) 3.1 (reversi vozača i vozila sa štampom i zbirnim listama), 3.1.1 (štampa izveštaja A4 položeno) 3.2 (pojedinačna prava korisnika, meni sa padajućim grupama, linkovi ka ostalim aplikacijama), 3.2.1 (administracija linkova: izmena, isključivanje, brisanje, boja, redosled; linkovi iznad prijave) i 3.2.2 (brže otvaranje: paralelno učitavanje pri prijavi, liste iz memorije uz osvežavanje u pozadini; dijagnostika brzine). Kada podataka bude više (provera: `00_DIJAGNOSTIKA_BRZINE.sql` – lista preko 3.000 redova ili preko 300 ms): liste učitavaju samo izabrani period, indeksi na vezama između tabela, Bilans, Kartice i Izveštaji računaju se u bazi. Moguće sledeće dopune: prava po firmi (korisnik vidi samo BA ili samo BT), dodavanje finansijskih prava iznad uloge (traži izmenu funkcija u bazi), slovenačka verzija reversa za BA, potpis reversa na tabletu, upozorenje u „Rokovima i alarmima“ za neaktivne sa zaduženjem, rezultat po vozilu sa amortizacijom (prihod i troškovi tura vozila − amortizacija), automatski gubitak ili dobitak od prodaje vozila, uvoz vrednosti vozila iz Excela, zaključavanje perioda kase i kartica posle obračuna, IOS iz kartice partnera, osvežavanje kase kod drugih korisnika bez osvežavanja stranice, partneri po ulozi na vrhu padajućih lista u nalogu, otkazivanje i storno u SEF-u iz programa, prijem ulaznih faktura iz SEF-a, direktno slanje e-računa preko izabranog slovenačkog posrednika (pre 2028), automatsko preuzimanje kursa NBS / BSI.

## Tekst za projektni dnevnik

```
18.12.2026 – BALKAN TMS 3.2.2 (samo program; baza ostaje 1.9 + 02 + 03 + 04). Merenje produkcione baze
(00_DIJAGNOSTIKA_BRZINE.sql 1.1, samo čita): baza 15,8 MB, 1.164 roka, 120 vozila, 62 vozača, ostale tabele prazne;
svaki upit u bazi ispod 35 ms – baza nije uzrok sporosti. Uzrok: zahtevi ka serveru jedan za drugim (pri prijavi 6 krugova,
rokovi učitani dva puta; sada 2 kruga). Izmene: profil, šifarnici, firme, rokovi, partneri, vozila i vozači učitavaju se odjednom; strana
Rokovi i alarmi i liste Vozila, Vozači i Partneri prikazuju se odmah iz memorije, osvežavanje u pozadini (kucanje u pretrazi
se ne prekida; neuspelo osvežavanje ne briše prikazane podatke). Merenje u Chromium-u (1.164 roka, kašnjenje 0,12 / 0,3 s
po zahtevu): prijava + Rokovi 1.073 → 472 ms / 2.079 → 817 ms; Vozila 199 → 77 ms / 370 → 84 ms; povratak na Rokove
430 → 182 ms / 787 → 141 ms. Regresija: 19 strana × 3 uloge, sadržaj i meni isti kao u 3.2.1, 0 grešaka u konzoli;
kucanje tokom osvežavanja, prekid veze, bez profila. Uočeno: 01_BAZA_TMS_LITE.sql na računaru je 1.8 (staro).

05.11.2026 – BALKAN TMS 3.2.1 (program 3.2.1, 04_BAZA_TMS_PRAVA.sql verzija 1.1; bazu ne treba ponovo pokretati).
Nova strana Administracija → Linkovi ka aplikacijama: izmena naziva, adrese i slova i aktivnih linkova, isključivanje
(Aktivan), brisanje (samo ADMIN), boja ikonice (izbor boje sa predlozima; slova bela ili tamna po kontrastu), redosled
strelicama, nov link, „Dodaj početne linkove“ za praznu listu; pregled ikonice dok se kuca. Linkovi u meniju iznad
podataka o prijavi. Uklonjeni ugrađeni linkovi (ranije su se prikazivali kad je lista prazna i nisu se mogli menjati).
Linkovi izdvojeni iz Šifarnika; prava: Šifarnici i linkovi (vidi / unos i izmena), brisanje ADMIN. 04 v1.1: početni
linkovi sa bojom samo pri prvom pokretanju. Provere: SQL 44/44 + 5 provera linkova, upisivanje linkova u 3 scenarija;
pregledač 96/96; regresija 3 uloge (130 snimaka) – razlike samo nova stavka menija i Šifarnici bez linkova; Chromium
snimci (1440 i 1366 px, telefon 390 px).

05.11.2026 – BALKAN TMS 3.2 (program 3.2, baza 1.9 + 02 + 03 + dopuna 04_BAZA_TMS_PRAVA.sql). Pojedinačna prava
korisnika: Administracija → Korisnici → fioka sa ulogom i tabelom prava (20 delova programa × Vidi / Unos i izmena /
Brisanje, 42 polja; zeleno dodato, žuto oduzeto; „Vrati na prava uloge“). Uloga je osnova; profili.prava čuva samo
razliku. Iznad uloge se dodaju: vozila i vozači (sa rokovima i dokumentima), vrednost vozila, brisanje partnera i
reversa, stavke reversa, naše firme, šifarnici; finansijski delovi se samo oduzimaju (baza ih proverava po ulozi).
Baza: kolona profili.prava, ima_pravo(), sacuvaj_korisnika() (samo ADMIN, provera zapisa), 21 dodatno RLS pravilo
prava_* + pravilo skladišta, šifarnik APLIKACIJA. Meni: padajuće grupe Operativa / Vozni park / Finansije /
Administracija (pamte se u pregledaču, aktivna grupa se sama otvara); linkovi FlowCore, Planer NOVA, Servis, Analiza
ture ispod podataka o prijavi (šifarnik, samo https). Provere: SQL 44/44 i 2× pokretanje (sa i bez 02/03); pregledač
70/70; regresija 3 uloge × 18 strana + fioke i kartice (130 snimaka) – jedina razlika nova grupa šifarnika; Chromium
snimci (računar 1440 i 1366 px, telefon 390 px).

04.11.2026 – BALKAN TMS 3.1.1 (samo program; baza ostaje 1.9 + 02 + 03). Štampa izveštaja i pregleda (zbirna lista
reversa, spisak nedostataka, bilans, amortizacija, dnevnik kase, kartice, Ctrl+P na bilo kom ekranu, Izveštaji): uvek
A4 položeno; ako je tabela šira od strane, prikaz se umanjuje da cela širina stane na jednu stranu (visina na više
strana, zaglavlje tabele na svakoj strani; u traci štampe piše procenat umanjenja). Štampa ekrana sa zbijenijim
tabelama. Dokumenti (faktura, nalog, revers, opomena, IOS, nalog kase) ostaju A4 uspravno. Provere: Chromium PDF –
zbirna lista 74 vozila × 14 stavki na 5 strana položeno, širina tačno 277 mm; pregledač nad pravom bazom 66/66;
regresija 3 uloge × sve strane bez novih grešaka.

04.11.2026 – BALKAN TMS 3.1 (program 3.1, baza 1.9 + dopune 02 i 03_BAZA_TMS_REVERSI.sql). Reversi (meni odmah ispod
Rokova i alarma): pregled Vozači / Vozila (aktivni; stavke u kolonama sa datumom zaduženja, „nedostaje“ za obavezne, n/p
po tipu vozila; pretraga, firma, prikazi, filter po stavci, upozorenje za neaktivne sa zaduženjem); kartica „Revers“ kod
vozača i vozila (odgovorni zaposleni iz liste korisnika, za vozilo obavezan vozač koji potvrđuje; datum, količina, oznaka
i napomena po stavci, „Vraćeno“ pri razduženju; istorija); štampa pojedinačnog reversa (A4, izjava, potpisi, zamenjuje /
više ne važi), prazan obrazac, zbirna lista sa NEDOSTAJE i zbirom po stavci, spisak nedostataka, grupna štampa, CSV;
Administracija reversa (stavke, obavezne, tipovi vozila, tekst izjave). Baza: reversi + revers_stavke + brojač
RV0001/GGGG; sačuvan revers se ne menja (izmena = novi revers); sacuvaj_revers (provere, zaštita od istovremenog unosa),
revers_zaposleni, v_reversi_trenutni, v_revers_stavke_trenutne; 3 RLS pravila (svi vide, unos samo kroz funkciju,
briše ADMIN); šifarnici REVERS_VOZAC (7), REVERS_VOZILO (13), REVERS_TEKST; zadužena stavka se ne briše.
Ispravljeno: greška pri brzom prelazu sa Rokova i alarma na drugu stranu. Provere: SQL 61/61 i 3× u jednoj transakciji;
pregledač nad pravom bazom (PostgREST) 66/66; regresija 3 uloge × sve strane bez novih grešaka; štampa u PDF-u (revers
vozila sa 13 stavki na jednoj strani A4).

29.10.2026 – BALKAN TMS 3.0 (program 3.0, baza 1.9 + dopuna 02_BAZA_TMS_AMORTIZACIJA.sql). „Lite“ uklonjen iz naziva
(program, uputstvo, 01_BAZA_TMS.sql). Bilans uspeha (Finansije): period i kvartali, firma, ukupno ili po mesecima (grafikon),
poređenje sa prethodnim periodom ili istim periodom prošle godine (period u toku do istog dana); poslovni prihodi po vrsti
faktura, troškovi po kategoriji, troškovi vozača, interni troškovi, rezultat pre amortizacije (= Rezultat po mesecima),
amortizacija po grupama, poslovni rezultat i marža; klik na stavku → dokumenti → izvorni dokument; CSV i štampa. Tab
„Bilans uspeha“ u Karticama uklonjen. Vrednost i amortizacija vozila: tabela vozila_amortizacija (RLS: čitaju ADMIN i
FINANSIJE, menja ADMIN; dispečer ne vidi), šifarnik AMORT_GRUPA (15/10/20 %), linearno od 1. narednog meseca do meseca
prodaje, deo meseca po danima, najkasnije do danas; kartica u vozilu sa planom po godinama; pregled po vozilu.
Ispravljeno: Pregled poslovanja – grafikon troškova po kategorijama filtrira troškove tura po firmi i za sve firme
isključuje interne dobavljače. Provere: SQL dopuna 21/21 i 3× u jednoj transakciji; pregledač 103/103 + regresija 6/6.

29.10.2026 – BALKAN TMS Lite 2.8 (program 2.8, baza 1.9). Kasa i kartice. Kasa po firmi u RSD i EUR: šablon za unos
(uplata / isplata, kartica, veza, opis), stanje uživo i provera pre čuvanja, stanje nikad u minusu po danima (baza,
zaključavanje po kasi), broj BT-K0001/2026, izmena (FIN) i brisanje (ADMIN), pregled sa prenosom i saldom RSD / EUR,
dnevnik kase i nalog za uplatu / isplatu (iznos slovima), konverzija valute. Veze kase: isplata vozaču → obračun
(Isplata iz kase), naplata fakture → uplata, plaćanje računa → ulazno plaćanje, trošak + tura → trošak ture; povezane
stavke zaključane. Kartice (v_kartice_stavke) iz obračuna, troškova tura, faktura i uplata, ulaznih računa, kase i
ručnih naloga: pregled po vrsti i ulozi, analitička kartica sa prenosom, bilans uspeha (isti brojevi kao Rezultat po
mesecima, koji sada uključuje troškove iz kase i ručne naloge). Ručni nalog sa protivnom karticom (BT-RN0001/2026).
Uloge partnera (kupac, nalogodavac, dobavljač, ostalo), obavezne, popunjene iz postojećih podataka.
Provere: SQL čista instalacija 3× i nadogradnja 1.8 → 1.9, 64/64 testa baze, test istovremene isplate; pregledač nad
pravom bazom (PostgREST) 54/54 + grupna izmena uloga, 0 grešaka u konzoli.

28.10.2026 – BALKAN TMS Lite 2.7 (program 2.7, baza 1.8). Dodatak i zaduženje vozača bez ture: nove vrste
obračuna DODATAK (+) i ZADUZENJE (−), unos, izmena i brisanje iz izveštaja „Obračun vozača“ i obračunskog lista
(vozač unapred izabran, datum u izabranom periodu, iznos bez znaka); obračunski list sa oznakom „bez ture“ i
zbirom: zarada i dodaci, zaduženja i odbici, za isplatu (saldo); negativni iznosi crveno sa „−“.
Provere: SQL 1.8 (čista instalacija 3× i nadogradnja 1.5 → 1.8), pregledač 15/15.

28.10.2026 – BALKAN TMS Lite 2.6.1 (samo program). Izveštaj „Obračun vozača“ podrazumevano prikazuje tekući
mesec (bio je prošli mesec, pa se upravo uneti obračun nije video); za prazan period poruka navodi broj
stavki van perioda i datum poslednje, sa dugmadima „Ovaj mesec“, „Prošli mesec“, „Ceo period“. Baza ostaje 1.7.

28.10.2026 – BALKAN TMS Lite 2.6 (program 2.6, baza 1.7). Fakture uz stavku: opis „Transport vozila na relaciji
utovar – istovar“, vrstu bira korisnik, kupac prikazan nazivom, RSD faktura podrazumevano bez PDV, interna se
dodaje sama uz RSD fakturu BT. Štampa: EUR i interna BA na slovenačkom / engleskom („RAČUN / INVOICE“), interna
bez reči „interna“; štampa naloga pojedinačno i grupno (cene po izboru); grupna štampa i jedan PDF izabranih
faktura. Nalozi bez ture → „Dodaj u turu“ (grupno) i „Pridruži naloge bez ture“ u turi. Obračun vozača po km
(VOZAC_KM_CENA; red „Zarada po pređenom km“ iz km ture, preračun po novoj ceni na zahtev). Brisanje iz
šifarnika (administrator; samo neiskorišćene, osnovne stavke zaštićene). Provere: SQL čista instalacija 3× i
nadogradnja 1.5 → 1.7; pregledač nad pravom bazom 57/57 + 21/21 + 9/9 (nadograđena baza).

28.10.2026 – BALKAN TMS Lite 2.5 (program 2.5, baza 1.6). Vrste faktura RSD (BT), EUR (BA), INTERNA i
GOTOVINSKA (uvek BA, Šifarnici → Pravila faktura); numeracija po serijama iz Šifarnika (BT-FAK, BA-FAK zajedno
za EUR i interne, GOT-FAK, ZAD) uz brojač po godini; stare fakture zadržavaju brojeve. Količina posebno za
svaku fakturu (nalog_fakture.kolicina), iznos = količina × cena, interna prati RSD fakturu; dugme „Predlog“
ukinuto. PDV predlog po državi kupca. Filteri po kolonama kao u Excelu na svim listama (vrednosti iz unetih
podataka, sa brojem zapisa). Tura u odeljcima (vozilo → polazak/povratak u paru → relacija), firma po vozilu.
Ispravljeno: ponovno pokretanje SQL-a pre prvog korisnika; nalog_fakture u rezervnoj kopiji.
Provere: SQL čista instalacija 3× i nadogradnja 1.5 → 1.6; test u pregledaču nad pravom bazom
(PostgREST) 55/55 + 9/9 na nadograđenoj bazi.

28.10.2026 – BALKAN TMS Lite 2.4 (program 2.4, baza 1.5). Nalog na jednom ekranu (odeljci; utovar/istovar u
paru) sa stavkama i fakturama uz svaku stavku (tabela nalog_fakture; predlog po državi kupca + interna BA → BT
= cena / kurs − 50 EUR po jedinici); čuvanje jednim pozivom (sacuvaj_stavke_naloga). Komanda Fakturiši
(fakturisi_naloge) izdaje fakture po definiciji; dospeće po roku nalogodavca; gotovinska je potraživanje.
Storno oslobađa definiciju. Filteri na listama vozila/vozača/partnera; grupna izmena (vozila, vozači, partneri,
ture, nalozi, ulazni računi). Uvoz: predlog faktura uz stavke. Provere: 178 testova ekrana, testovi baze
1.0–1.5 (čista instalacija i nadogradnja 1.4 → 1.5), UBL šema, servisna funkcija.

28.10.2026 – BALKAN TMS Lite 2.3 (program 2.3, baza 1.4). Nalog bez firme (broj N0001/2026); više faktura po
nalogu sa izborom firme, vrste (Faktura, Faktura ino, Interna, Gotovinska) i valute (BA EUR, BT RSD), stavke se
preračunavaju kursom. Automatska interna BA → BT posle dinarske fakture BT: cena / kurs − 50 EUR po jedinici
(Šifarnici → Interna faktura); storno i brisanje povlače internu. Gotovinska bez broja, odmah naplaćena,
ne šalje se. Prihod naloga i ture iz faktura; interna kao trošak primaoca u izveštaju po firmi. Tekst firme
na dnu stranice fakture. Šablon za uvoz: nalog bez firme/PDV/vrste, „fakturisano u starom programu“, tura bez
firme = firma vozila. Provere: 172 testa ekrana, testovi baze 1.0–1.4 (čista instalacija i nadogradnja).

28.10.2026 – BALKAN TMS Lite 2.2 (program 2.2, baza 1.3). Ispravljeno: iznosi u EUR deljeni kursom (uz stavku
u evrima ostao dinarski kurs) – EUR sada uvek kurs 1 u programu i u bazi, postojeći zapisi ispravljeni skriptom;
slovenačka faktura sa srpskom napomenom za 0 % – PDV stope imaju državu, napomena se bira po državi firme i
pamti na fakturi. Novo: relacija ture iz naloga (okidač u bazi), teret / VIN po stavci prihoda, brisanje
faktura, zaduženja i ulaznih računa sa plaćanjima (administrator; poslednji broj u seriji se oslobađa),
izveštaj „Pregled poslovanja“ sa pokazateljima i 6 grafikona (Chart.js), grafikoni u rezultatu i obračunu
vozača, uvoz iz Excela (šablon sa 6 listova i padajućim listama; provera pre upisa; ponovni uvoz bez
duplikata). Provere: 159 testova ekrana, testovi baze 1.0–1.3, UBL šema, servisna funkcija.

28.10.2026 – BALKAN TMS Lite 2.1 (program 2.1, baza 1.2, servisna funkcija tms-servis 1.0).
Baza 1.2: ručne fakture (ista serija brojeva), PDV kod na stavkama, SEF i e-pošta stanje na fakturi,
opomene i IOS (broj OP/IOS, nepromenljiv sadržaj), dnevnik pošte, PDV stopa na ulaznim računima,
podešavanja e-pošte i SEF-a po firmi. Funkcija tms-servis (Supabase Edge, bez spoljnih biblioteka):
slanje u SEF (requestId = ID fakture, bez duplikata), status, provera kupca, e-pošta preko Resend-a sa
PDF prilogom i skrivenom kopijom; ključevi samo u Supabase Secrets; podrazumevano DEMO SEF.
Program 2.1: UBL za SEF (SRB-CIUS 2022) i Peppol BIS 3.0 za SI – oba prolaze UBL 2.1 šemu; PDF u
pregledaču; dijalog za e-poštu; ručna faktura; opomene u 3 nivoa i IOS na dan; ulazni računi: PDV
22 % (BA) / 20 % (BT) ili 0 %, bruto se računa, valuta i kurs iz Šifarnika. Provere: 138 testova
ekrana, 19 testova funkcije, testovi baze (čista instalacija i nadogradnja 1.1 → 1.2).

28.10.2026 – BALKAN TMS Lite 2.0 (program; baza ostaje 1.1). Faza 2: ture (vozilo, prikolica, vozači, km,
upozorenje na istekle rokove, rezultat ture), nalozi u turi (nalogodavac + klijent, VIN), stavke prihoda sa
predlogom tipa fakture i PDV-a, troškovi ture sa vezom na ulazni račun, obračun vozača (predlog dana za
dnevnice). Faza 3: izdavanje faktura jednim klikom za označene naloge (pregled i upozorenja pre izdavanja,
zbirno ili po nalogu), štampa/PDF na A4 (dvojezično za inostranstvo, storno vodeni žig). Faza 4: rezultat
po mesecima, obračun vozača sa obračunskim listom, rezervna kopija cele baze u Excel. Liste Ture i Nalozi:
filteri, grupisanje, zbirovi, CSV. Provere: 114 automatskih testova ekrana i uloga.

28.10.2026 – BALKAN TMS Lite 1.1. Dodato: zaduženja / početna stanja bez naloga (funkcija unesi_zaduzenje,
serija ZAD-0001/GGGG, zatvaranje uplatama), ekran Potraživanja (filteri, zbir po valuti i u EUR, grupisanje po
nalogodavcu/klijentu/vrsti sa starošću duga, grupno „plaćeno“, CSV), Ulazni računi (dobavljač, broj, datum,
kategorija, iznos bez PDV i ukupno, plaćanja delimično/grupno, dokumenti, zaštita od duplog unosa, CSV),
zajednička lista kategorija troškova za ulazne račune i ture. Baza: 20 tabela, 74 RLS pravila; testirane čista
instalacija i nadogradnja 1.0 → 1.1; 76 provera ekrana prošlo.

28.10.2026 – BALKAN TMS Lite, faza 1. Novi pristup: jedan Supabase projekat, 18 tabela (umesto 68),
3 uloge (ADMIN, DISPECER, FINANSIJE), 66 RLS pravila, jedan šifarnik za sve liste.
Baza za sve faze završena i testirana na PostgreSQL 16 (idempotentnost, numeracija bez rupa,
izdavanje faktura grupisano po firmi/tipu/klijentu/nalogodavcu/valuti, storno, naplata, zaštita
fakturisanih stavki, obračun vozača sa znakom). Program faza 1: alarmi, vozila, vozači, partneri,
dokumenti, šifarnici, firme, korisnici – 44 provere ekrana i uloga + 15 provera zabrana u bazi prošle. Sledeće: faza 2 (ture i nalozi).
```
