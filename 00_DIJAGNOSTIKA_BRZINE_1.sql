-- =====================================================================
-- BALKAN TMS · 00_DIJAGNOSTIKA_BRZINE.sql · verzija 1.1 · 18.12.2026
-- 1.1: deo 6 prikazuje upite programa (ranije su se videli samo upiti iz SQL skripti).
-- SAMO ČITA: ne menja nijedan podatak, pravilo pristupa ni podešavanje. Sme da se pokrene više puta.
--
-- Šta meri:
--   1. Veličinu baze i fajlova u skladištu.
--   2. Za svaku listu koju program učitava: broj redova, koliko MB program povuče,
--      vreme u bazi bez pravila pristupa i vreme kao prijavljeni korisnik (sa pravilima).
--   3. Pravila pristupa koja proveru uloge ponavljaju za svaki red (usporavaju velike liste).
--   4. Veze između tabela bez indeksa.
--   5. Poglede koji ne poštuju pravila pristupa tabela (bezbednosna provera).
--   6. Najsporije upite programa iz stvarnog rada (ako je statistika upita uključena).
--
-- Pokretanje: Supabase → SQL Editor → New query → nalepite ceo fajl → Run. Traje najviše oko minut.
-- Ako umesto tabele dobijete poruku o isteku vremena (timeout), pošaljite tu poruku – i ona je rezultat.
-- Rezultat: tabela na dnu → dugme za kopiranje / izvoz (CSV) → pošaljite je u sledeći razgovor.
-- =====================================================================

-- PODEŠAVANJA: e-mail korisnika kao koji se meri (između navodnika). Prazno = prvi aktivni Administrator.
-- Primer: select set_config('dijag.email', 'finansije@balkantransport.rs', false);
select set_config('dijag.email', '', false);

create temp table if not exists dijag (
  rb int, oblast text, objekat text, redova bigint, mb numeric,
  ms_bez_prava numeric, ms_kao_korisnik numeric, napomena text);
truncate dijag;

do $$
declare
  v_id uuid; v_email text; v_uloga text;
  v_obj text; v_strana text; v_t0 timestamptz; v_ms0 numeric; v_ms1 numeric;
  v_start timestamptz := clock_timestamp();
  v_redova bigint; v_bajtova bigint; v_rb int := 100; v_x record; v_n bigint;
  v_lista text[] := array[
    'v_alarmi|Rokovi i alarmi + pri svakom ulasku u program',
    'sifarnici|pri svakom ulasku u program',
    'firme|pri svakom ulasku u program',
    'partneri|pri svakom ulasku u program, Partneri',
    'vozila|pri svakom ulasku u program, Vozila',
    'vozaci|pri svakom ulasku u program, Vozači',
    'rokovi|Uvoz iz Excela',
    'dokumenti|kartica Dokumenti (po zapisu)',
    'v_ture|Ture, Izveštaji',
    'ture|Bilans, Izveštaji, Kasa, izbor ture',
    'v_nalozi|Nalozi',
    'nalozi|Uvoz iz Excela',
    'nalog_stavke|nalog, fakturisanje',
    'nalog_fakture|nalog, fakturisanje',
    'v_fakture|Potraživanja, Bilans, Izveštaji, Opomene, Kasa',
    'faktura_stavke|faktura, štampa',
    'naplate|Opomene i IOS',
    'v_ulazni_racuni|Ulazni računi, Bilans, Izveštaji, Kasa',
    'ulazni_racuni|Opomene i IOS',
    'ulazni_placanja|Opomene i IOS',
    'tura_troskovi|Bilans, Izveštaji',
    'obracun_vozaca|Bilans, Izveštaji, Obračun vozača',
    'v_kasa|Kasa',
    'kasa|Bilans, Kartice',
    'kartica_nalozi|Bilans, Kartice',
    'v_kartice_stavke|Kartice',
    'dopisi|Opomene i IOS',
    'vozila_amortizacija|Bilans, Amortizacija',
    'v_reversi_trenutni|Reversi',
    'v_revers_stavke_trenutne|Reversi'];
