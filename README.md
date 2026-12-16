> [!IMPORTANT]
> Independent, unofficial project. Not affiliated with, endorsed by, or officially connected to Roblox Corporation. "Luau" is a trademark of Roblox Corporation.
<p align="center">
  <img height="300px" style="margin: 0; padding: 0" src="logo.png" />
</p>

> [!IMPORTANT]
> Between **November 19 and November 20, 2026**, the official GitHub repository for **UniversalSynSaveInstance** was removed/taken down. This repository is an **unofficial backup** created from files downloaded before the removal.
>
> - **No Updates:** This repository will **not** be maintained or updated.
> - **Temporary Availability:** Once an official developer of UniversalSynSaveInstance creates a new repository, this backup repository will be set to **private**.
<p align="center">
  #https://github.com/luau/UniversalSynSaveInstance
</p>

# UPDATE 11/20/2026 

> it working now 
<p align="center">
  <img height="300px" style="margin: 0; padding: 0" src="simplylovely.png" />
</p>

# Loadstring

```lua
local Params = {
 RepoURL = "https://raw.githubusercontent.com/luau/UniversalSynSaveInstance/main/",
 SSI = "saveinstance",
}
local synsaveinstance = loadstring(game:HttpGet(Params.RepoURL .. Params.SSI .. ".luau", true), Params.SSI)()
local Options = {} -- Documentation here https://luau.github.io/UniversalSynSaveInstance/api/UniversalSynSaveInstance
synsaveinstance(Options)
```

# Working from this repo Loadstring VER 11/20/2026

```lua
local Params = {
 RepoURL = "https://raw.githubusercontent.com/externaldarkwolfx/unofficial-UniversalSynSaveInstance/main/",
 SSI = "saveinstance",
}
local synsaveinstance = loadstring(game:HttpGet(Params.RepoURL .. Params.SSI .. ".luau", true), Params.SSI)()
local Options = {} -- Documentation here https://luau.github.io/UniversalSynSaveInstance/api/UniversalSynSaveInstance
synsaveinstance(Options)
```

# Universal Syn Save Instance

Or shortly USSI, a project aimed at resurrecting saveinstance function from Synapse X.<br />
Reason: Many tools fail miserably at providing good user experience when it comes to tinkering with saving instances.

