# Kontribuce

Toto je projekt stojící na komunitě a vzájemné pomoci, kontribuce přijímáme tedy velmi rádi.
Avšak aby bylo možné tento projekt udržet, je potřeba se držet několika pravidel:

1. Ujistěte se, že to co přispíváte je pravdivé
2. Snažte se o co největší přehlednost a čitelnost, tedy co nejméně zanořených seznamů a naopak využívat kapitoly, více v [návodu pro formátování (FORMATTING.md)](FORMATTING.md)
3. Pokud najdete chybu, ujistěte se, že jde opravdu o chybu, a případně ji nahlašte a nejlépe opravte. Lidé, co tento projekt vytvářeli, byli pořád jen lidé.

## Potřebné nástroje

- Git
- .NET SDK 
- DocFX

Lze nainstalovat pomocí

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\setup-env.ps1
```

> [!IMPORTANT]
> Tenhle skript je bezpečný, ale nespouštějte všechno co na internetu najdete.

## Jak přispívat

1. Naklonujte si projekt

```powershell
git clone https://github.com/KryKomDev/Matury.git
```

2. Vytvořte si vlastní větev (ideálně s deskriptivním názvem, např. `informatika/fotografie`)

```powershell
git checkout -b <nazev-vetve> main
```

3. Přidejte své změny
4. Otestujte své změny (po spuštění přejdi na [http://localhost:8080](http://localhost:8080))

```powershell
powershell ./scripts/build-serve.ps1
```

5. Pushněte větev na GitHub

```powershell
git push origin <nazev-vetve>
```

6. Vytvořte pull request v GitHub

> [!NOTE]
> Pro technické změny použijte větev `tech/<nazev-zmeny>`.
> Pro ostatní změny použijte větev `misc/<nazev-zmeny>`.
