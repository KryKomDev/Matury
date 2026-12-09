# Informace a informační zdroje

## Základní pojmy

- **Zpráva**: jakákoliv posloupnost rozlišitelných znaků
  - písemná
  - obrazová
  - zvuková
- **Kódování**: vyjádření zprávy pomocí abecedy, kódu
- **Syntaxe**: Způsob vyjádření informace (znaky, řeč, kódování)
- **Symboly**: rozlišitelné prvky ve zprávě
- **Abeceda**: seznam možných symbolů ve zprávě
- **Znaky**: grafické znázornění symbolů
- **Signál**: materiální nositel zprávy
- **Data**: jakákoli zaznamenané poznatky či fakta
- **Modulace**: způsob přiřazení signálu jeho nosiči
- **Znalost**: znalost představující zobecnění poznání určité části reality
- **Kanál**: informační cesta jakkoli realizovaná
- **Šum**: přidaná informace
- **Zkreslení**: zkreslení informace
- **Útlum**: ztráta informace
- **Model**: Zobrazení reality ve vědomí, na papíře, v PC
- **Metainformace**: dílčí informace, které popisují atributy informačního zdroje
- **Informační systémy** - (IS) jsou systémy pro sběr, udržování, zpracování a poskytování informací a dat

---

## Informace

- z lat. **in-formatio** (= ztvárnění)
- je to **vjem**
- údaj o **prostředí**, jeho **stavu** a **procesech** v něm probíhajících
- snižuje nebo odstraňuje neurčitost (entropii) systému
- abstraktní veličinu, která může být:
  - přechovávána v určitých objektech
  - předávána určitými objekty
  - zpracovávána v určitých objektech
  - použita k řízení určitých objektů

### Charakteristiky

- **syntaktická** - jak je předávána / zakódována
- **sémantická** - obsah z hlediska významu
- **pragmatická** - jak je používána, účinky a důsledky

### Etapy vývoje přenosu informací

0. **samotný vjem**
1. **řeč** 
2. **písmo** - informace trvá
3. **knihtisk** - masové šíření informací
4. **elektronická média** (např. telegraf, rádio, televize) - rychlé šíření informací
5. **internet** - globální šíření informací

### Vlastnosti

- správnost
- srozumitelnost
- včasnost
- relevantnost
- etičnost

### Šíření a uchování

- při šíření i uchování může dojít k **ztrátě**, **zkreslení** a **útlumu** informací
- kódování = zaznamenání pomocí dané sady symbolů
- možnost různých kódovacích systémů a interpretací

```mermaid
stateDiagram-v2
    [*] --> Encoder
    Encoder --> Noise
    Sender --> Channel
    Channel --> Receiver
    Receiver --> Decoder
    Decoder --> [*]
    
    state Noise {
        Sender
        Channel
        Receiver
    }
    
    Encoder: Kódovací člen
    Sender: Vysílač
    Channel: Přenosový kanál
    Receiver: Přijímač
    Decoder: Dekódovací člen
    Noise: Zkreslení, útlum a šum
```

---

## Míra informace 

- kolik neurčitosti informace odstraňuje
- jednotkou 1 bit = rozhodnutí mezi 2 alternativami
- míra informace = kolik rozhodnutí určuje

$$
\text{míra informace} = -log_2(\text{pravděpodobnost události}) 
$$
$$
1 bit = -log_2(50\%)
$$

---

## Shannonova entropie

- stav systému
- střední hodnota množství informace připadající na jeden symbol dat 
- čím větší nejistota, tím vyšší entropie 
- pokud je výsledek jistý, entropie je 0
- maximum při rovnoměrné šanci (např. 50 % na 50 %)
- pro množinu událostí s pravděpodobnostmi výskytu $p_1 ... p_n$ lze spočítat pomocí:

$$
H = -\sum_{i=1}^{n} p_i \cdot log_2(p_i)
$$

> [!NOTE]
> Základ logaritmu určuje jednotky:
> - $2$ ( $log_2$ ): bity
> - $e$ ( $ln$ ): naty
> - $10$ ( $log_{10}$ ): dity / bany / hartleye

---

## Kybernetika

- zabývá se přenosem a řízením informací v oddělených samostatných systémech

### Základní principy

- model - vytváření zjednodušených obrazů reálných systémů pro jejich pochopení a predikci
- zpětná vazba - systém upravuje své chování podle informací o výsledcích svých předchozích kroků
- informace a komunikace - sledování toho, jak se data šíří, zpracovávají a využívají
- zákon nutné variety:
> Řídicí systém (regulátor) musí mít alespoň tolik možných stavů nebo reakcí (variety), 
> kolik jich může generovat řízený systém (nebo okolní prostředí), s nímž se vypořádává.

---

## Informace a společnost

- moderní společnost je postavena na informacích a jejich přenosech (základ politiky, ekonomiky, vědy i válek)
- proti tomu stojí nízká **informační gramotnost** a nepoučenost části společnosti při kritickém hodnocení informací

