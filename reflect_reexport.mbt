// The SPIR-V reflector is pure MoonBit and now lives in `laplaceliu/tycho_shader/reflect`
// so the RHI type layer can use it without pulling in the glslang-backed foreign
// library. Re-exported here to keep `@shader.reflect_spirv` and friends working.
pub using @reflect {
  type ReflectedStage,
  type ReflectedDescriptorKind,
  type ReflectedVertexFormat,
  type ReflectedBinding,
  type ReflectedVertexInput,
  type SpirvReflection,
  reflect_spirv,
}
