// THIS FILE IS GENERATED AUTOMATICALLY AND SHOULD NOT BE EDITED DIRECTLY.
part of '../sdl_shadercross.dart';

///
/// Initializes SDL_shadercross.
///
/// This must be called before using any other SDL_shadercross functions.
///
/// \returns true on success, false otherwise.
///
/// \threadsafety This should only be called once, from a single thread.
///
/// \since This function is available since SDL_shadercross 3.0.0.
///
/// \sa SDL_ShaderCross_Quit
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_ShaderCross_Init(void)
/// ```
///
/// See also:
/// - [SDL_ShaderCross_Init - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShaderCross_Init)
///
/// {@category shadercross}
bool sdlShaderCrossInit() {
  final sdlShaderCrossInitLookupFunction = _libShadercross
      .lookupFunction<Bool Function(), bool Function()>('SDL_ShaderCross_Init');
  return sdlShaderCrossInitLookupFunction();
}

///
/// Deinitializes SDL_shadercross.
///
/// This must be called last, when the app is done using SDL_shadercross.
///
/// \threadsafety This should only be called once, from a single thread.
///
/// \since This function is available since SDL_shadercross 3.0.0.
///
/// \sa SDL_ShaderCross_Init
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_ShaderCross_Quit(void)
/// ```
///
/// See also:
/// - [SDL_ShaderCross_Quit - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShaderCross_Quit)
///
/// {@category shadercross}
void sdlShaderCrossQuit() {
  final sdlShaderCrossQuitLookupFunction = _libShadercross
      .lookupFunction<Void Function(), void Function()>('SDL_ShaderCross_Quit');
  return sdlShaderCrossQuitLookupFunction();
}

///
/// Get the supported shader formats that SPIRV cross-compilation can output.
///
/// \returns GPU shader formats supported by SPIRV cross-compilation.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL_shadercross 3.0.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_GPUShaderFormat SDLCALL SDL_ShaderCross_GetSPIRVShaderFormats(void)
/// ```
///
/// See also:
/// - [SDL_ShaderCross_GetSPIRVShaderFormats - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShaderCross_GetSPIRVShaderFormats)
///
/// {@category shadercross}
int sdlShaderCrossGetSpirvShaderFormats() {
  final sdlShaderCrossGetSpirvShaderFormatsLookupFunction = _libShadercross
      .lookupFunction<Uint32 Function(), int Function()>(
        'SDL_ShaderCross_GetSPIRVShaderFormats',
      );
  return sdlShaderCrossGetSpirvShaderFormatsLookupFunction();
}

///
/// Transpile to MSL code from SPIRV code.
///
/// You must SDL_free the returned string once you are done with it.
///
/// These are the optional properties that can be used:
///
/// - `SDL_SHADERCROSS_PROP_SPIRV_MSL_VERSION_STRING`: specifies the MSL
/// version that should be emitted. Defaults to 1.2.0.
///
/// \param info a struct describing the shader to transpile.
/// \returns an SDL_malloc'd string containing MSL code.
///
/// \since This function is available since SDL_shadercross 3.0.0.
///
/// ```c
/// extern SDL_DECLSPEC void * SDLCALL SDL_ShaderCross_TranspileMSLFromSPIRV( const SDL_ShaderCross_SPIRV_Info *info)
/// ```
///
/// See also:
/// - [SDL_ShaderCross_TranspileMSLFromSPIRV - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShaderCross_TranspileMSLFromSPIRV)
///
/// {@category shadercross}
Pointer<Void> sdlShaderCrossTranspileMslFromSpirv(
  Pointer<SdlShaderCrossSpirvInfo> info,
) {
  final sdlShaderCrossTranspileMslFromSpirvLookupFunction = _libShadercross
      .lookupFunction<
        Pointer<Void> Function(Pointer<SdlShaderCrossSpirvInfo> info),
        Pointer<Void> Function(Pointer<SdlShaderCrossSpirvInfo> info)
      >('SDL_ShaderCross_TranspileMSLFromSPIRV');
  return sdlShaderCrossTranspileMslFromSpirvLookupFunction(info);
}

