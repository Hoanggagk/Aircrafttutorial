# H??NG D?N KHÔI PH?C D? ÁN

## V?n ??
Khi push code lên GitHub, các file binary và generated files c?a Unreal Engine không ???c commit (?i?u này là ?ÚNG ?? tránh repository quá n?ng).

## Gi?i pháp - 3 B??c ??n gi?n:

### B??c 1: Generate Project Files
**Cách 1 (Khuy?n ngh?):**
1. Nh?p chu?t ph?i vào file `Aircrafttutorial.uproject`
2. Ch?n "Generate Visual Studio project files"

**Cách 2 (Script t? ??ng):**
```powershell
.\GenerateProjectFiles.ps1
```

### B??c 2: Build Project
1. M? file `Aircrafttutorial.sln` trong Visual Studio 2022
2. Build solution: nh?n `Ctrl+Shift+B`
3. ??i compile xong (kho?ng 2-5 phút l?n ??u)

### B??c 3: M? Unreal Editor
- Nh?p ?úp vào `Aircrafttutorial.uproject`
- N?u có popup h?i rebuild, ch?n "Yes"

## Nh?ng file KHÔNG nên commit lên GitHub:
- ? Binaries/
- ? Intermediate/
- ? Saved/
- ? DerivedDataCache/
- ? .vs/
- ? *.sln
- ? *.vcxproj
- ? *.vcxproj.filters

## Nh?ng file C?N commit lên GitHub:
- ? Source/ (code C++)
- ? Content/ (assets, blueprints, maps)
- ? Config/
- ? Plugins/
- ? .uproject
- ? .gitignore
- ? .gitattributes
- ? README.md

## L?u ý quan tr?ng:
- File .sln và binaries s? ???c T? ??NG t?o l?i khi generate project files
- ?ây là cách làm CHU?N c?a Unreal Engine projects trên Git
- Không c?n lo l?ng khi không th?y file .sln trên GitHub

## N?u g?p l?i "Missing modules":
```
Right-click Aircrafttutorial.uproject ? Switch Unreal Engine version ? Ch?n UE 5.3
```

## Contact
N?u g?p v?n ??, t?o Issue trên GitHub repository.
