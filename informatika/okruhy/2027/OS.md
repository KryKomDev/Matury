# Operační systémy

![img.png](../../assets/os-intro.png)

- základní programové vybavení počítače
- řídí běh uživatelských programů
- zajišťuje komunikaci uživatele s počítačem
- zajišťuje správu:
  - paměti
  - zařízení / periférií
  - procesů
  - uživatelů
  - zdrojů
  - bezpečnosti
- uložen v paměti počítače; spuštěn bootloaderem při zapnutí nebo restartování počítače

## Pojmy

- **holý počítač** - počítač pouze s nejzákladnějším softwarovým vybavením; pro běžného uživatele zcela neovladatelný
- **operační systém** - ovládá základní technické prostředky počítače a vytváří vhodnější podmínky pro jejich využívání v uživatelských programech
- **úloha** (Job) - souhrn činností potřebných k provedení zakázky; může být rozdělena na kroky
- **kroky úlohy** - jednotky činnosti, které musí být provedeny postupně v určitém pořadí (např. překlad programu, zavedení programu, spuštění programu apod.)
- **proces** - instance úlohy, kterou vytvaří procesor a která může být prováděna paralelně s jinými výpočty
- **adresový prostor** - souvislý rozsah jedinečných adres, pomocí kterých se rozlišují jednotlivé prvky v paměti nebo síti; souhrn programů a dat v procesu
- **multitasking** - funkce umožňující souběžné zpracování více úloh v teoreticky jednom okamžiku
- **přerušení** - procesor přeruší vykonávání sledu instrukcí, vykoná obsluhu přerušení, a pak pokračuje v předchozí činnosti
- **hardware abstraction layer** (HAL) - hardwarová abstraktní vrstva, která v počítači vytváří jednotné rozhraní (API) pro ovládání různě fungujícího hardwaru
- **API** (Application Programming Interface) označuje v informatice rozhraní pro programování aplikací; sbírka procedur, funkcí, tříd či protokolů nějaké knihovny, které může programátor využívat
- **multithreading** – umožňuje aplikaci běžet ve více vláknech
- **bootování** – zavedení jádra operačního systému při zapnutí nebo restartování počítače
- **plug&Play** - umožňuje operačním systémům správně zjistit, jaký hardware je v počítači, na základě čehož může automaticky (s větší či menší úspěšností) k tomuto hardware nainstalovat či spustit příslušné ovladače

---

## Historický vývoj režimů práce

### Diskrétní

- program i data zavedeny do počítače manuálně; následně proběhne výpočet
- program ve formě strojových instrukcí (např. děrnými štítky)
- v průběhu výpočtu nelze komunikovat s počítačem

### Dávkový

- v počítači je permanentně pouze program na automatické zavádění programů
- programy s daty zaváděny automaticky; lze program zavádět postupně po částech (např. když se nevejde do paměti celý)
- jinak podobné diskrétnímu režimu

### Interaktivní

- počítač má příkazový řádek (ještě více historicky na psacím stroji)

### Host - Terminál

- známé také jako Teletype nebo TTy
- více uživatelů vzdáleně připojeno k jednomu počítači pomocí příkazového řádku (dnes pomocí např. SSH)

### Distribuovaný

- výpočet na více stanicích / počítačích

### Klient - Server

- klienti se připojují k serveru a komunikují s ním přes síťové spojení
- pět variant

![](../../assets/client-server-os-mode-types.png)
![](../../assets/client-server-os-mode-diagram.png)

### Agent - Manager

- manager rozdává práci agentům
- agenti dávají informace o zatížení manageru
- funguje i u AI agentů

---

## Funkce operačního systému

### Abstrakce hardware

- API nebo UI pro snažší práci a ovládání hardwarevých komponentů
- pro přenositelnost softwaru mezi různým hardwarem (se stejným OS)

### Správa prostředků

- OS přiděluje (může i okamžitě odebrat) prostředky (paměť, procesory, diskový prostor) pro jednotlivé procesy 
- eviduje informace o běhu a využití využití těchto prostředků

### Správa procesů 

- automatizované aktivování a deaktivování procesů podle jejich důležitosti (resp. požadavků na prostředky)

### Správa paměti a disků