///
/// Transpile to HLSL code from SPIRV code.
///
/// You must SDL_free the returned string once you are done with it.
///
/// These are the optional properties that can be used:
///
/// - `SDL_SHADERCROSS_PROP_SPIRV_PSSL_COMPATIBILITY_BOOLEAN`: generates
/// PSSL-compatible shader.
///
/// \param info a struct describing the shader to transpile.
/// \returns an SDL_malloc'd string containing HLSL code.
///
/// \since This function is available since SDL_shadercross 3.0.0.
///
/// ```c
/// extern SDL_DECLSPEC void * SDLCALL SDL_ShaderCross_TranspileHLSLFromSPIRV( const SDL_ShaderCross_SPIRV_Info *info)
/// ```
///
/// See also:
/// - [SDL_ShaderCross_TranspileHLSLFromSPIRV - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShaderCross_TranspileHLSLFromSPIRV)
///
/// {@category shadercross}
Pointer<Void> sdlShaderCrossTranspileHlslFromSpirv(
  Pointer<SdlShaderCrossSpirvInfo> info,
) {
  final sdlShaderCrossTranspileHlslFromSpirvLookupFunction = _libShadercross
      .lookupFunction<
        Pointer<Void> Function(Pointer<SdlShaderCrossSpirvInfo> info),
        Pointer<Void> Function(Pointer<SdlShaderCrossSpirvInfo> info)
      >('SDL_ShaderCross_TranspileHLSLFromSPIRV');
  return sdlShaderCrossTranspileHlslFromSpirvLookupFunction(info);
}

///
/// Compile DXBC bytecode from SPIRV code.
///
/// You must SDL_free the returned buffer once you are done with it.
///
/// \param info a struct describing the shader to transpile.
/// \param size filled in with the bytecode buffer size.
/// \returns an SDL_malloc'd buffer containing DXBC bytecode.
///
/// \since This function is available since SDL_shadercross 3.0.0.
///
/// ```c
/// extern SDL_DECLSPEC void * SDLCALL SDL_ShaderCross_CompileDXBCFromSPIRV( const SDL_ShaderCross_SPIRV_Info *info, size_t *size)
/// ```
///
/// See also:
/// - [SDL_ShaderCross_CompileDXBCFromSPIRV - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShaderCross_CompileDXBCFromSPIRV)
///
/// {@category shadercross}
Pointer<Void> sdlShaderCrossCompileDxbcFromSpirv(
  Pointer<SdlShaderCrossSpirvInfo> info,
  Pointer<Size> size,
) {
  final sdlShaderCrossCompileDxbcFromSpirvLookupFunction = _libShadercross
      .lookupFunction<
        Pointer<Void> Function(
          Pointer<SdlShaderCrossSpirvInfo> info,
          Pointer<Size> size,
        ),
        Pointer<Void> Function(
          Pointer<SdlShaderCrossSpirvInfo> info,
          Pointer<Size> size,
        )
      >('SDL_ShaderCross_CompileDXBCFromSPIRV');
  return sdlShaderCrossCompileDxbcFromSpirvLookupFunction(info, size);
}

///
/// Compile DXIL bytecode from SPIRV code.
///
/// You must SDL_free the returned buffer once you are done with it.
///
/// \param info a struct describing the shader to transpile.
/// \param size filled in with the bytecode buffer size.
/// \returns an SDL_malloc'd buffer containing DXIL bytecode.
///
/// \since This function is available since SDL_shadercross 3.0.0.
///
/// ```c
/// extern SDL_DECLSPEC void * SDLCALL SDL_ShaderCross_CompileDXILFromSPIRV( const SDL_ShaderCross_SPIRV_Info *info, size_t *size)
/// ```
///
/// See also:
/// - [SDL_ShaderCross_CompileDXILFromSPIRV - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShaderCross_CompileDXILFromSPIRV)
///
/// {@category shadercross}
Pointer<Void> sdlShaderCrossCompileDxilFromSpirv(
  Pointer<SdlShaderCrossSpirvInfo> info,
  Pointer<Size> size,
) {
  final sdlShaderCrossCompileDxilFromSpirvLookupFunction = _libShadercross
      .lookupFunction<
        Pointer<Void> Function(
          Pointer<SdlShaderCrossSpirvInfo> info,
          Pointer<Size> size,
        ),
        Pointer<Void> Function(
          Pointer<SdlShaderCrossSpirvInfo> info,
          Pointer<Size> size,
        )
      >('SDL_ShaderCross_CompileDXILFromSPIRV');
  return sdlShaderCrossCompileDxilFromSpirvLookupFunction(info, size);
}