> [!WARNING]
> As stated under the Section 7 (b) in the LICENSE:
> - You **MUST** always include the following Credit string: `UniversalSynSaveInstance https://discord.gg/wx4ThpAsmw`
> - You are **NOT** allowed to claim authorship of the source code provided in this repository
> - You **MUST** always include the following [License](https://github.com/luau/UniversalSynSaveInstance/blob/main/LICENSE)

## Disclaimer

This project is provided for development, debugging, archival, and research purposes within the Roblox platform.

It is not intended for misuse, including violating platform rules, unauthorized access, or redistribution of content without permission.

Users are responsible for ensuring their usage complies with all applicable rules, including Roblox’s Terms of Use.

The maintainers do not support or condone misuse of this software and are not responsible for how it is used.

> [!TIP]
> If this script is helpful to you, please click `⭐ Star` in the upper right corner of the page to support it, thank you!

# Documentation

[Documentation]

# 💖 Support Us & Our Work

<a href='https://ko-fi.com/M4M1JNH5G' target='_blank'><img height='36' style='border:0px;height:36px;' src='https://storage.ko-fi.com/cdn/kofi2.png?v=3' border='0' alt='Buy Me a Coffee at ko-fi.com' title='KO-FI' /></a>
[![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/M4M1JNH5G "KO-FI")
<br />
[![ko-fi](https://user-images.githubusercontent.com/95628489/231759262-25661006-b7ca-4967-a79d-2b465cd9575a.png)](https://ko-fi.com/M4M1JNH5G "KO-FI QR-CODE")

# DISCORD SERVER:<br />

<https://discord.com/invite/wx4ThpAsmw> **/** <https://discord.gg/wx4ThpAsmw><br />
[<img src="https://discordapp.com/api/guilds/1022465460517740654/widget.png?style=banner2" alt="Our Official Discord Server!"></img>](https://discord.com/invite/wx4ThpAsmw)<br />

# TO-DOs

- [x] Look into adding support for Binary Format Output (rbxl/rbxm)
- [ ] Add table.clone instead {} in some cases if possible
- [x] Support for Model files:
  - [x] rbxmx (xml)
  - [x] rbxm (binary)
- [x] Implement [Luau Syntax] (important for performance!):
  - [x] Compound Operators
  - [x] Avoid using `next`, `ipairs` & `pairs`
  - [x] ~~Interpolated strings instead of concat~~ Slower
  - [ ] Type-checking (😩🙀)
  - [ ] ~~`if-then-else` expressions~~ No reason to
  - [ ] Floor division

- [x] Speed things up as much as possible
  - Requires benchmarks
- [x] Support for as many [KRNL-like saveinstance Options] & [UNC]:
  - Change mode to invalid mode like "custom" if you only want to save ExtraInstances
  * [x] Decompile (! This takes priority over OPTIONS.noscripts if set !)
  * [x] DecompileIgnore
  * [x] DecompileTimeout (! This takes priority over OPTIONS.timeout if set !)
  * [x] ExtraInstances
  * [x] FilePath
  * [x] IgnoreDefaultProps
  * [x] IsolateStarterPlayer
  * [x] NilInstances
  * [x] Object (for .rbxmx files)
  * [x] RemovePlayerCharacters
  * [x] SavePlayers
  * [x] ShowStatus
    - [x] ~~Add Drawing Library support for ShowStatus~~ Can't reliably test if it's working on a tool
  * [x] IsolatePlayerGui (same as IsolateLocalPlayer)
  * [x] Callback
  * [x] CopyToClipboard/Clipboard
  * [x] Binary (rbxl/rbxm)
- [x] ~~Remove buffersize, savebuffer & so on for sake of performance by concatenating <Item> strings to total string then writing it to file (no extra steps like table.concat)~~ table.concat proved faster in the case of huge amount of concatenations
  - Test table.concat vs string ..= with a full buffer (this benchmark differs per usecase)
- [ ] Add Option to restart saveinstance from the point that it crashed on (perhaps by skipping)
- [ ] Maybe modes should do more than just determining the list of instances to save, like changing IgnoreDefaultProperties to false if mode is "full" for example
- [x] Add Lua & Luau versions instead of merged (WARNING: LUAU MIGHT BE MORE UPDATED THAN LUA VERSION, lua version exists just for the sake of old & bad tools, ask devs of your tools to support luau as its latest & greatest)
- [x] ~~Add Support for multiple Instances to be saved as a model~~ IsModel = true & ExtraInstances
- [x] ~~Force disable ParticleEmitters in case something like IgnorePropertiesOfNotScriptsOnScriptsMode is enabled (they stack in one place and create huge lag)~~ Not needed anymore it seems as empty FlipbookLayout breaks them which also results in no particles
- [ ] Be able to specify which special properties you want saved (to avoid saving all)

# Acknowledgments
> [!IMPORTANT]
> This document is based largely on the efforts of [@Anaminus] & [@Dekkonot], authors of the [Roblox Format Specifications]. Additional
resources include:
> 
> - [Syngp Synapse X Source code 2019][Synapse X Source 2019] for base saveinstance code (extended by [@mblouka] & [@Acrillis])
> - [Moon/LorekeeperZinnia][@LorekeeperZinnia] for being the original creator of saveinstance that was used in Synapse X, Elysian and many others. As well as being an inspiration for this project.
> - [Rojo Rbx Dom Xml] for being a fallback documentation in case something wasn't clear in the [Roblox Format Specifications]
> - [Roblox File Format] for a list of redirects of old/deprecated xml properties that still use the old tag values
> - [Roblox Client Tracker] for an extended & close to full JSON Api Dump (with hidden properties & default values)

\*\*\* View source code of this file for more credits

[Documentation]: https://luau.github.io/UniversalSynSaveInstance/api/UniversalSynSaveInstance
[@Acrillis]: https://github.com/Acrillis
[@Anaminus]: https://github.com/Anaminus
[@Dekkonot]: https://github.com/Dekkonot
[@mblouka]: https://github.com/mblouka
[@LorekeeperZinnia]: https://github.com/LorekeeperZinnia
[saveinstance Options]: https://app.archbee.com/public/PREVIEW-2Jp4SDaAD4P1COFfx1p_t/PREVIEW-EtjA4sQe5zYUxIHwA6CqJ#mDB9D
[Rojo Rbx Dom Xml]: https://github.com/rojo-rbx/rbx-dom/blob/master/docs/xml.md
[Rojo Rbx Dom Binary]: https://github.com/rojo-rbx/rbx-dom/blob/master/docs/binary.md
[Luau Syntax]: https://luau-lang.org/syntax
[Rbx-Binary-Format]: https://github.com/Dekkonot/rbx-binary-format/blob/master/src/writer.lua
[Roblox Client Tracker]: https://github.com/MaximumADHD/Roblox-Client-Tracker
[Roblox File Format]: https://github.com/MaximumADHD/Roblox-File-Format
[Roblox Format Specifications]: https://github.com/RobloxAPI/spec/
[Roblox Format Specifications Binary]: https://github.com/RobloxAPI/spec/blob/master/formats/rbxl.md
[Synapse X Source 2019]: https://github.com/Acrillis/SynapseX
[UNC]: https://github.com/unified-naming-convention/NamingStandard/commit/613c1956b801ace54ba141dfc60842a16608b54f



# UniversalSynSaveInstance Options

Option names are case-insensitive.

## Mode, Format & Output

**mode** (`string`, default: `"optimized"`)
What to save: `"optimized"` (key services), `"full"` (all of `game`), `"scripts"` (top-level parts with a `LuaSourceContainer`), or any other value (only `ExtraInstances` and `Object`). Becomes `"full"` if `Object` is set in `"optimized"` mode.

**Binary** (`boolean`, default: `true`)
Saves binary (`.rbxl`/`.rbxm`) instead of XML (`.rbxlx`/`.rbxmx`); falls back to XML if needed.

**CompressionMode** (`string | boolean`, default: `"zstd"`)
Binary compression: `"zstd"`, `"lz4"`, or `false` (off). `true` means `"zstd"`.

**CompressionLevel** (`number`, default: `9`)
Zstd level from `-7` to `22` (higher = smaller, slower). Ignored for `lz4` or when off.

**FilePath** (`string | false`, default: `false`)
File path/name (auto-adds extension). Overwrites existing files and ignores `AvoidFileOverwrite`.

**AvoidFileOverwrite** (`boolean`, default: `true`)
Adds `(1)`, `(2)`, etc. instead of overwriting when `FilePath` is not set.

**CopyToClipboard** (`boolean`, default: `false`)
Copies output to clipboard via `setrbxclipboard` instead of saving a file (small saves only).

**Callback** (`((data: string, chunks: {string}) -> ()) | false`, default: `false`)
Sends output and chunks to a callback instead of saving a file (`CopyToClipboard` takes priority).

**ReadMe** (`boolean`, default: `true`)
Includes a README script with save info and tips.

**ShowStatus** (`boolean`, default: `true`)
Shows on-screen save progress, size, and time.

**SharedBinaryStrings** (`boolean`, default: `false`)
Deduplicates identical binary assets to shrink repeated data (opens in Studio).

**SaveCacheInterval** (`number`, default: `0x1600 * 10`)
XML memory buffer size before status updates; sets script timeout (20–30s) when `KillAllScripts` is on.

**AlternativeWritefile** (`boolean`, default: `true`)
Writes chunks with `appendfile`; falls back to `writefile` or XML on failure.

## Safety, Performance & Session

**SafeMode** (`boolean`, default: `false`)
Recommended. Disconnects `LocalPlayer` and enables `KillAllScripts` and `BoostFPS` unless set.

**KillAllScripts** (`boolean`, default: `false`)
Recommended. Disables running scripts before saving (input may stop working).

**BoostFPS** (`boolean`, default: `false`)
Disables 3D rendering while saving, then restores it.

**AntiIdle** (`boolean`, default: `true`)
Prevents getting kicked for 20-minute inactivity.

**ShutdownWhenDone** (`boolean`, default: `false`)
Closes the game after saving.

**Anonymous** (`boolean | {Name: string?, UserId: number?}`, default: `false`)
Risky. Replaces `LocalPlayer` name and UserId (`true` = `"Roblox"`, `1`); case-insensitive matching may affect other text/numbers.

**RiskyServicesDisabled** (`{UGC: boolean?, Encoding: boolean?, Reflection: boolean?}`, default: `{UGC = true, Encoding = false, Reflection = false}`)
Skips detectable services (`UGCValidationService`, `EncodingService`, `ReflectionService`). UGC auto-enables if `gethiddenproperty` is missing.

**__DEBUG_MODE** (`boolean | ((...any) -> ())`, default: `false`)
Prints debug warnings or calls a custom log function.

## Target Scope, Filtering & Hierarchy

**Object** (`Instance | false`, default: `false`)
Saves a specific `Instance` (defaults to model unless `IsModel = false`). `game` saves the place in `"full"` mode.

**IsModel** (`boolean`, default: `false`)
Saves a model (`.rbxm`/`.rbxmx`) instead of a place (`.rbxl`/`.rbxlx`). Auto-enabled by `Object` or an array of `Instance`s.

**ExtraInstances** (`{Instance}`, default: `{}`)
Extra instances to include (or the only items saved when `mode` is invalid and `Object` is unset).

**IgnoreList** (`{Instance | string} | {[Instance | string]: boolean | {[string]: boolean}}`, default: `{CoreGui, CorePackages, Packages = false}`)
Skips instances/classes and children (`false` = keep object, skip children; array = skip matching names).

**IgnoreProperties** (`{string}`, default: `{}`)
Property names to skip on all objects (e.g., `{"Tags", "AttributesSerialize"}`).

**IgnoreDefaultProperties** (`boolean`, default: `true`)
Skips default properties (XML only).

**IgnoreNotArchivable** (`boolean`, default: `true`)
Saves objects even when `Archivable` is `false` (overridden when saving player characters).

**IgnoreSpecialProperties** (`boolean`, default: `false`)
Skips `gethiddenproperty` to avoid executor crashes/corruption.

**IgnorePropertiesOfNotScriptsOnScriptsMode** (`boolean`, default: `false`)
In `"scripts"` mode, saves properties only for `LuaSourceContainer`s.

**MaxDepth** (`number`, default: `1000`)
Flattens deeper nesting under the `MaxDepth` ancestor to prevent Studio crashes (`math.huge` disables).

**TreatUnionsAsParts** (`boolean`, default: `false`)
Risky. Converts `PartOperation`s into `Part`s (loses union geometry).

## Players, Characters & Nil Instances

**IsolatePlayers** (`boolean`, default: `false`)
Puts players under a top-level `"Players"` folder; enables `SaveNotCreatable` and overrides `IsolateLocalPlayer`.

**IsolateLocalPlayer** (`boolean`, default: `false`)
Saves `LocalPlayer` as a `"LocalPlayer"` folder (ignored if `IsolatePlayers` is `true`).

**IsolateLocalPlayerCharacter** (`boolean`, default: `false`)
Saves `LocalPlayer.Character` as a `"LocalPlayer Character"` model even when characters are skipped.

**IsolateStarterPlayer** (`boolean`, default: `false`)
Moves `StarterPlayer` children into a top-level `"StarterPlayer"` folder, leaving `StarterPlayer` empty.

**SavePlayerCharacters** (`boolean`, default: `false`)
Saves player characters and forces `IgnoreNotArchivable` behavior.

**NilInstances** (`boolean`, default: `false`)
Includes unparented instances via `getnilinstances` (enables `SaveNotCreatable` when available).

**NilInstancesFixes** (`{[string]: ((instance: Instance, overrides: table) -> Instance?) | false}`, default: built-in fixes)
Sets parent/container rules for nil instances (`Animator`, `AdPortal`, `Attachment`, `BaseWrap`, `PackageLink`, etc.); `false` disables a fix.

**SaveNotCreatable** (`boolean`, default: `false`)
Replaces non-creatable classes using `NotCreatableFixes`.

**NotCreatableFixes** (`{string} | {[string]: string | false}`, default: built-in replacements)
Maps non-creatable classes to creatable ones (default `"Folder"`; `false` skips replacement).

## Scripts & Decompilation

**Decompile** (`boolean`, default: `true`)
Decompiles scripts into `Source`; `false` writes a disabled notice.

**DecompileTimeout** (`number`, default: `10`)
Max seconds per decompile (`-1` = no timeout).

**SaveBytecode** (`boolean`, default: `false`)
Adds bytecode as a comment in `Source` via `getscriptbytecode` (respects `DecompileIgnore`).

**BytecodeTimeout** (`number`, default: `3`)
Max seconds per `getscriptbytecode` call (`-1` = no timeout).

**DecompileIgnore** (`{Instance | string} | {[Instance | string]: boolean | {[string]: boolean}}`, default: `{TextChatService}`)
Skips decompiling matched instances, classes, or names.

**SourceCache** (`{[Instance]: string} | false`, default: `false`)
Uses custom source strings for specific scripts instead of decompiling.

**DecompileJobless** (`boolean`, default: `false`)
Uses only cached decompilations (enables `scriptcache`).

**scriptcache** (`boolean`, default: `true`)
Caches decompiled scripts across reloads when `getscriptbytecode` exists.

**RecoverScriptsFromAssets** (`boolean`, default: `true`)
Restores original published `Source` for asset-published scripts.

**IgnoreDefaultPlayerScripts** (`boolean`, default: `false`)
Skips default Roblox player scripts (`PlayerModule`, `BubbleChat`, `ChatScript`, `PlayerScriptsLoader`, `RbxCharacterSounds`).

## Aliases

### OptionsAliases (Old → New)
`AnonymousMode` → `Anonymous` | `Blacklist` → `IgnoreList` | `ClassIgnoreList` → `IgnoreList` | `Clipboard` → `CopyToClipboard` | `Compress` → `CompressionMode` | `Compression` → `CompressionMode` | `Debug` → `__DEBUG_MODE` | `DecompileScripts` → `Decompile` | `Decompiler` → `Decompile` | `DecompilerTimeout` → `DecompileTimeout` | `EmbedBytecode` → `SaveBytecode` | `FileName` → `FilePath` | `IgnoreArchivable` → `IgnoreNotArchivable` | `IgnoreClasses` → `IgnoreList` | `IgnoreDefaultProps` → `IgnoreDefaultProperties` | `IgnoreInstances` → `IgnoreList` | `IgnoreProperty` → `IgnoreProperties` | `IgnoreRobloxPlayerScripts` → `IgnoreDefaultPlayerScripts` | `InstanceIgnoreList` → `IgnoreList` | `InstancesBlacklist` → `IgnoreList` | `IsolatePlayerGui` → `IsolateLocalPlayer` | `LocalPlayer` → `IsolateLocalPlayer` | `Model` → `Object` | `NoXML` → `Binary` | `Path` → `FilePath` | `Players` → `IsolatePlayers` | `Progress` → `ShowStatus` | `Root` → `Object` | `SaveAsBinary` → `Binary` | `SaveCharacters` → `SavePlayerCharacters` | `SaveLocalPlayer` → `IsolateLocalPlayer` | `SaveModel` → `Object` | `SaveNil` → `NilInstances` | `SaveNilInstances` → `NilInstances` | `SaveNonCreatable` → `SaveNotCreatable` | `SavePlayerGui` → `IsolateLocalPlayer` | `SavePlayers` → `IsolatePlayers` | `SavePlayersData` → `IsolatePlayers` | `SaveScripts` → `Decompile` | `SaveStarterPlayer` → `IsolateStarterPlayer` | `ScriptDecompile` → `Decompile` | `ShowProgress` → `ShowStatus` | `Status` → `ShowStatus` | `StatusText` → `ShowStatus` | `UseDecompiler` → `Decompile` | `Verbose` → `__DEBUG_MODE` | `timeout` → `DecompileTimeout`

### OptionsAliasesInverse (Old → Flipped New)
`DisableCompression` → `CompressionMode` (`true` = `false`) | `NoDecompile` → `Decompile` | `noscripts` → `Decompile` (`true` = `false`) | `NullifyScripts` → `Decompile` | `Overwrite` → `AvoidFileOverwrite` (`true` = `false`) | `RemovePlayerCharacters` → `SavePlayerCharacters` | `RemovePlayers` → `IsolatePlayers` | `SkipScripts` → `Decompile` | `XML` → `Binary` (`true` = `false`)
