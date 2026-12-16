# Návod pro formátování souborů

Pro vytváření výpisků v tomto projektu používáme Markdown. Pokud s Markdownem nejste 
obeznámeni, doporučujeme si prohlédnout 
[Markdown Quick Reference](https://www.markdownguide.org/cheat-sheet/).

1. používejte kapitoly pro strukturování obsahu
2. jako body používejte `-`
3. všechno pište v jednoduchých bodech, ne větách
4. používejte tučného stylu pro zvýraznění klíčových slov
5. používejte kurzívu pro vyznačení názvů (např. knih...)
6. pro oddělení kapitol používejte oddělovač `---` (pouze před nadpisy 2. úrovně)
7. pro vrstvení seznamů používejte 2 mezery
8. okolo nadpisů, seznamů, oddělovačů, matematických bloků, tabulek, citací, kódových bloků, obrázků atd. nechte 1 prázdný řádek
9. Soubor musí začínat nadpisem 1. úrovně
10. snažte se být konzistentní
11. body začínají malým písmenem

## Struktura souborů

```file-tree
├── anglictina
│   ├── assets
│   │   ├── tasksheets
│   │   |   └── 08_American Literature.pdf 
│   │   └── us-literature
│   │       └── ThePearl.pdf 
│   │       └── TheRaven.pdf 
│   ├── UK-History.md
│   ├── UK-Literature.md
│   ├── US-Literature.md
│   └── toc.yml
├── cestina
...
```

- vše k danému předmětu ukládejte do složky k danému předmětu
- pokud máte jakékoli soubory odkud jste čerpali, nasdílejte do složky `zdroje` (ostatním může se hodit)
- pokud používáte v souboru nějaké obrázky apod. dejte je do složky `assets`
- ve složkách `zdroje` a `assets` řaďte soubory do složek podle tématu ve kterých je používáte
- čeština je rozdělena na období a rozbory; do období se ukládají charakteristiky jednotlivých období a směrů, do rozborů se ukládají materiály a texty k rozborům děl (obě složky mají vlastní `assets` i `zdroje`)
- `index.md` je soubor pro úvod do předmětu
- `toc.yml` je seznam obsahu předmětu (pokud nevíte jak funguje, radši to nechte na zodpovědném dospělém)
- `docfx.json` je konfigurační soubor pro projekt