///
/// Compile an SDL GPU shader from SPIRV code.
///
/// If your shader source is HLSL, you should obtain SPIR-V bytecode from
/// SDL_ShaderCross_CompileSPIRVFromHLSL().
///
/// \param device the SDL GPU device.
/// \param info a struct describing the shader to transpile.
/// \param resource_info a struct describing resource info of the shader. Can
/// be obtained from
/// SDL_ShaderCross_ReflectGraphicsSPIRV().
/// \param props a properties object filled in with extra shader metadata.
/// \returns a compiled SDL_GPUShader.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL_shadercross 3.0.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_GPUShader * SDLCALL SDL_ShaderCross_CompileGraphicsShaderFromSPIRV( SDL_GPUDevice *device, const SDL_ShaderCross_SPIRV_Info *info, const SDL_ShaderCross_GraphicsShaderResourceInfo *resource_info, SDL_PropertiesID props)
/// ```
///
/// See also:
/// - [SDL_ShaderCross_CompileGraphicsShaderFromSPIRV - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShaderCross_CompileGraphicsShaderFromSPIRV)
///
/// {@category shadercross}
Pointer<SdlGpuShader> sdlShaderCrossCompileGraphicsShaderFromSpirv(
  Pointer<SdlGpuDevice> device,
  Pointer<SdlShaderCrossSpirvInfo> info,
  Pointer<SdlShaderCrossGraphicsShaderResourceInfo> resourceInfo,
  int props,
) {
  final sdlShaderCrossCompileGraphicsShaderFromSpirvLookupFunction =
      _libShadercross.lookupFunction<
        Pointer<SdlGpuShader> Function(
          Pointer<SdlGpuDevice> device,
          Pointer<SdlShaderCrossSpirvInfo> info,
          Pointer<SdlShaderCrossGraphicsShaderResourceInfo> resourceInfo,
          Uint32 props,
        ),
        Pointer<SdlGpuShader> Function(
          Pointer<SdlGpuDevice> device,
          Pointer<SdlShaderCrossSpirvInfo> info,
          Pointer<SdlShaderCrossGraphicsShaderResourceInfo> resourceInfo,
          int props,
        )
      >('SDL_ShaderCross_CompileGraphicsShaderFromSPIRV');
  return sdlShaderCrossCompileGraphicsShaderFromSpirvLookupFunction(
    device,
    info,
    resourceInfo,
    props,
  );
}

///
/// Compile an SDL GPU compute pipeline from SPIRV code.
///
/// If your shader source is HLSL, you should obtain SPIR-V bytecode from
/// SDL_ShaderCross_CompileSPIRVFromHLSL().
///
/// \param device the SDL GPU device.
/// \param info a struct describing the shader to transpile.
/// \param metadata a struct describing shader metadata. Can be obtained from
/// SDL_ShaderCross_ReflectComputeSPIRV().
/// \param props a properties object filled in with extra shader metadata.
/// \returns a compiled SDL_GPUComputePipeline.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL_shadercross 3.0.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_GPUComputePipeline * SDLCALL SDL_ShaderCross_CompileComputePipelineFromSPIRV( SDL_GPUDevice *device, const SDL_ShaderCross_SPIRV_Info *info, const SDL_ShaderCross_ComputePipelineMetadata *metadata, SDL_PropertiesID props)
/// ```
///
/// See also:
/// - [SDL_ShaderCross_CompileComputePipelineFromSPIRV - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShaderCross_CompileComputePipelineFromSPIRV)
///
/// {@category shadercross}
Pointer<SdlGpuComputePipeline> sdlShaderCrossCompileComputePipelineFromSpirv(
  Pointer<SdlGpuDevice> device,
  Pointer<SdlShaderCrossSpirvInfo> info,
  Pointer<SdlShaderCrossComputePipelineMetadata> metadata,
  int props,
) {
  final sdlShaderCrossCompileComputePipelineFromSpirvLookupFunction =
      _libShadercross.lookupFunction<
        Pointer<SdlGpuComputePipeline> Function(
          Pointer<SdlGpuDevice> device,
          Pointer<SdlShaderCrossSpirvInfo> info,
          Pointer<SdlShaderCrossComputePipelineMetadata> metadata,
          Uint32 props,
        ),
        Pointer<SdlGpuComputePipeline> Function(
          Pointer<SdlGpuDevice> device,
          Pointer<SdlShaderCrossSpirvInfo> info,
          Pointer<SdlShaderCrossComputePipelineMetadata> metadata,
          int props,
        )
      >('SDL_ShaderCross_CompileComputePipelineFromSPIRV');
  return sdlShaderCrossCompileComputePipelineFromSpirvLookupFunction(
    device,
    info,
    metadata,
    props,
  );
}

