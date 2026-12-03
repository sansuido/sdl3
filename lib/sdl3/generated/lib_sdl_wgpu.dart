// THIS FILE IS GENERATED AUTOMATICALLY AND SHOULD NOT BE EDITED DIRECTLY.
part of '../sdl_wgpu.dart';

///
/// Create a new WebGPU surface.
///
/// This will not configure the surface.
///
/// \param window the window which the surface will attach itself to.
/// \param instance a WebGPU instance.
/// \param surface a pointer to a WGPUSurface handle to output the newly
/// created WebGPU surface.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \since This is part of SDL PR #16020, and is therefore not available in
/// regular SDL.
///
/// \sa SDL_WGPU_DestroySurface
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_WGPU_CreateSurface(SDL_Window *window, WGPUInstance instance, WGPUSurface *surface)
/// ```
///
/// See also:
/// - [SDL_WGPU_CreateSurface - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_WGPU_CreateSurface)
///
/// {@category wgpu}
bool sdlWgpuCreateSurface(
  Pointer<SdlWindow> window,
  WgpuInstance instance,
  Pointer<WgpuSurface> surface,
) {
  final sdlWgpuCreateSurfaceLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlWindow> window,
          WgpuInstance instance,
          Pointer<WgpuSurface> surface,
        ),
        bool Function(
          Pointer<SdlWindow> window,
          WgpuInstance instance,
          Pointer<WgpuSurface> surface,
        )
      >('SDL_WGPU_CreateSurface');
  return sdlWgpuCreateSurfaceLookupFunction(window, instance, surface);
}

///
/// Destroy a WebGPU surface.
///
/// \param surface the surface to destroy.
///
/// \since This is part of SDL PR #16020, and is therefore not available in
/// regular SDL.
///
/// \sa SDL_WGPU_CreateSurface
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_WGPU_DestroySurface(WGPUSurface surface)
/// ```
///
/// See also:
/// - [SDL_WGPU_DestroySurface - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_WGPU_DestroySurface)
///
/// {@category wgpu}
void sdlWgpuDestroySurface(WgpuSurface surface) {
  final sdlWgpuDestroySurfaceLookupFunction = _libSdl
      .lookupFunction<
        Void Function(WgpuSurface surface),
        void Function(WgpuSurface surface)
      >('SDL_WGPU_DestroySurface');
  return sdlWgpuDestroySurfaceLookupFunction(surface);
}