### Zpravodajství

- **málo objektivních zdrojů**: častá zaujatost médií a možnost různé interpretace týchž původních dat
- **dezinformace**: záměrně nepravdivá nebo zkreslená informace šířená za účelem manipulace a změny veřejného mínění (na rozdíl od **misinformace**, která vzniká omylem bez záměru oklamat)

### Internet

- **obrovské množství informací**: prakticky nekontrolovatelné a obtížně cenzurovatelné prostředí
- **riziko dezinterpretace**: snadné vytrhávání z kontextu a účelové vybírání pouze těch zdrojů, které se hodí (*cherry-picking*)

### Další média

- přenos informací elektronickou formou vede k ústupu přímé osobní komunikace (ztráta „umění konverzace“)
- informace neustále na dosah ruky (chytré telefony, tablety, počítače, nositelná elektronika)

### Informační doba a postfaktická společnost

- **informační doba**: historické období definované klíčovým hospodářským a společenským významem informací a rychlým rozvojem informačních technologií
- **postfaktická společnost** (*post-truth*): stav společnosti, ve které ověřitelná fakta ztrácejí váhu a při formování názorů jsou podstatnější emoce, osobní přesvědčení a zaujatost

### Informační věda, informatika a související obory

#### Informační věda vs. informatika

- **informační věda**: věda o informaci samotné – zkoumá její vlastnosti, získávání, organizaci, přenos a úlohu ve společnosti
- **informatika**: zabývá se především **zpracováním informací** (zejména pomocí výpočetní techniky)

#### Obory informatiky

- **informační technologie (IT)**: praktické fungování a využití prostředků pro zpracování a přenos informací (počítačová technika, hardware, sítě)
- **matematická a teoretická informatika**: teoretické základy zpracování informací v počítačích (algoritmizace, složitost, formální jazyky), využití aplikované matematiky a elektrotechniky, softwarové inženýrství
- **informační věda**: studium životního cyklu a podstaty informace jako takové
- **teorie informace**: matematická disciplína zkoumající míru informace, entropii, kódování, kompresi a spolehlivost přenosu
- **mezioborové a aplikované disciplíny**: propojení informatiky s dalšími vědami – např. *bioinformatika*, *chemoinformatika*, *geoinformatika*, *lékařská informatika*, *neuroinformatika*

---

## Informační zdroje

- prostředky pro **uchovávání a přenos informací**, případně samotná uspořádaná množina informací
- zprostředkovávají nebo umožňují šíření informací mezi lidmi

### Dělení dle stálosti

- **dynamické**: nestálé v čase, informace je šířena pomocí energie (zvuk, světlo, mluvené slovo, živé vysílání)
- **hmotné (statické)**: stálejší, informace je trvaleji vázána na hmotný nosič (kniha, pevný disk, kámen)

### Dělení dle nosiče

- **tištěné**: knihy, časopisy, noviny, tištěné mapy
- **elektronické**: webové stránky, online databáze, e-knihy, digitální média
- **mikrofilmové**: dokumenty fotograficky zredukované na minimální velikost (mikrofilm, mikrofiš) za účelem úsporné a dlouhodobé archivace

### Dělení dle původnosti obsahu

- **primární**: původní, originální a přímý zdroj informací bez cizí interpretace (např. původní vědecký výzkum, naměřená data, historická listina, očitý záznam)
- **sekundární**: vzniká zpracováním, analýzou a interpretací primárního zdroje (např. přehledový článek, recenze, učebnice, bibliografie)
- **terciární**: vychází ze sekundárních zdrojů, informace dále zobecňuje a shrnuje; podléhá výrazné interpretaci (např. encyklopedie, výkladové slovníky)

### Vlastnosti informačních zdrojů

- **správnost**: shoda obsahu s realitou a platnými normami; ověřitelná porovnáním s dalšími nezávislými zdroji
- **odbornost**: míra specializace zdroje, kvalifikace a důvěryhodnost autorů či původu zdroje (souvisí s recenzním řízením a impaktovým faktorem)
- **objektivnost**: nezaujatost; kvalitní zdroj poskytuje informace v co nejčistší a nejfaktičtější podobě bez emočního či ideologického zabarvení
- **aktuálnost**: datování a časové určení zdroje; starší zdroje mohly podlehnout interpretaci či poškození a ztratit hodnotu vlivem nových poznatků
- **ucelenost**: jak velká část tématu je pokryta zdrojem, případně existence odkazů a citací na navazující zdroje
- **impaktový faktor (IF)**: průměrný počet citací článků daného vědeckého časopisu za určité období; vyšší počet citací svědčí o uznání vědeckou komunitou a nepřímo potvrzuje odbornost

### Moderní média

#### Informace jako nástroj moci