///
/// Reflect graphics shader info from SPIRV code.
///
/// If your shader source is HLSL, you should obtain SPIR-V bytecode from
/// SDL_ShaderCross_CompileSPIRVFromHLSL().
///
/// You must SDL_free the returned pointer when you are done with it.
///
/// \param bytecode the SPIRV bytecode.
/// \param bytecode_size the length of the SPIRV bytecode.
/// \param props a properties object filled in with extra shader metadata,
/// provided by the user.
/// \returns a metadata struct on success, NULL otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL_shadercross 3.0.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_ShaderCross_GraphicsShaderMetadata * SDLCALL SDL_ShaderCross_ReflectGraphicsSPIRV( const Uint8 *bytecode, size_t bytecode_size, SDL_PropertiesID props)
/// ```
///
/// See also:
/// - [SDL_ShaderCross_ReflectGraphicsSPIRV - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShaderCross_ReflectGraphicsSPIRV)
///
/// {@category shadercross}
Pointer<SdlShaderCrossGraphicsShaderMetadata>
sdlShaderCrossReflectGraphicsSpirv(
  Pointer<Uint8> bytecode,
  int bytecodeSize,
  int props,
) {
  final sdlShaderCrossReflectGraphicsSpirvLookupFunction = _libShadercross
      .lookupFunction<
        Pointer<SdlShaderCrossGraphicsShaderMetadata> Function(
          Pointer<Uint8> bytecode,
          Size bytecodeSize,
          Uint32 props,
        ),
        Pointer<SdlShaderCrossGraphicsShaderMetadata> Function(
          Pointer<Uint8> bytecode,
          int bytecodeSize,
          int props,
        )
      >('SDL_ShaderCross_ReflectGraphicsSPIRV');
  return sdlShaderCrossReflectGraphicsSpirvLookupFunction(
    bytecode,
    bytecodeSize,
    props,
  );
}

///
/// Reflect compute pipeline info from SPIRV code.
///
/// If your shader source is HLSL, you should obtain SPIR-V bytecode from
/// SDL_ShaderCross_CompileSPIRVFromHLSL().
///
/// You must SDL_free the returned pointer when you are done with it.
///
/// \param bytecode the SPIRV bytecode.
/// \param bytecode_size the length of the SPIRV bytecode.
/// \param props a properties object filled in with extra shader metadata,
/// provided by the user.
/// \returns a metadata struct on success, NULL otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL_shadercross 3.0.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_ShaderCross_ComputePipelineMetadata * SDLCALL SDL_ShaderCross_ReflectComputeSPIRV( const Uint8 *bytecode, size_t bytecode_size, SDL_PropertiesID props)
/// ```
///
/// See also:
/// - [SDL_ShaderCross_ReflectComputeSPIRV - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShaderCross_ReflectComputeSPIRV)
///
/// {@category shadercross}
Pointer<SdlShaderCrossComputePipelineMetadata>
sdlShaderCrossReflectComputeSpirv(
  Pointer<Uint8> bytecode,
  int bytecodeSize,
  int props,
) {
  final sdlShaderCrossReflectComputeSpirvLookupFunction = _libShadercross
      .lookupFunction<
        Pointer<SdlShaderCrossComputePipelineMetadata> Function(
          Pointer<Uint8> bytecode,
          Size bytecodeSize,
          Uint32 props,
        ),
        Pointer<SdlShaderCrossComputePipelineMetadata> Function(
          Pointer<Uint8> bytecode,
          int bytecodeSize,
          int props,
        )
      >('SDL_ShaderCross_ReflectComputeSPIRV');
  return sdlShaderCrossReflectComputeSpirvLookupFunction(
    bytecode,
    bytecodeSize,
    props,
  );
}

