# Aircraft Tutorial - Unreal Engine 5.3

D? án h?c t?p v? ?i?u khi?n máy bay và quadcopter trong Unreal Engine.

## Yêu c?u h? th?ng

- Unreal Engine 5.3 ho?c cao h?n
- Visual Studio 2022 v?i C++ development tools
- Windows 10/11

## Cài ??t

1. **Clone repository:**
   ```bash
   git clone https://github.com/Hoanggagk/Aircrafttutorial.git
   cd Aircrafttutorial
   ```

2. **Generate project files:**
   - Nh?p chu?t ph?i vào file `Aircrafttutorial.uproject`
   - Ch?n "Generate Visual Studio project files"

3. **Build project:**
   - M? file `Aircrafttutorial.sln` trong Visual Studio
   - Build solution (Ctrl+Shift+B)

4. **Ch?y project:**
   - Nh?p ?úp vào `Aircrafttutorial.uproject` ?? m? trong Unreal Editor

## C?u trúc d? án

- **Content/** - Ch?a t?t c? assets, blueprints, maps
  - `BP_QuadcopterPawn.uasset` - Blueprint cho quadcopter
  - `Aircraft_Gamemode.uasset` - Game mode
  - `Airplanetest.umap` - Map test
- **Source/** - Mã ngu?n C++
- **Config/** - File c?u hình d? án
- **Plugins/** - Các plugin

## Tính n?ng

- ?i?u khi?n quadcopter/drone
- Physics-based flight simulation
- Input mapping v?i Enhanced Input System

## L?u ý khi push lên GitHub

File .gitignore ?ã ???c c?u hình ??:
- ? Commit: Source code, Content, Config
- ? Ignore: Binaries, Intermediate, Saved, DerivedDataCache, .vs, .sln

Các file .sln và binaries s? ???c t? ??ng generate l?i khi b?n:
1. Right-click vào .uproject ? Generate Visual Studio project files
2. Ho?c build project l?n ??u

## License

MIT License