- přiděluje procesům paměť
- zajišťuje přístup k permanentní paměti (SSD, HDD...)
- více v kapitole [Správa paměti](#správa-paměti)

### Správa IO

- zajišťuje přístup ke vstupům a výstupům
- např. USB, I/O Jack, WiFi, Bluetooth, ethernet, HDMI...

---

## Stavba operačního systému

- kernel, ovladače; FS (souborový systém); uživatelské rozhraní (GUI/CLI)
- kernel - úplné jádro operačního systému, spravuje všechny prostředky systému
- kernelspace a userspace - oddělené části virtuální paměti a režimů běhu procesoru pro zvýšení bezpečnosti
- typy jader: monolitické, vrstvené, mikrojádro, modulární, hybridní, hypervisorové, VM

### Jádro (Kernel)

![img.png](../../assets/os-architectures.png)

#### Monolitické jádro

- FS, ovladače, plánovač procesů, správa paměti atd. běží společně v jednom kernel space
- velmi rychlé
- obtížné na údržbu a aktualizaci
- chyba v jednom z prvků může způsobit chybu celého systému,
- např. Linux, FreeBSD

#### Vrstvené (Layered) jádro

- striktní uspořádaní do vrstev, každá s vlastními funkcemi a oprávněními
- nejnižší vrstvou je hardware, nevyšší je userspace
- každá vrstva má přístup ke každé nižší vrstvě, ale vše závisí na oprávněních (a nastaveních) použité vrstvy
- chyba v jedné vrstvě nezpůsobí chybu celého systému

#### Mikrojádro

- jádro obsahuje pouze absolutní minimum (plánovač procesů, správa paměti, meziprocesovoá komunikace - IPC)
- ovladače, FS atd. jsou samostatné procesy
- velmi bezpečné, pád ovladače nebo programu nezpůsobí pád celého systému
- jednoduchá modularita
- pomalejší (kvůli častému IPC a přepínání kontextu)
- např. Minix

#### Hybridní jádro

- kombinace mikrojádra a monolitického jádra (popř. vrstveného jádra)
- např. FS běží v kernelspace
- dobrý kompromis výkonu a modularity
- např. Windows NT

#### Virtuální stroj (Virtual Machine)

- virtualizace (simulace) hardwaru
- pro absolutní oddělení procesů od opravdového hardwaru
- velmi pomalé a náročné na výkon

#### Kontejnery

- virtualizace jádra (např. Linuxu u WSL nebo Docker)
- nižší bezpečnost než VM; chyba může ohrozit všechny kontejnery
- skoro stejně rychlé jako opravdové jádro

### Ovladače

- API pro práci se specifickým hardware

### Uživatelská rozhraní (UI)

- slouží k interakci s uživatelem
- CLI (Shell), TUI, GUI

#### CLI

- Command Line Interface; příkazový řádek
- uživatel píše textové příkazy, které pak zpracuje **shell**
- na Windows většinou v souborech `.bat` (starý Windows shell), `.cmd` (trošku novější) a `.ps1` (pro PowerShell) 
- na Linuxu většinou v souborech `.sh` (Unix shell) a `.bash` (Bourne Again Shell)

#### TUI

> [!QUOTE]
> How do you generate a random string?
> You sit a web designer in front of Vim and tell him to save and exit.

- Textual User Interface; Textové uživatelské rozhraní
- podobné GUI, ale všechny grafické prvky jsou textové
- např. editory `vim`, `nano`, `ms-edit`, průzkumník souborů Norton Commander
- používané před vynálezem GUI (počítače uměly zobrazovat pouze text)

#### GUI

- Graphical User Interface; Grafické uživatelské rozhraní
- vizuální prvky z pixelů
- zdaleka nejběžnější a nejpoužívanější UI

---

## Souborový systém a struktura dat na disku

- systém pro správu souborů uložených na disku
- zajišťuje čtení, zápis, vytváření, mazání, přesouvání, kopírování souborů
- některé systémy podorují i zakódování souborů pro bezpečnost (NTFS)

### Disky

- fyzické nosiče dat

#### HDD

- hard disk drive
- elektromagnetický princip
- většinou několik ploten
- data uspořádána do kružnic (stop), které se dál dělí na sektory
- ve stopách o menším poloměru je větší hustota dat nebo méně sektorů
- pokud má disk více ploten, stopy se stejným poloměrem se nazývají cylindry

![struktura HDD](../../assets/hdd-structure.jpg)

#### SSD

- solid state drive
- elektronický princip
- většinou několik ploten
- data uspořádána do kružnic (stop), které se dál dělí na sektory
- ve stopách o menším poloměru je větší hustota dat nebo méně sektorů

#### HDD vs SSD

| Vlastnost  | HDD  | SSD  |
|---|---|---|
| **cena**  | **900–1200 Kč na TB** | **3000–6500 Kč na TB** (s více TB na jednom disku cena roste o dost víc)|
| **max. kapacita** | až **desítky** TB | **jednotky** TB  |
| **rychlost**  | **80–160 MB/s**  | SATA: **500–550 MB/s**, NVMe: **3000–7000 MB/s**  |
| **vliv roztroušenosti** (fragmentace) **dat** | **ano** (disky a hlavice se musí otočit) | **ne**  |
| **odolnost**  | **nižší** (pohyblivé části)  | **vyšší** (nemá pohyblivé části)  |
| **hluk**  | **ano**  | **ne**  |

### Souborové systémy (File System)

- systémy pro správu dat na disku
- abstrakce nad fyzickým nosičem dat
- udržují strukturu dat (adresáře / složky a soubory) a metadata (např. data úprav, oprávnění...)
- řeší fragmentaci dat
- spravují přístupová práva, šifrování, kvóty nebo žurnálování pro rychlejší obnovu po výpadku
- např. FAT32, exFAT, NTFS, ext4, ZFS, XFS...

> [!NOTE]
> Žurnálování je systém pro sledování změn dat na disku, který umožňuje obnovu dat po výpadku 
> nebo poškození disku. Při příkazu ke změně FS nejdřív zapíše informace o změně do žurnálu a 
> až poté provede změnu. Systémy jako exFAT, ext4 a NTFS mají vestavěný systém pro žurnálování, 
> zatímco systémy jako je FAT12, FAT16, FAT32 žurnálování neřeší.

#### FAT

> [!QUOTE]
> Yo mama so fat her partitions can't be larger than 4 GiB.

- File Allocation Table
- standard z roku 1977
- vysoce kompatibilní napříč OS i jinými zařízeními
- nemá vestavěný systém pro žurnálování, opravu dat a správu oprávnění; neřeší fragmentaci dat
- několik verzí (FAT12, FAT16, FAT32, exFAT)
- FAT32 má limit velikosti souboru 4 GiB (FAT12 a FAT16 měli limit ještě menší)
- exFAT má limit velikosti souboru 16 EiB (exabyte)

#### NTFS

- New Technology File System
- z roku 1993
- podpora pro velké soubory, oprávnění, šifrování i kompresi, diskové kvóty, symbolické a pevné odkazy
- designován pro Windows NT, plně podporován na Linux
- nevhodný pro flashky a primární disky na MacOS (dokáže jen číst)

#### ext4

- Fourth Extended File System
- podpora pro žurnálování, extenty (systém omezující fragmentaci), předalokaci
- primárně pro Linux, plně podporován i na Windows a MacOS
- limit velikosti souboru 16 TiB

---

## Správa paměti

### Memory Management

- CPU přistupuje do fyzické **RAM** pomocí **MMU** (Memory Management Unit; dříve samostatná součástka, dnes součást CPU)
- **MMU** řídí přístup do operační paměti a překládá adresy virtuální paměti na adresy fyzické paměti
- **RAM** poskytuje přímý přístup k datům; jedná se o přímo adresovatelnou paměť
- 32bitové CPU dokáže přímo adresovat maximálně **4 GB** paměti ( $2^{32}\text{ B}$ )

### Virtualizace paměti

- rozdělení adresování na **virtuální (logické)** a **fyzické** adresy
- část adresového prostoru uložena v **RAM**, část na disku jako odkládací soubor (**SWAP file**)
- dvě různé adresace:
  - **logická (virtuální) adresa**
    - pracují s ní procesy a strojové instrukce (CPU)
    - nutné převést na fyzickou adresu (pomocí MMU)
    - virtuální paměť může být větší než skutečná fyzická paměť RAM
    - rozdělena na bloky adres: **stránky** (pages) nebo **segmenty**
  - **fyzická adresa**
    - získána převodem z logické adresy v MMU
    - přímo adresovatelná adresa v paměti RAM (případně data uložená na disku ve SWAP)
    - rozdělena na bloky adres: **rámce** (frames)

### Segmentace

- výpočet adresy: fyzická adresa = **segment** + **offset**
- proces pracuje pouze s **offsetem**
- **segment** spravuje operační systém

### Stránkování

- převod adresy: virtuální adresa $\rightarrow$ **tabulka stránek** $\rightarrow$ fyzická adresa
- paměť rozdělena na bloky adres stejné velikosti
- řeší **fragmentaci** paměti
- zajišťuje lepší optimalizaci využití paměti

---

## Multitasking

### Kooperativní Multitasking

- celý procesor přidělen 1 procesu na dobu dokud proces procesor nevrátí OS
- OS předává postupně procesor všem procesům
- když proces nevrátí procesor po určité době (výpočet trvá déle) ostatní procesy vypadají, že nic nedělají
- pokud proces nevrátí procesor vůbec (např. zhavaruje) OS buď zamrzne nebo zhavaruje

### Preemptivní Multitasking

- procesor přidělen 1 procesu na určitou dobu; pak navrácen OS nebo od programu automaticky odebrán 
- OS předává postupně procesor všem procesům
- nenastávají stavy kooperativního multitaskingu
- vyšší náročnost na hardware

### Interrupt

- signál pro procesor aby zastavil práci (cokoliv co právě dělá) a provedl danou rutinu
- hardwarové (např. stisknutí klávesy na klávesnici), softwarové (např. psaní na disk) a chybové (např. přístup k nevalidní paměti nebo dělení nulou)
- jak to funguje:
  1. např. zařízení, časovač nebo instrukce vyhlásí interrupt
  2. CPU uloží svůj stav (např. čítač instrukcí) aby mohl pokračovat později
  3. CPU přepne na interrupt rutinu (pomocí IDT nebo IVT tabulek) a provede ji
  4. CPU přepne zpět na přerušenou instrukci a pokračuje v provádění

---

## Kódování češtiny aneb zobrazení znaků v počítačích

- řeší jak pomocí numerického kódu zapsat jednotlivé znaky (písmena, čísla...)
- mnoho standardů (např. ASCII, Unicode, UTF-8, UTF-16, UTF-32, Windows-1250)
- víc v [Prezentaci](./zdroje/Jak%20se%20vypisuje%20text%20v%20počítačích.pptx)

### ASCII

- 7 bitů (0-127) pro znaky, 8. bit používán pro error correction
- většina dalších kódování staví na ASCII (využívá stejně prvních 128 znaků)
- anglická abeceda, číslice, interpunkce, závorky, ovládací znaky

### ISO 8859-2

- aka Latin 2 aka "Středoevropské jazyky (ISO)"
- široce využívaný ve Windows ve středoevropských lokalizacích

### UTF-8

- znaky mají proměnnou velikost (1-4 bajty)
- zápis sady Unicode (standard jaké znaky mají jaké kódy)
- podpora snad všech jazyků, spousta dalších znaků (např. na textové kreslení), emoji, matematika, volná místa pro vlastní použití (např. NerdFonts)

![Rozložení kódování UTF-8](../../assets/utf-8-encoding-princile-table.png)

---

## Windows

- hybridní jádro
- široké API
- proprietární
- HAL (Hardware Abstraction Layer) součást jádra $\rightarrow$ stejný kód pro různý hardware pomocí ovladačů (např. NVIDIA, AMD, Intel)

### Základní prvky Windows

- **nabídka start** - přístup k programům, napájení (zapínání a vypínání) počítače
- **hlavní panel** - obsahuje nabídku start, stavovou lištu a základní programy
- **plocha** - otevírá se po spuštění OS, standardně obsahuje hlavní panel a koš; uživatel si na ní může vkládat zástupce a soubory
- **schránka** - umožňuje snadno a rychle dočasně uložit a přenést data v jedné nebo mezi různými aplikacemi – kopírovat $\rightarrow$ vložit (Ctrl+C, Ctrl+V)

### Soubory a složky

- soubor = pojmenovaná sada dat uložená na nějakém datovém médiu, se kterou lze pracovat nástroji OS jako s jedním celkem
- typy souborů:
  - datový (např. .txt, .docx atd.)
  - spustitelný (např. .exe, .bat)
- složka = organizační jednotka v FS; sdružuje na disku soubory a další složky
- zástupce = odkaz na složku nebo soubor

### Registry

- soubor dat sloužící pro konfiguraci OS Linux
- klíče, hodnoty a data
- jejich přepisováním lze Windows plně ovládat

---

## Ostatní OS

### UNIX

- 1969
- inspirován Multics
- dříve velmi užívaný; nahrazen jinými OS
- některé OS jsou UNIX-like (např. Linux, BSD, MacOS) - využívají stejné funkce jako UNIX

### Linux

- monolitické jádro (spíše ale hybridní)
- open-source, UNIX-like
- používáno hlavně na serverech
- rychlejší a méně náročný než Windows
- Linux označuje pouze jádro, to co používáme je distribuce (s jakými nástroji, knihovnami, GUI atd. je jádro dodáno)
- hodně různých distribucí (např. Ubuntu, Fedora, Debian, Arch Linux, CentOS, openSUSE, Gentoo, Alpine...)

### Android

- mobilní OS vytvořený společností Google
- využívá jádra Linux (takže vlastně distro Linuxu)

### MacOS

- od Apple
- proprietární
- velmi "atraktivní" uživatelské rozhraní