///
/// Get the supported shader formats that HLSL cross-compilation can output
///
/// \returns GPU shader formats supported by HLSL cross-compilation.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL_shadercross 3.0.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_GPUShaderFormat SDLCALL SDL_ShaderCross_GetHLSLShaderFormats(void)
/// ```
///
/// See also:
/// - [SDL_ShaderCross_GetHLSLShaderFormats - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShaderCross_GetHLSLShaderFormats)
///
/// {@category shadercross}
int sdlShaderCrossGetHlslShaderFormats() {
  final sdlShaderCrossGetHlslShaderFormatsLookupFunction = _libShadercross
      .lookupFunction<Uint32 Function(), int Function()>(
        'SDL_ShaderCross_GetHLSLShaderFormats',
      );
  return sdlShaderCrossGetHlslShaderFormatsLookupFunction();
}

///
/// Compile to DXBC bytecode from HLSL code via a SPIRV-Cross round trip.
///
/// You must SDL_free the returned buffer once you are done with it.
///
/// These are the optional properties that can be used:
///
/// - `SDL_SHADERCROSS_PROP_SHADER_DEBUG_ENABLE_BOOLEAN`: allows debug info to
/// be emitted when relevant. Should only be used with debugging tools like
/// Renderdoc.
/// - `SDL_SHADERCROSS_PROP_SHADER_DEBUG_NAME_STRING`: a UTF-8 name to be used
/// with the shader. Relevant for use with debugging tools like Renderdoc.
/// - `SDL_SHADERCROSS_PROP_SHADER_CULL_UNUSED_BINDINGS_BOOLEAN`: When true,
/// indicates that the compiler should cull unused shader resources. This
/// behavior is disabled by default.
/// - `SDL_SHADERCROSS_PROP_HLSL_SKIP_SPIRV_ROUNDTRIP_BOOLEAN`: When true, the
/// SPIRV roundtrip is skipped. This behavior is disabled by default. Do not
/// use this property if your shader uses Structured Buffers.
///
/// \param info a struct describing the shader to transpile.
/// \param size filled in with the bytecode buffer size.
/// \returns an SDL_malloc'd buffer containing DXBC bytecode.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL_shadercross 3.0.0.
///
/// ```c
/// extern SDL_DECLSPEC void * SDLCALL SDL_ShaderCross_CompileDXBCFromHLSL( const SDL_ShaderCross_HLSL_Info *info, size_t *size)
/// ```
///
/// See also:
/// - [SDL_ShaderCross_CompileDXBCFromHLSL - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShaderCross_CompileDXBCFromHLSL)
///
/// {@category shadercross}
Pointer<Void> sdlShaderCrossCompileDxbcFromHlsl(
  Pointer<SdlShaderCrossHlslInfo> info,
  Pointer<Size> size,
) {
  final sdlShaderCrossCompileDxbcFromHlslLookupFunction = _libShadercross
      .lookupFunction<
        Pointer<Void> Function(
          Pointer<SdlShaderCrossHlslInfo> info,
          Pointer<Size> size,
        ),
        Pointer<Void> Function(
          Pointer<SdlShaderCrossHlslInfo> info,
          Pointer<Size> size,
        )
      >('SDL_ShaderCross_CompileDXBCFromHLSL');
  return sdlShaderCrossCompileDxbcFromHlslLookupFunction(info, size);
}