- informace jako **zbraň v mocenském boji** 
- často zaujatá (dříve ideologické a politické, dnes finanční a vlastnické)
- posun od objektivního informování k **ovlivňování**
- snaha o **regulaci a cenzuru** volných médií (včetně internetu) za účelem udržení informačního monopolu
- klíčová role v ekonomice i politice (zpravidla vítězí ten informovanější)
- moderní informace funguje jako **komodita**

#### Internet jako zdroj informací

- příliš mnoho informací $\rightarrow$ obtížné vyhledávání a filtrování relevance
- nalezené informace nemusí být aktuální, ověřené ani pravdivé
- autor často anonymní nebo nedohledatelný $\rightarrow$ snadná mystifikace a vytváření fake news

---

## Kritické myšlení

- základní obrana před **dezinformacemi**, **manipulací** a **propagandou**
- testování hypotéz a vyhledávání důkazů (častěji **dokladů**; nepracují 100% jistotou)
- náchylné k chybám $\rightarrow$ vyžaduje vědomí vlastní omylnosti a schopnost přijmout korekci
- základní zásady práce s doklady:
  - *absence dokladu je dokladem absence* pouze tam, kde bychom existenci dokladu oprávněně očekávali
  - *mimořádná tvrzení vyžadují mimořádné důkazy* (míra dokladů musí být úměrná mimořádnosti tvrzení)
  - nutnost objektivity, vyhledávání oponentních názorů a schopnosti je věcně přijmout
- základem správné argumentace přesná formulace výroku:
  - **výrok**: konkrétní sdělení vyjádřené gramaticky oznamovací větou, u kterého má smysl určit, zda je **pravdivé**, nebo **nepravdivé**
  - **tvrzení**: výrok, který předkládáme jako pravdivý

### Klamné zdroje a logické klamy

- **klamné zdroje**: zdroje pokoušející se dezinformovat
- **logické klamy**: chybné či manipulativní argumentační postupy poskytovatele informací
  - **černobílý problém (falešné dilema)**: umělé zamlčení dalších alternativ (*„buď A, nebo B“*, ačkoliv existují jiné možnosti)
  - **hra na city**: vyvolávání strachu, soucitu či hněvu za účelem zamaskování logického nedostatku
  - **odvolání na prostý rozum**: snaha skrýt nedostatek důkazů tvrzením, že je věc „přece jasná každému“
  - **útok na autora**: napadení a diskreditace osoby autora místo věcného vyvrácení jeho výroků

### Zlatá klec

- označení pro uzavřenou **informační bublinu** posilovanou **konfirmačním zkreslením**
- přirozená tendence vyhledávat, věřit a odvolávat se především na informace **potvrzující současné názory**, a přehlížet množství vyvracejících faktů
- tento jev zesilují **personalizační algoritmy**, (uzavírají ho do „zlaté klece“)

### Dunningův-Krugerův efekt

- ti, co ví houby, si myslí, že ví všechno (přeceňují se)
- ti, co ví hodně, si myslí, že ví hodně (podceňují se)
- graf porovnává rozdělení účastníků do kvartilů výkonu: 
  - **skutečné skóre** strmě roste 
  - **vnímaná schopnost** a **vnímané skóre** jsou u nejslabších výrazně nadhodnocené

![Graf Dunningova-Krugerova efektu](../../assets/dunning_kruger.png)

---

## Data

- jakékoliv vyjádření (reprezentace) skutečnosti schopné **přenosu**, **uchování**, **interpretace** či **zpracování**
- umožňují přenášet a strojově zpracovávat odraz reality
- spadají do **syntaktické** oblasti – představují „surovinu“, ze které interpretací a zasazením do souvislostí vzniká **informace** (a zobecněním dále **znalost**)

---

## Dostupnost a ochrana informací v ČR

### Povinnost poskytovat informace (veřejná správa)

- upraveno především *zákonem č. 106/1999 Sb., o svobodném přístupu k informacím*
- každý státní úřad a veřejná instituce má povinnost zveřejňovat zákonem stanovené informace o své činnosti na internetu (povinně zveřejňované informace, výroční zprávy, rozpočty)
- instituce musí přijímat podání občanů a firem elektronickou cestou – elektronickou poštou s využitím uznávaného **elektronického podpisu** nebo prostřednictvím **datových schránek**

### Ochrana osobních údajů

- veškeré údaje týkající se soukromí jednotlivce jsou **důvěrné**
- ochranu upravuje evropské nařízení **GDPR** (*General Data Protection Regulation*) a český *zákon o zpracování osobních údajů* (*č. 110/2019 Sb.*)
- žádná instituce nesmí osobní údaje sdělovat neoprávněným osobám (kromě zákonem stanovených výjimek, např. orgány činné v trestním řízení)
- dodržování pravidel pro nakládání s osobními údaji kontroluje **Úřad pro ochranu osobních údajů (ÚOOÚ)**