begin
  -- 1. Opšte
  insert into dijag(rb, oblast, objekat, mb, napomena)
  values (1, '1 Baza', 'veličina baze', round(pg_database_size(current_database()) / 1048576.0, 1),
          'Free: do 500 MB; Pro: 8 GB uključeno');
  if to_regclass('storage.objects') is not null then
    execute $q$select count(*), coalesce(sum((metadata->>'size')::bigint), 0) from storage.objects$q$ into v_redova, v_bajtova;
    insert into dijag(rb, oblast, objekat, redova, mb, napomena)
    values (2, '1 Baza', 'fajlovi u skladištu (dokumenti)', v_redova, round(v_bajtova / 1048576.0, 1),
            'Free: do 1 GB; Pro: 100 GB uključeno');
  end if;

  v_email := nullif(btrim(coalesce(current_setting('dijag.email', true), '')), '');
  select p.id, p.email, p.uloga into v_id, v_email, v_uloga
    from public.profili p
   where p.aktivan and p.uloga is not null
     and ((v_email is null and p.uloga = 'ADMIN') or lower(p.email) = lower(v_email))
   order by p.email limit 1;
  insert into dijag(rb, oblast, objekat, napomena)
  values (3, '1 Baza', 'merenje kao korisnik',
          coalesce(v_email || ' (' || v_uloga || ')', 'korisnik nije pronađen – merenje kao korisnik preskočeno'));

  -- 2. Liste: povlači se sve, kao u programu (svi redovi, sve kolone)
  foreach v_obj in array v_lista loop
    v_rb := v_rb + 1;
    v_strana := split_part(v_obj, '|', 2); v_obj := split_part(v_obj, '|', 1);
    if to_regclass('public.' || v_obj) is null then continue; end if;
    if clock_timestamp() - v_start > interval '40 seconds' then   -- SQL Editor prekida posle 60 s
      insert into dijag(rb, oblast, objekat, napomena) values (v_rb, '2 Liste', v_obj, 'preskočeno – merenje je već trajalo 40 s (prethodne liste su spore)');
      continue;
    end if;
    begin
      v_t0 := clock_timestamp();
      execute format('select count(*), coalesce(sum(length(x::text)), 0) from public.%I x', v_obj) into v_redova, v_bajtova;
      v_ms0 := round(extract(epoch from clock_timestamp() - v_t0) * 1000);
      v_ms1 := null;
      if v_id is not null and v_ms0 > 10000 then
        v_strana := v_strana || ' | kao korisnik: preskočeno (bez prava već traje preko 10 s)';
      elsif v_id is not null then
        begin
          perform set_config('request.jwt.claims', json_build_object('sub', v_id, 'role', 'authenticated')::text, true);
          execute 'set local role authenticated';
          v_t0 := clock_timestamp();
          execute format('select coalesce(sum(length(x::text)), 0) from public.%I x', v_obj) into v_n;
          v_ms1 := round(extract(epoch from clock_timestamp() - v_t0) * 1000);
          execute 'reset role';
        exception when others then
          v_strana := v_strana || ' | kao korisnik: ' || sqlerrm;
        end;
      end if;
      insert into dijag values (v_rb, '2 Liste', v_obj, v_redova, round(v_bajtova / 1048576.0, 2), v_ms0, v_ms1, v_strana);
    exception when others then
      insert into dijag(rb, oblast, objekat, napomena) values (v_rb, '2 Liste', v_obj, 'greška: ' || sqlerrm);
    end;
  end loop;
  perform set_config('request.jwt.claims', '', true);

  -- 3. Pravila pristupa sa proverom uloge koja se ponavlja za svaki red
  v_rb := 300;
  for v_x in
    select tablename, count(*) as n, string_agg(policyname, ', ' order by policyname) as imena
      from (select tablename, policyname, coalesce(qual, '') || ' ' || coalesce(with_check, '') as izraz
              from pg_policies where schemaname = 'public') p
     where regexp_count(izraz, '(moja_uloga|ima_pravo|auth\.uid|auth\.jwt)\(')
         > regexp_count(izraz, 'SELECT (public\.|auth\.)?(moja_uloga|ima_pravo|uid|jwt)\(')
     group by tablename order by tablename
  loop
    v_rb := v_rb + 1;
    insert into dijag(rb, oblast, objekat, redova, napomena)
    values (v_rb, '3 Pravila za svaki red', v_x.tablename, v_x.n, left(v_x.imena, 200));
  end loop;
  if v_rb = 300 then
    insert into dijag(rb, oblast, objekat, napomena) values (300, '3 Pravila za svaki red', '–', 'nema – u redu');
  end if;

  -- 4. Veze između tabela bez indeksa
  v_rb := 400;
  for v_x in
    select c.conrelid::regclass::text as tabela, string_agg(a.attname, ', ' order by a.attname) as kolone, count(*) as n
      from pg_constraint c
      join pg_attribute a on a.attrelid = c.conrelid and a.attnum = c.conkey[1]
     where c.contype = 'f' and c.connamespace = 'public'::regnamespace
       and not exists (select 1 from pg_index i where i.indrelid = c.conrelid and i.indkey[0] = c.conkey[1])
     group by 1 order by 1
  loop
    v_rb := v_rb + 1;
    insert into dijag(rb, oblast, objekat, redova, napomena) values (v_rb, '4 Veze bez indeksa', v_x.tabela, v_x.n, v_x.kolone);
  end loop;
  if v_rb = 400 then
    insert into dijag(rb, oblast, objekat, napomena) values (400, '4 Veze bez indeksa', '–', 'nema – u redu');
  end if;

  -- 5. Pogledi koji rade sa pravima vlasnika, a ne prijavljenog korisnika
  select count(*), string_agg(c.relname, ', ' order by c.relname) into v_n, v_strana
    from pg_class c
   where c.relnamespace = 'public'::regnamespace and c.relkind = 'v'
     and not coalesce(c.reloptions && array['security_invoker=true', 'security_invoker=on', 'security_invoker=1'], false);
  insert into dijag(rb, oblast, objekat, redova, napomena)
  values (500, '5 Pogledi bez prava korisnika', 'broj pogleda', v_n,
          coalesce(left(v_strana, 400), 'nema – u redu'));

  -- 6. Najsporiji upiti programa (statistika od poslednjeg resetovanja)
  v_rb := 600;
  begin
    for v_x in execute $q$
      select calls, round(total_exec_time) as ukupno, round(mean_exec_time) as prosek,
             left(regexp_replace(query, '\s+', ' ', 'g'), 180) as upit
        from extensions.pg_stat_statements
       where query ~ '"public"\.'          -- upiti koje šalje program (Data API) imaju "public" pod navodnicima
       order by total_exec_time desc limit 10 $q$
    loop
      v_rb := v_rb + 1;
      insert into dijag(rb, oblast, objekat, redova, ms_bez_prava, ms_kao_korisnik, napomena)
      values (v_rb, '6 Najsporiji upiti', 'upit ' || (v_rb - 600), v_x.calls, v_x.ukupno, v_x.prosek, v_x.upit);
    end loop;
  exception when others then
    insert into dijag(rb, oblast, objekat, napomena) values (600, '6 Najsporiji upiti', '–', 'statistika upita nije dostupna');
  end;
end $$;

-- Rezultat. U delu 6: redova = broj poziva, ms_bez_prava = ukupno ms, ms_kao_korisnik = prosek ms po pozivu.
select oblast, objekat, redova, mb, ms_bez_prava, ms_kao_korisnik, napomena
  from dijag order by rb;