///
/// Compile to DXIL bytecode from HLSL code via a SPIRV-Cross round trip.
///
/// You must SDL_free the returned buffer once you are done with it.
///
/// These are the optional properties that can be used:
///
/// - `SDL_SHADERCROSS_PROP_SHADER_DEBUG_ENABLE_BOOLEAN`: allows debug info to
/// be emitted when relevant. Should only be used with debugging tools like
/// Renderdoc.
/// - `SDL_SHADERCROSS_PROP_SHADER_DEBUG_NAME_STRING`: a UTF-8 name to be used
/// with the shader. Relevant for use with debugging tools like Renderdoc.
/// - `SDL_SHADERCROSS_PROP_SHADER_CULL_UNUSED_BINDINGS_BOOLEAN`: when true,
/// indicates that the compiler should cull unused shader resources. This
/// behavior is disabled by default.
/// - `SDL_SHADERCROSS_PROP_HLSL_SKIP_SPIRV_ROUNDTRIP_BOOLEAN`: when true, the
/// SPIRV roundtrip is skipped. This behavior is disabled by default. Do not
/// use this property if your shader uses Structured Buffers.
///
/// \param info a struct describing the shader to transpile.
/// \param size filled in with the bytecode buffer size.
/// \returns an SDL_malloc'd buffer containing DXIL bytecode.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL_shadercross 3.0.0.
///
/// ```c
/// extern SDL_DECLSPEC void * SDLCALL SDL_ShaderCross_CompileDXILFromHLSL( const SDL_ShaderCross_HLSL_Info *info, size_t *size)
/// ```
///
/// See also:
/// - [SDL_ShaderCross_CompileDXILFromHLSL - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShaderCross_CompileDXILFromHLSL)
///
/// {@category shadercross}
Pointer<Void> sdlShaderCrossCompileDxilFromHlsl(
  Pointer<SdlShaderCrossHlslInfo> info,
  Pointer<Size> size,
) {
  final sdlShaderCrossCompileDxilFromHlslLookupFunction = _libShadercross
      .lookupFunction<
        Pointer<Void> Function(
          Pointer<SdlShaderCrossHlslInfo> info,
          Pointer<Size> size,
        ),
        Pointer<Void> Function(
          Pointer<SdlShaderCrossHlslInfo> info,
          Pointer<Size> size,
        )
      >('SDL_ShaderCross_CompileDXILFromHLSL');
  return sdlShaderCrossCompileDxilFromHlslLookupFunction(info, size);
}

///
/// Compile to SPIRV bytecode from HLSL code.
///
/// You must SDL_free the returned buffer once you are done with it.
///
/// These are the optional properties that can be used:
///
/// - `SDL_SHADERCROSS_PROP_SHADER_DEBUG_ENABLE_BOOLEAN`: allows debug info to
/// be emitted when relevant. Should only be used with debugging tools like
/// Renderdoc.
/// - `SDL_SHADERCROSS_PROP_SHADER_DEBUG_NAME_STRING`: a UTF-8 name to be used
/// with the shader. Relevant for use with debugging tools like Renderdoc.
/// - `SDL_SHADERCROSS_PROP_SHADER_CULL_UNUSED_BINDINGS_BOOLEAN`: when true,
/// indicates that the compiler should cull unused shader resources. This
/// behavior is disabled by default.
///
/// \param info a struct describing the shader to transpile.
/// \param size filled in with the bytecode buffer size.
/// \returns an SDL_malloc'd buffer containing SPIRV bytecode.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL_shadercross 3.0.0.
///
/// \sa SDL_ShaderCross_CompileDXBCFromHLSL
/// \sa SDL_ShaderCross_CompileDXILFromHLSL
///
/// ```c
/// extern SDL_DECLSPEC void * SDLCALL SDL_ShaderCross_CompileSPIRVFromHLSL( const SDL_ShaderCross_HLSL_Info *info, size_t *size)
/// ```
///
/// See also:
/// - [SDL_ShaderCross_CompileSPIRVFromHLSL - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShaderCross_CompileSPIRVFromHLSL)
///
/// {@category shadercross}
Pointer<Void> sdlShaderCrossCompileSpirvFromHlsl(
  Pointer<SdlShaderCrossHlslInfo> info,
  Pointer<Size> size,
) {
  final sdlShaderCrossCompileSpirvFromHlslLookupFunction = _libShadercross
      .lookupFunction<
        Pointer<Void> Function(
          Pointer<SdlShaderCrossHlslInfo> info,
          Pointer<Size> size,
        ),
        Pointer<Void> Function(
          Pointer<SdlShaderCrossHlslInfo> info,
          Pointer<Size> size,
        )
      >('SDL_ShaderCross_CompileSPIRVFromHLSL');
  return sdlShaderCrossCompileSpirvFromHlslLookupFunction(info, size);
}
