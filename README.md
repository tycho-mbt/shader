# laplaceliu/tycho_shader

> Part of the [Tycho](https://github.com/tycho-mbt/tycho) graphics stack — mounted there as the `shader/` submodule.

Optional shader compilation and asset loading helpers for the Tycho graphics stack:

- GLSL → SPIR-V compilation by invoking `glslangValidator` (`compile_shader`,
  `compile_shader_file`, `compile_shader_env`, `compile_shader_file_env`), with
  `ShaderStage` / `ShaderTarget` enums instead of raw `UInt32` magic numbers
- Slang → SPIR-V compilation by invoking `slangc` (`compile_slang`,
  `compile_slang_file`)
- `*_checked` variants raise `ShaderError` (`CompileFailed(stage, diagnostics)` /
  `SlangFailed(entry, diagnostics)`): the C shim keeps the last tool output, so
  `last_error()` and the raised payload carry the real compiler message instead
  of an empty array
- Binary `.spv` file loader (`load_spirv`)
- Pure-MoonBit SPIR-V bytecode reflector (`reflect_spirv` — extracts stage, vertex inputs, descriptor bindings, push constant size, MRT output count with zero external C deps)
- PPM (P6) / BMP image decoding to RGBA8 (`load_image`)
- Radiance `.hdr` decoding to linear `Float` RGB pixels (`load_hdr_image`)

Zero C link dependencies: compilers are resolved from `TYCHO_GLSLANG` / `TYCHO_SLANGC`,
beside the executable, or on `PATH`; image decoding and PNG encoding live in pure
MoonBit inside `laplaceliu/tycho_image`.
Decoupled from `laplaceliu/tycho_vulkan`, so core Vulkan users need neither
`libshaderc-dev` nor `libstb-dev`.

Runtime tools (only when you actually compile at runtime): `glslangValidator`
(`glslang-tools` on Debian/Ubuntu) and, for Slang, `slangc`.
