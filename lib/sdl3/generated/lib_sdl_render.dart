// THIS FILE IS GENERATED AUTOMATICALLY AND SHOULD NOT BE EDITED DIRECTLY.
part of '../sdl_render.dart';

///
/// Get the number of 2D rendering drivers available for the current display.
///
/// A render driver is a set of code that handles rendering and texture
/// management on a particular display. Normally there is only one, but some
/// drivers may have several available with different capabilities.
///
/// There may be none if SDL was compiled without render support.
///
/// \returns the number of built in render drivers.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CreateRenderer
/// \sa SDL_GetRenderDriver
///
/// ```c
/// extern SDL_DECLSPEC int SDLCALL SDL_GetNumRenderDrivers(void)
/// ```
///
/// See also:
/// - [SDL_GetNumRenderDrivers - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetNumRenderDrivers)
///
/// {@category render}
int sdlGetNumRenderDrivers() {
  final sdlGetNumRenderDriversLookupFunction = _libSdl
      .lookupFunction<Int32 Function(), int Function()>(
        'SDL_GetNumRenderDrivers',
      );
  return sdlGetNumRenderDriversLookupFunction();
}

///
/// Use this function to get the name of a built in 2D rendering driver.
///
/// The list of rendering drivers is given in the order that they are normally
/// initialized by default; the drivers that seem more reasonable to choose
/// first (as far as the SDL developers believe) are earlier in the list.
///
/// The names of drivers are all simple, low-ASCII identifiers, like "opengl",
/// "direct3d12" or "metal". These never have Unicode characters, and are not
/// meant to be proper names.
///
/// \param index the index of the rendering driver; the value ranges from 0 to
/// SDL_GetNumRenderDrivers() - 1.
/// \returns the name of the rendering driver at the requested index, or NULL
/// if an invalid index was specified.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetNumRenderDrivers
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetRenderDriver(int index)
/// ```
///
/// See also:
/// - [SDL_GetRenderDriver - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderDriver)
///
/// {@category render}
String? sdlGetRenderDriver(int index) {
  final sdlGetRenderDriverLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(Int32 index),
        Pointer<ffi.Utf8> Function(int index)
      >('SDL_GetRenderDriver');
  final result = sdlGetRenderDriverLookupFunction(index);
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Create a window and default renderer.
///
/// \param title the title of the window, in UTF-8 encoding.
/// \param width the width of the window.
/// \param height the height of the window.
/// \param window_flags the flags used to create the window (see
/// SDL_CreateWindow()).
/// \param window a pointer filled with the window, or NULL on error.
/// \param renderer a pointer filled with the renderer, or NULL on error.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CreateRenderer
/// \sa SDL_CreateWindow
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_CreateWindowAndRenderer(const char *title, int width, int height, SDL_WindowFlags window_flags, SDL_Window **window, SDL_Renderer **renderer)
/// ```
///
/// See also:
/// - [SDL_CreateWindowAndRenderer - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CreateWindowAndRenderer)
///
/// {@category render}
bool sdlCreateWindowAndRenderer(
  String? title,
  int width,
  int height,
  int windowFlags,
  Pointer<Pointer<SdlWindow>> window,
  Pointer<Pointer<SdlRenderer>> renderer,
) {
  final sdlCreateWindowAndRendererLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<ffi.Utf8> title,
          Int32 width,
          Int32 height,
          Uint64 windowFlags,
          Pointer<Pointer<SdlWindow>> window,
          Pointer<Pointer<SdlRenderer>> renderer,
        ),
        bool Function(
          Pointer<ffi.Utf8> title,
          int width,
          int height,
          int windowFlags,
          Pointer<Pointer<SdlWindow>> window,
          Pointer<Pointer<SdlRenderer>> renderer,
        )
      >('SDL_CreateWindowAndRenderer');
  final titlePointer = title != null ? title.toNativeUtf8() : nullptr;
  final result = sdlCreateWindowAndRendererLookupFunction(
    titlePointer,
    width,
    height,
    windowFlags,
    window,
    renderer,
  );
  ffi.calloc.free(titlePointer);
  return result;
}

///
/// Create a 2D rendering context for a window.
///
/// If you want a specific renderer, you can specify its name here. A list of
/// available renderers can be obtained by calling SDL_GetRenderDriver()
/// multiple times, with indices from 0 to SDL_GetNumRenderDrivers()-1. If you
/// don't need a specific renderer, specify NULL and SDL will attempt to choose
/// the best option for you, based on what is available on the user's system.
///
/// If `name` is a comma-separated list, SDL will try each name, in the order
/// listed, until one succeeds or all of them fail.
///
/// By default the rendering size matches the window size in pixels, but you
/// can call SDL_SetRenderLogicalPresentation() to change the content size and
/// scaling options.
///
/// \param window the window where rendering is displayed.
/// \param name the name of the rendering driver to initialize, or NULL to let
/// SDL choose one.
/// \returns a valid rendering context or NULL if there was an error; call
/// SDL_GetError() for more information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CreateRendererWithProperties
/// \sa SDL_CreateSoftwareRenderer
/// \sa SDL_DestroyRenderer
/// \sa SDL_GetNumRenderDrivers
/// \sa SDL_GetRenderDriver
/// \sa SDL_GetRendererName
///
/// ```c
/// extern SDL_DECLSPEC SDL_Renderer * SDLCALL SDL_CreateRenderer(SDL_Window *window, const char *name)
/// ```
///
/// See also:
/// - [SDL_CreateRenderer - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CreateRenderer)
///
/// {@category render}
Pointer<SdlRenderer> sdlCreateRenderer(
  Pointer<SdlWindow> window,
  String? name,
) {
  final sdlCreateRendererLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlRenderer> Function(
          Pointer<SdlWindow> window,
          Pointer<ffi.Utf8> name,
        ),
        Pointer<SdlRenderer> Function(
          Pointer<SdlWindow> window,
          Pointer<ffi.Utf8> name,
        )
      >('SDL_CreateRenderer');
  final namePointer = name != null ? name.toNativeUtf8() : nullptr;
  final result = sdlCreateRendererLookupFunction(window, namePointer);
  ffi.calloc.free(namePointer);
  return result;
}

///
/// Create a 2D rendering context for a window, with the specified properties.
///
/// These are the supported properties:
///
/// - `SDL_PROP_RENDERER_CREATE_NAME_STRING`: the name of the rendering driver
/// to use, if a specific one is desired
/// - `SDL_PROP_RENDERER_CREATE_WINDOW_POINTER`: the window where rendering is
/// displayed, required if this isn't a software renderer using a surface
/// - `SDL_PROP_RENDERER_CREATE_SURFACE_POINTER`: the surface where rendering
/// is displayed, if you want a software renderer without a window
/// - `SDL_PROP_RENDERER_CREATE_OUTPUT_COLORSPACE_NUMBER`: an SDL_Colorspace
/// value describing the colorspace for output to the display, defaults to
/// SDL_COLORSPACE_SRGB. The direct3d11, direct3d12, and metal renderers
/// support SDL_COLORSPACE_SRGB_LINEAR, which is a linear color space and
/// supports HDR output. If you select SDL_COLORSPACE_SRGB_LINEAR, drawing
/// still uses the sRGB colorspace, but values can go beyond 1.0 and float
/// (linear) format textures can be used for HDR content.
/// - `SDL_PROP_RENDERER_CREATE_PRESENT_VSYNC_NUMBER`: non-zero if you want
/// present synchronized with the refresh rate. This property can take any
/// value that is supported by SDL_SetRenderVSync() for the renderer.
///
/// With the SDL GPU renderer (since SDL 3.4.0):
///
/// - `SDL_PROP_RENDERER_CREATE_GPU_DEVICE_POINTER`: the device to use with the
/// renderer, optional.
/// - `SDL_PROP_RENDERER_CREATE_GPU_SHADERS_SPIRV_BOOLEAN`: the app is able to
/// provide SPIR-V shaders to SDL_GPURenderState, optional.
/// - `SDL_PROP_RENDERER_CREATE_GPU_SHADERS_DXBC_BOOLEAN`: the app is able to
/// provide DXBC shaders to SDL_GPURenderState, optional. (since SDL 3.6.0)
/// - `SDL_PROP_RENDERER_CREATE_GPU_SHADERS_DXIL_BOOLEAN`: the app is able to
/// provide DXIL shaders to SDL_GPURenderState, optional.
/// - `SDL_PROP_RENDERER_CREATE_GPU_SHADERS_MSL_BOOLEAN`: the app is able to
/// provide MSL shaders to SDL_GPURenderState, optional.
/// - `SDL_PROP_RENDERER_CREATE_GPU_SHADERS_METALLIB_BOOLEAN`: the app is able
/// to provide metallib shaders to SDL_GPURenderState, optional. (since SDL
/// 3.6.0)
/// - `SDL_PROP_RENDERER_CREATE_GPU_SHADERS_PRIVATE_BOOLEAN`: the app is able
/// to provide shaders for an NDA'd platform to SDL_GPURenderState, optional.
/// (since SDL 3.6.0)
///
/// With the metal renderer:
///
/// - `SDL_PROP_RENDERER_CREATE_METAL_DEVICE_POINTER`: the MTLDevice to use
/// with the renderer, optional. (since SDL 3.6.0)
/// - `SDL_PROP_RENDERER_CREATE_METAL_COMMAND_QUEUE_POINTER`: the
/// MTLCommandQueue to use with the renderer, optional. If you set this
/// property it will implicitly set (and override)
/// `SDL_PROP_RENDERER_CREATE_METAL_DEVICE_POINTER`. (since SDL 3.6.0)
///
/// With the vulkan renderer:
///
/// - `SDL_PROP_RENDERER_CREATE_VULKAN_INSTANCE_POINTER`: the VkInstance to use
/// with the renderer, optional.
/// - `SDL_PROP_RENDERER_CREATE_VULKAN_SURFACE_NUMBER`: the VkSurfaceKHR to use
/// with the renderer, optional.
/// - `SDL_PROP_RENDERER_CREATE_VULKAN_PHYSICAL_DEVICE_POINTER`: the
/// VkPhysicalDevice to use with the renderer, optional.
/// - `SDL_PROP_RENDERER_CREATE_VULKAN_DEVICE_POINTER`: the VkDevice to use
/// with the renderer, optional.
/// - `SDL_PROP_RENDERER_CREATE_VULKAN_GRAPHICS_QUEUE_FAMILY_INDEX_NUMBER`: the
/// queue family index used for rendering.
/// - `SDL_PROP_RENDERER_CREATE_VULKAN_PRESENT_QUEUE_FAMILY_INDEX_NUMBER`: the
/// queue family index used for presentation.
///
/// \param props the properties to use.
/// \returns a valid rendering context or NULL if there was an error; call
/// SDL_GetError() for more information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CreateProperties
/// \sa SDL_CreateRenderer
/// \sa SDL_CreateSoftwareRenderer
/// \sa SDL_DestroyRenderer
/// \sa SDL_GetRendererName
///
/// ```c
/// extern SDL_DECLSPEC SDL_Renderer * SDLCALL SDL_CreateRendererWithProperties(SDL_PropertiesID props)
/// ```
///
/// See also:
/// - [SDL_CreateRendererWithProperties - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CreateRendererWithProperties)
///
/// {@category render}
Pointer<SdlRenderer> sdlCreateRendererWithProperties(int props) {
  final sdlCreateRendererWithPropertiesLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlRenderer> Function(Uint32 props),
        Pointer<SdlRenderer> Function(int props)
      >('SDL_CreateRendererWithProperties');
  return sdlCreateRendererWithPropertiesLookupFunction(props);
}

///
/// Create a 2D GPU rendering context.
///
/// The GPU device to use is passed in as a parameter. If this is NULL, then a
/// device will be created normally and can be retrieved using
/// SDL_GetGPURendererDevice().
///
/// The window to use is passed in as a parameter. If this is NULL, then this
/// will become an offscreen renderer. In that case, you should call
/// SDL_SetRenderTarget() to setup rendering to a texture, and then call
/// SDL_RenderPresent() normally to complete drawing a frame.
///
/// \param device the GPU device to use with the renderer, or NULL to create a
/// device.
/// \param window the window where rendering is displayed, or NULL to create an
/// offscreen renderer.
/// \returns a valid rendering context or NULL if there was an error; call
/// SDL_GetError() for more information.
///
/// \threadsafety If this function is called with a valid GPU device, it should
/// be called on the thread that created the device. If this
/// function is called with a valid window, it should be called
/// on the thread that created the window.
///
/// \since This function is available since SDL 3.4.0.
///
/// \sa SDL_CreateRendererWithProperties
/// \sa SDL_GetGPURendererDevice
/// \sa SDL_CreateGPUShader
/// \sa SDL_CreateGPURenderState
/// \sa SDL_SetGPURenderState
///
/// ```c
/// extern SDL_DECLSPEC SDL_Renderer * SDLCALL SDL_CreateGPURenderer(SDL_GPUDevice *device, SDL_Window *window)
/// ```
///
/// See also:
/// - [SDL_CreateGPURenderer - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CreateGPURenderer)
///
/// {@category render}
Pointer<SdlRenderer> sdlCreateGpuRenderer(
  Pointer<SdlGpuDevice> device,
  Pointer<SdlWindow> window,
) {
  final sdlCreateGpuRendererLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlRenderer> Function(
          Pointer<SdlGpuDevice> device,
          Pointer<SdlWindow> window,
        ),
        Pointer<SdlRenderer> Function(
          Pointer<SdlGpuDevice> device,
          Pointer<SdlWindow> window,
        )
      >('SDL_CreateGPURenderer');
  return sdlCreateGpuRendererLookupFunction(device, window);
}

///
/// Return the GPU device used by a renderer.
///
/// \param renderer the rendering context.
/// \returns the GPU device used by the renderer, or NULL if the renderer is
/// not a GPU renderer; call SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.4.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_GPUDevice * SDLCALL SDL_GetGPURendererDevice(SDL_Renderer *renderer)
/// ```
///
/// See also:
/// - [SDL_GetGPURendererDevice - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGPURendererDevice)
///
/// {@category render}
Pointer<SdlGpuDevice> sdlGetGpuRendererDevice(Pointer<SdlRenderer> renderer) {
  final sdlGetGpuRendererDeviceLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlGpuDevice> Function(Pointer<SdlRenderer> renderer),
        Pointer<SdlGpuDevice> Function(Pointer<SdlRenderer> renderer)
      >('SDL_GetGPURendererDevice');
  return sdlGetGpuRendererDeviceLookupFunction(renderer);
}

///
/// Create a 2D software rendering context for a surface.
///
/// Two other APIs which can be used to create SDL_Renderer:
/// SDL_CreateRenderer() and SDL_CreateWindowAndRenderer(). These can _also_
/// create a software renderer, but they are intended to be used with an
/// SDL_Window as the final destination and not an SDL_Surface.
///
/// \param surface the surface where rendering is done, may be NULL.
/// \returns a valid rendering context or NULL if there was an error; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_DestroyRenderer
/// \sa SDL_SetSoftwareRendererSurface
/// \sa SDL_SetSoftwareRendererWindow
///
/// ```c
/// extern SDL_DECLSPEC SDL_Renderer * SDLCALL SDL_CreateSoftwareRenderer(SDL_Surface *surface)
/// ```
///
/// See also:
/// - [SDL_CreateSoftwareRenderer - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CreateSoftwareRenderer)
///
/// {@category render}
Pointer<SdlRenderer> sdlCreateSoftwareRenderer(Pointer<SdlSurface> surface) {
  final sdlCreateSoftwareRendererLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlRenderer> Function(Pointer<SdlSurface> surface),
        Pointer<SdlRenderer> Function(Pointer<SdlSurface> surface)
      >('SDL_CreateSoftwareRenderer');
  return sdlCreateSoftwareRendererLookupFunction(surface);
}

///
/// Associate a software renderer with a window.
///
/// \param renderer the rendering context.
/// \param window the window where rendering is displayed.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should be called on the thread that created the
/// renderer.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_CreateSoftwareRenderer
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetSoftwareRendererWindow(SDL_Renderer *renderer, SDL_Window *window)
/// ```
///
/// See also:
/// - [SDL_SetSoftwareRendererWindow - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetSoftwareRendererWindow)
///
/// {@category render}
bool sdlSetSoftwareRendererWindow(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlWindow> window,
) {
  final sdlSetSoftwareRendererWindowLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlWindow> window),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlWindow> window)
      >('SDL_SetSoftwareRendererWindow');
  return sdlSetSoftwareRendererWindowLookupFunction(renderer, window);
}

///
/// Associate a software renderer with a surface.
///
/// \param renderer the rendering context.
/// \param surface the surface where rendering is done.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should be called on the thread that created the
/// renderer.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_CreateSoftwareRenderer
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetSoftwareRendererSurface(SDL_Renderer *renderer, SDL_Surface *surface)
/// ```
///
/// See also:
/// - [SDL_SetSoftwareRendererSurface - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetSoftwareRendererSurface)
///
/// {@category render}
bool sdlSetSoftwareRendererSurface(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlSurface> surface,
) {
  final sdlSetSoftwareRendererSurfaceLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlSurface> surface,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlSurface> surface,
        )
      >('SDL_SetSoftwareRendererSurface');
  return sdlSetSoftwareRendererSurfaceLookupFunction(renderer, surface);
}

///
/// Get the renderer associated with a window.
///
/// \param window the window to query.
/// \returns the rendering context on success or NULL on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_Renderer * SDLCALL SDL_GetRenderer(SDL_Window *window)
/// ```
///
/// See also:
/// - [SDL_GetRenderer - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderer)
///
/// {@category render}
Pointer<SdlRenderer> sdlGetRenderer(Pointer<SdlWindow> window) {
  final sdlGetRendererLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlRenderer> Function(Pointer<SdlWindow> window),
        Pointer<SdlRenderer> Function(Pointer<SdlWindow> window)
      >('SDL_GetRenderer');
  return sdlGetRendererLookupFunction(window);
}

///
/// Get the window associated with a renderer.
///
/// \param renderer the renderer to query.
/// \returns the window on success or NULL on failure; call SDL_GetError() for
/// more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_Window * SDLCALL SDL_GetRenderWindow(SDL_Renderer *renderer)
/// ```
///
/// See also:
/// - [SDL_GetRenderWindow - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderWindow)
///
/// {@category render}
Pointer<SdlWindow> sdlGetRenderWindow(Pointer<SdlRenderer> renderer) {
  final sdlGetRenderWindowLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlWindow> Function(Pointer<SdlRenderer> renderer),
        Pointer<SdlWindow> Function(Pointer<SdlRenderer> renderer)
      >('SDL_GetRenderWindow');
  return sdlGetRenderWindowLookupFunction(renderer);
}

///
/// Get the name of a renderer.
///
/// \param renderer the rendering context.
/// \returns the name of the selected renderer, or NULL on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CreateRenderer
/// \sa SDL_CreateRendererWithProperties
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetRendererName(SDL_Renderer *renderer)
/// ```
///
/// See also:
/// - [SDL_GetRendererName - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRendererName)
///
/// {@category render}
String? sdlGetRendererName(Pointer<SdlRenderer> renderer) {
  final sdlGetRendererNameLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(Pointer<SdlRenderer> renderer),
        Pointer<ffi.Utf8> Function(Pointer<SdlRenderer> renderer)
      >('SDL_GetRendererName');
  final result = sdlGetRendererNameLookupFunction(renderer);
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Get the properties associated with a renderer.
///
/// The following read-only properties are provided by SDL:
///
/// - `SDL_PROP_RENDERER_NAME_STRING`: the name of the rendering driver
/// - `SDL_PROP_RENDERER_WINDOW_POINTER`: the window where rendering is
/// displayed, if any
/// - `SDL_PROP_RENDERER_SURFACE_POINTER`: the surface where rendering is
/// displayed, if this is a software renderer without a window
/// - `SDL_PROP_RENDERER_VSYNC_NUMBER`: the current vsync setting
/// - `SDL_PROP_RENDERER_MAX_TEXTURE_SIZE_NUMBER`: the maximum texture width
/// and height
/// - `SDL_PROP_RENDERER_TEXTURE_FORMATS_POINTER`: a (const SDL_PixelFormat *)
/// array of pixel formats, terminated with SDL_PIXELFORMAT_UNKNOWN,
/// representing the available texture formats for this renderer.
/// - `SDL_PROP_RENDERER_TEXTURE_WRAPPING_BOOLEAN`: true if the renderer
/// supports SDL_TEXTURE_ADDRESS_WRAP on non-power-of-two textures.
/// - `SDL_PROP_RENDERER_OUTPUT_COLORSPACE_NUMBER`: an SDL_Colorspace value
/// describing the colorspace for output to the display, defaults to
/// SDL_COLORSPACE_SRGB.
/// - `SDL_PROP_RENDERER_HDR_ENABLED_BOOLEAN`: true if the output colorspace is
/// SDL_COLORSPACE_SRGB_LINEAR or SDL_COLORSPACE_HDR10 and the renderer has
/// HDR headroom. This property can change dynamically when
/// SDL_EVENT_WINDOW_HDR_STATE_CHANGED is sent or the HDR headroom is
/// adjusted with SDL_SetRenderHDRHeadroom().
/// - `SDL_PROP_RENDERER_SDR_WHITE_POINT_FLOAT`: the scale factor being applied
/// to color values so that 1.0 is displayed as SDR white. This property can
/// change dynamically when SDL_EVENT_WINDOW_HDR_STATE_CHANGED is sent.
/// - `SDL_PROP_RENDERER_HDR_HEADROOM_FLOAT`: the maximum brightness that can
/// be displayed, as a multiple of SDR white. When HDR is not enabled or
/// there is no additional headroom, this will be 1.0. This property can
/// change dynamically when SDL_EVENT_WINDOW_HDR_STATE_CHANGED is sent or the
/// value is set with SDL_SetRenderHDRHeadroom().
///
/// With the direct3d renderer:
///
/// - `SDL_PROP_RENDERER_D3D9_DEVICE_POINTER`: the IDirect3DDevice9 associated
/// with the renderer
///
/// With the direct3d11 renderer:
///
/// - `SDL_PROP_RENDERER_D3D11_DEVICE_POINTER`: the ID3D11Device associated
/// with the renderer
/// - `SDL_PROP_RENDERER_D3D11_SWAPCHAIN_POINTER`: the IDXGISwapChain1
/// associated with the renderer. This may change when the window is resized.
///
/// With the direct3d12 renderer:
///
/// - `SDL_PROP_RENDERER_D3D12_DEVICE_POINTER`: the ID3D12Device associated
/// with the renderer
/// - `SDL_PROP_RENDERER_D3D12_SWAPCHAIN_POINTER`: the IDXGISwapChain4
/// associated with the renderer.
/// - `SDL_PROP_RENDERER_D3D12_COMMAND_QUEUE_POINTER`: the ID3D12CommandQueue
/// associated with the renderer
///
/// With the metal renderer:
///
/// - `SDL_PROP_RENDERER_METAL_DEVICE_POINTER`: the MTLDevice associated with
/// the renderer (since SDL 3.6.0)
/// - `SDL_PROP_RENDERER_METAL_COMMAND_QUEUE_POINTER`: the MTLCommandQueue
/// associated with the renderer. Work submitted on this queue will be
/// ordered relative to other rendering. SDL_FlushRenderer() can be used to
/// guarantee the current rendering has been submitted. (since SDL 3.6.0)
///
/// With the vulkan renderer:
///
/// - `SDL_PROP_RENDERER_VULKAN_INSTANCE_POINTER`: the VkInstance associated
/// with the renderer
/// - `SDL_PROP_RENDERER_VULKAN_SURFACE_NUMBER`: the VkSurfaceKHR associated
/// with the renderer
/// - `SDL_PROP_RENDERER_VULKAN_PHYSICAL_DEVICE_POINTER`: the VkPhysicalDevice
/// associated with the renderer
/// - `SDL_PROP_RENDERER_VULKAN_DEVICE_POINTER`: the VkDevice associated with
/// the renderer
/// - `SDL_PROP_RENDERER_VULKAN_GRAPHICS_QUEUE_FAMILY_INDEX_NUMBER`: the queue
/// family index used for rendering
/// - `SDL_PROP_RENDERER_VULKAN_PRESENT_QUEUE_FAMILY_INDEX_NUMBER`: the queue
/// family index used for presentation
/// - `SDL_PROP_RENDERER_VULKAN_SWAPCHAIN_IMAGE_COUNT_NUMBER`: the number of
/// swapchain images, or potential frames in flight, used by the Vulkan
/// renderer
///
/// With the gpu renderer:
///
/// - `SDL_PROP_RENDERER_GPU_DEVICE_POINTER`: the SDL_GPUDevice associated with
/// the renderer
///
/// \param renderer the rendering context.
/// \returns a valid property ID on success or 0 on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_PropertiesID SDLCALL SDL_GetRendererProperties(SDL_Renderer *renderer)
/// ```
///
/// See also:
/// - [SDL_GetRendererProperties - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRendererProperties)
///
/// {@category render}
int sdlGetRendererProperties(Pointer<SdlRenderer> renderer) {
  final sdlGetRendererPropertiesLookupFunction = _libSdl
      .lookupFunction<
        Uint32 Function(Pointer<SdlRenderer> renderer),
        int Function(Pointer<SdlRenderer> renderer)
      >('SDL_GetRendererProperties');
  return sdlGetRendererPropertiesLookupFunction(renderer);
}

///
/// Get the output size in pixels of a rendering context.
///
/// This returns the true output size in pixels, ignoring any render targets or
/// logical size and presentation.
///
/// For the output size of the current rendering target, with logical size
/// adjustments, use SDL_GetCurrentRenderOutputSize() instead.
///
/// \param renderer the rendering context.
/// \param w a pointer filled in with the width in pixels.
/// \param h a pointer filled in with the height in pixels.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetCurrentRenderOutputSize
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderOutputSize(SDL_Renderer *renderer, int *w, int *h)
/// ```
///
/// See also:
/// - [SDL_GetRenderOutputSize - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderOutputSize)
///
/// {@category render}
bool sdlGetRenderOutputSize(
  Pointer<SdlRenderer> renderer,
  Pointer<Int32> w,
  Pointer<Int32> h,
) {
  final sdlGetRenderOutputSizeLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<Int32> w,
          Pointer<Int32> h,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<Int32> w,
          Pointer<Int32> h,
        )
      >('SDL_GetRenderOutputSize');
  return sdlGetRenderOutputSizeLookupFunction(renderer, w, h);
}

///
/// Get the current output size in pixels of a rendering context.
///
/// If a rendering target is active, this will return the size of the rendering
/// target in pixels, otherwise return the value of SDL_GetRenderOutputSize().
///
/// Rendering target or not, the output will be adjusted by the current logical
/// presentation state, dictated by SDL_SetRenderLogicalPresentation().
///
/// \param renderer the rendering context.
/// \param w a pointer filled in with the current width.
/// \param h a pointer filled in with the current height.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderOutputSize
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetCurrentRenderOutputSize(SDL_Renderer *renderer, int *w, int *h)
/// ```
///
/// See also:
/// - [SDL_GetCurrentRenderOutputSize - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetCurrentRenderOutputSize)
///
/// {@category render}
bool sdlGetCurrentRenderOutputSize(
  Pointer<SdlRenderer> renderer,
  Pointer<Int32> w,
  Pointer<Int32> h,
) {
  final sdlGetCurrentRenderOutputSizeLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<Int32> w,
          Pointer<Int32> h,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<Int32> w,
          Pointer<Int32> h,
        )
      >('SDL_GetCurrentRenderOutputSize');
  return sdlGetCurrentRenderOutputSizeLookupFunction(renderer, w, h);
}

///
/// Create a texture for a rendering context.
///
/// The contents of a texture when first created are not defined.
///
/// \param renderer the rendering context.
/// \param format one of the enumerated values in SDL_PixelFormat.
/// \param access one of the enumerated values in SDL_TextureAccess.
/// \param w the width of the texture in pixels.
/// \param h the height of the texture in pixels.
/// \returns the created texture or NULL on failure; call SDL_GetError() for
/// more information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CreateTextureFromSurface
/// \sa SDL_CreateTextureWithProperties
/// \sa SDL_DestroyTexture
/// \sa SDL_GetTextureSize
/// \sa SDL_UpdateTexture
///
/// ```c
/// extern SDL_DECLSPEC SDL_Texture * SDLCALL SDL_CreateTexture(SDL_Renderer *renderer, SDL_PixelFormat format, SDL_TextureAccess access, int w, int h)
/// ```
///
/// See also:
/// - [SDL_CreateTexture - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CreateTexture)
///
/// {@category render}
Pointer<SdlTexture> sdlCreateTexture(
  Pointer<SdlRenderer> renderer,
  int format,
  int access,
  int w,
  int h,
) {
  final sdlCreateTextureLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTexture> Function(
          Pointer<SdlRenderer> renderer,
          Int32 format,
          Int32 access,
          Int32 w,
          Int32 h,
        ),
        Pointer<SdlTexture> Function(
          Pointer<SdlRenderer> renderer,
          int format,
          int access,
          int w,
          int h,
        )
      >('SDL_CreateTexture');
  return sdlCreateTextureLookupFunction(renderer, format, access, w, h);
}

///
/// Create a texture from an existing surface.
///
/// The surface is not modified or freed by this function.
///
/// The SDL_TextureAccess hint for the created texture is
/// `SDL_TEXTUREACCESS_STATIC`.
///
/// The pixel format of the created texture may be different from the pixel
/// format of the surface, and can be queried using the
/// SDL_PROP_TEXTURE_FORMAT_NUMBER property.
///
/// \param renderer the rendering context.
/// \param surface the SDL_Surface structure containing pixel data used to fill
/// the texture.
/// \returns the created texture or NULL on failure; call SDL_GetError() for
/// more information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CreateTexture
/// \sa SDL_CreateTextureWithProperties
/// \sa SDL_DestroyTexture
///
/// ```c
/// extern SDL_DECLSPEC SDL_Texture * SDLCALL SDL_CreateTextureFromSurface(SDL_Renderer *renderer, SDL_Surface *surface)
/// ```
///
/// See also:
/// - [SDL_CreateTextureFromSurface - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CreateTextureFromSurface)
///
/// {@category render}
Pointer<SdlTexture> sdlCreateTextureFromSurface(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlSurface> surface,
) {
  final sdlCreateTextureFromSurfaceLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTexture> Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlSurface> surface,
        ),
        Pointer<SdlTexture> Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlSurface> surface,
        )
      >('SDL_CreateTextureFromSurface');
  return sdlCreateTextureFromSurfaceLookupFunction(renderer, surface);
}

///
/// Create a texture for a rendering context with the specified properties.
///
/// These are the supported properties:
///
/// - `SDL_PROP_TEXTURE_CREATE_COLORSPACE_NUMBER`: an SDL_Colorspace value
/// describing the texture colorspace, defaults to SDL_COLORSPACE_SRGB_LINEAR
/// for floating point textures, SDL_COLORSPACE_HDR10 for 10-bit textures,
/// SDL_COLORSPACE_SRGB for other RGB textures and SDL_COLORSPACE_JPEG for
/// YUV textures.
/// - `SDL_PROP_TEXTURE_CREATE_FORMAT_NUMBER`: one of the enumerated values in
/// SDL_PixelFormat, defaults to the best RGBA format for the renderer
/// - `SDL_PROP_TEXTURE_CREATE_ACCESS_NUMBER`: one of the enumerated values in
/// SDL_TextureAccess, defaults to SDL_TEXTUREACCESS_STATIC
/// - `SDL_PROP_TEXTURE_CREATE_WIDTH_NUMBER`: the width of the texture in
/// pixels, required
/// - `SDL_PROP_TEXTURE_CREATE_HEIGHT_NUMBER`: the height of the texture in
/// pixels, required
/// - `SDL_PROP_TEXTURE_CREATE_PALETTE_POINTER`: an SDL_Palette to use with
/// palettized texture formats. This can be set later with
/// SDL_SetTexturePalette()
/// - `SDL_PROP_TEXTURE_CREATE_SDR_WHITE_POINT_FLOAT`: for HDR10 and floating
/// point textures, this defines the value of 100% diffuse white, with higher
/// values being displayed in the High Dynamic Range headroom. For HDR10
/// textures this is in nits and defaults to 203. For floating point textures
/// this is a linear value and defaults to 1.0.
/// - `SDL_PROP_TEXTURE_CREATE_HDR_HEADROOM_FLOAT`: for HDR10 and floating
/// point textures, this defines the maximum dynamic range used by the
/// content, as a multiple of the SDR white point. This would be equivalent
/// to maxCLL / SDL_PROP_TEXTURE_CREATE_SDR_WHITE_POINT_FLOAT for HDR10
/// content. If this is defined and larger than the output HDR headroom, the
/// content will be tone mapped to fit.
///
/// With the direct3d11 renderer:
///
/// - `SDL_PROP_TEXTURE_CREATE_D3D11_TEXTURE_POINTER`: the ID3D11Texture2D
/// associated with the texture, if you want to wrap an existing texture.
/// - `SDL_PROP_TEXTURE_CREATE_D3D11_TEXTURE_U_POINTER`: the ID3D11Texture2D
/// associated with the U plane of a YUV texture, if you want to wrap an
/// existing texture.
/// - `SDL_PROP_TEXTURE_CREATE_D3D11_TEXTURE_V_POINTER`: the ID3D11Texture2D
/// associated with the V plane of a YUV texture, if you want to wrap an
/// existing texture.
///
/// With the direct3d12 renderer:
///
/// - `SDL_PROP_TEXTURE_CREATE_D3D12_TEXTURE_POINTER`: the ID3D12Resource
/// associated with the texture, if you want to wrap an existing texture.
/// - `SDL_PROP_TEXTURE_CREATE_D3D12_TEXTURE_U_POINTER`: the ID3D12Resource
/// associated with the U plane of a YUV texture, if you want to wrap an
/// existing texture.
/// - `SDL_PROP_TEXTURE_CREATE_D3D12_TEXTURE_V_POINTER`: the ID3D12Resource
/// associated with the V plane of a YUV texture, if you want to wrap an
/// existing texture.
///
/// With the metal renderer:
///
/// - `SDL_PROP_TEXTURE_CREATE_METAL_PIXELBUFFER_POINTER`: the CVPixelBufferRef
/// associated with the texture, if you want to create a texture from an
/// existing pixel buffer.
/// - `SDL_PROP_TEXTURE_CREATE_METAL_TEXTURE_POINTER`: the MTLTexture
/// associated with the texture, if you want to wrap an existing texture.
/// (since SDL 3.6.0)
/// - `SDL_PROP_TEXTURE_CREATE_METAL_TEXTURE_UV_POINTER`: the MTLTexture
/// associated with the UV plane of an NV12 texture, if you want to wrap an
/// existing texture. (since SDL 3.6.0)
/// - `SDL_PROP_TEXTURE_CREATE_METAL_TEXTURE_U_POINTER`: the MTLTexture
/// associated with the U plane of a YUV texture, if you want to wrap an
/// existing texture. (since SDL 3.6.0)
/// - `SDL_PROP_TEXTURE_CREATE_METAL_TEXTURE_V_POINTER`: the MTLTexture
/// associated with the V plane of a YUV texture, if you want to wrap an
/// existing texture. (since SDL 3.6.0)
/// - `SDL_PROP_TEXTURE_CREATE_METAL_TEXTURE_USAGE_NUMBER`: any additional
/// MTLTextureUsage that this texture should have, defaults to 0. (since SDL
/// 3.6.0)
///
/// With the opengl renderer:
///
/// - `SDL_PROP_TEXTURE_CREATE_OPENGL_TEXTURE_NUMBER`: the GLuint texture
/// associated with the texture, if you want to wrap an existing texture.
/// - `SDL_PROP_TEXTURE_CREATE_OPENGL_TEXTURE_UV_NUMBER`: the GLuint texture
/// associated with the UV plane of an NV12 texture, if you want to wrap an
/// existing texture.
/// - `SDL_PROP_TEXTURE_CREATE_OPENGL_TEXTURE_U_NUMBER`: the GLuint texture
/// associated with the U plane of a YUV texture, if you want to wrap an
/// existing texture.
/// - `SDL_PROP_TEXTURE_CREATE_OPENGL_TEXTURE_V_NUMBER`: the GLuint texture
/// associated with the V plane of a YUV texture, if you want to wrap an
/// existing texture.
///
/// With the opengles2 renderer:
///
/// - `SDL_PROP_TEXTURE_CREATE_OPENGLES2_TEXTURE_NUMBER`: the GLuint texture
/// associated with the texture, if you want to wrap an existing texture.
/// - `SDL_PROP_TEXTURE_CREATE_OPENGLES2_TEXTURE_UV_NUMBER`: the GLuint texture
/// associated with the UV plane of an NV12 texture, if you want to wrap an
/// existing texture.
/// - `SDL_PROP_TEXTURE_CREATE_OPENGLES2_TEXTURE_U_NUMBER`: the GLuint texture
/// associated with the U plane of a YUV texture, if you want to wrap an
/// existing texture.
/// - `SDL_PROP_TEXTURE_CREATE_OPENGLES2_TEXTURE_V_NUMBER`: the GLuint texture
/// associated with the V plane of a YUV texture, if you want to wrap an
/// existing texture.
///
/// With the vulkan renderer:
///
/// - `SDL_PROP_TEXTURE_CREATE_VULKAN_TEXTURE_NUMBER`: the VkImage associated
/// with the texture, if you want to wrap an existing texture. For NV12 style
/// textures this can be a single two plane VkImage holding both the Y and UV
/// planes, and for YUV style textures it is the VkImage holding the Y plane.
/// - `SDL_PROP_TEXTURE_CREATE_VULKAN_TEXTURE_UV_NUMBER`: the VkImage
/// associated with the UV plane of an NV12 texture, if you want to wrap an
/// existing texture. (since SDL 3.6.0)
/// - `SDL_PROP_TEXTURE_CREATE_VULKAN_TEXTURE_U_NUMBER`: the VkImage associated
/// with the U plane of a YUV texture, if you want to wrap an existing
/// texture. (since SDL 3.6.0)
/// - `SDL_PROP_TEXTURE_CREATE_VULKAN_TEXTURE_V_NUMBER`: the VkImage associated
/// with the V plane of a YUV texture, if you want to wrap an existing
/// texture. (since SDL 3.6.0)
/// - `SDL_PROP_TEXTURE_CREATE_VULKAN_LAYOUT_NUMBER`: the VkImageLayout for the
/// VkImage, defaults to VK_IMAGE_LAYOUT_SHADER_READ_ONLY_OPTIMAL.
/// - `SDL_PROP_TEXTURE_CREATE_VULKAN_USAGE_NUMBER`: additional VK_IMAGE_USAGE
/// bits that should be used when creating the texture. VkImage, defaults to
/// VK_IMAGE_LAYOUT_SHADER_READ_ONLY_OPTIMAL. (since SDL 3.6.0)
/// - `SDL_PROP_TEXTURE_CREATE_VULKAN_ANDROID_HARDWARE_BUFFER_POINTER`: the
/// AHardwareBuffer to sample from, if you want to use an existing Android
/// hardware buffer as the texture. You must use SDL_PIXELFORMAT_EXTERNAL_OES
/// for the texture format. You can't directly update the texture or use it
/// as a render target. If the Android buffer contents change, you must
/// recreate the texture to pick up the changes. The texture holds a
/// reference to the buffer, so you can release your own reference once the
/// texture has been created. (since SDL 3.6.0)
///
/// With the GPU renderer:
///
/// - `SDL_PROP_TEXTURE_CREATE_GPU_TEXTURE_POINTER`: the SDL_GPUTexture
/// associated with the texture, if you want to wrap an existing texture.
/// - `SDL_PROP_TEXTURE_CREATE_GPU_TEXTURE_UV_NUMBER`: the SDL_GPUTexture
/// associated with the UV plane of an NV12 texture, if you want to wrap an
/// existing texture.
/// - `SDL_PROP_TEXTURE_CREATE_GPU_TEXTURE_U_NUMBER`: the SDL_GPUTexture
/// associated with the U plane of a YUV texture, if you want to wrap an
/// existing texture.
/// - `SDL_PROP_TEXTURE_CREATE_GPU_TEXTURE_V_NUMBER`: the SDL_GPUTexture
/// associated with the V plane of a YUV texture, if you want to wrap an
/// existing texture.
///
/// \param renderer the rendering context.
/// \param props the properties to use.
/// \returns the created texture or NULL on failure; call SDL_GetError() for
/// more information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CreateProperties
/// \sa SDL_CreateTexture
/// \sa SDL_CreateTextureFromSurface
/// \sa SDL_DestroyTexture
/// \sa SDL_GetTextureSize
/// \sa SDL_UpdateTexture
///
/// ```c
/// extern SDL_DECLSPEC SDL_Texture * SDLCALL SDL_CreateTextureWithProperties(SDL_Renderer *renderer, SDL_PropertiesID props)
/// ```
///
/// See also:
/// - [SDL_CreateTextureWithProperties - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CreateTextureWithProperties)
///
/// {@category render}
Pointer<SdlTexture> sdlCreateTextureWithProperties(
  Pointer<SdlRenderer> renderer,
  int props,
) {
  final sdlCreateTextureWithPropertiesLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTexture> Function(
          Pointer<SdlRenderer> renderer,
          Uint32 props,
        ),
        Pointer<SdlTexture> Function(Pointer<SdlRenderer> renderer, int props)
      >('SDL_CreateTextureWithProperties');
  return sdlCreateTextureWithPropertiesLookupFunction(renderer, props);
}

///
/// Get the properties associated with a texture.
///
/// The following read-only properties are provided by SDL:
///
/// - `SDL_PROP_TEXTURE_COLORSPACE_NUMBER`: an SDL_Colorspace value describing
/// the texture colorspace.
/// - `SDL_PROP_TEXTURE_FORMAT_NUMBER`: one of the enumerated values in
/// SDL_PixelFormat.
/// - `SDL_PROP_TEXTURE_ACCESS_NUMBER`: one of the enumerated values in
/// SDL_TextureAccess.
/// - `SDL_PROP_TEXTURE_WIDTH_NUMBER`: the width of the texture in pixels.
/// - `SDL_PROP_TEXTURE_HEIGHT_NUMBER`: the height of the texture in pixels.
/// - `SDL_PROP_TEXTURE_SDR_WHITE_POINT_FLOAT`: for HDR10 and floating point
/// textures, this defines the value of 100% diffuse white, with higher
/// values being displayed in the High Dynamic Range headroom. For HDR10
/// textures this is in nits and defaults to 203. For floating point textures
/// this is a linear value and defaults to 1.0.
/// - `SDL_PROP_TEXTURE_HDR_HEADROOM_FLOAT`: for HDR10 and floating point
/// textures, this defines the maximum dynamic range used by the content, as
/// a multiple of the SDR white point. If this is defined and larger than the
/// output HDR headroom, the content will be tone mapped to fit. This
/// defaults to 1.0 for SDR textures, and there is no default (and no tone
/// mapping) for floating point and HDR10 textures.
///
/// With the direct3d11 renderer:
///
/// - `SDL_PROP_TEXTURE_D3D11_TEXTURE_POINTER`: the ID3D11Texture2D associated
/// with the texture
/// - `SDL_PROP_TEXTURE_D3D11_TEXTURE_U_POINTER`: the ID3D11Texture2D
/// associated with the U plane of a YUV texture
/// - `SDL_PROP_TEXTURE_D3D11_TEXTURE_V_POINTER`: the ID3D11Texture2D
/// associated with the V plane of a YUV texture
///
/// With the direct3d12 renderer:
///
/// - `SDL_PROP_TEXTURE_D3D12_TEXTURE_POINTER`: the ID3D12Resource associated
/// with the texture
/// - `SDL_PROP_TEXTURE_D3D12_TEXTURE_U_POINTER`: the ID3D12Resource associated
/// with the U plane of a YUV texture
/// - `SDL_PROP_TEXTURE_D3D12_TEXTURE_V_POINTER`: the ID3D12Resource associated
/// with the V plane of a YUV texture
///
/// With the metal renderer:
///
/// - `SDL_PROP_TEXTURE_METAL_TEXTURE_POINTER`: the MTLTexture associated with
/// the texture (since SDL 3.6.0)
/// - `SDL_PROP_TEXTURE_METAL_TEXTURE_UV_POINTER`: the MTLTexture associated
/// with the UV plane of an NV12 texture (since SDL 3.6.0)
/// - `SDL_PROP_TEXTURE_METAL_TEXTURE_U_POINTER`: the MTLTexture associated
/// with the U plane of a YUV texture style texture (since SDL 3.6.0)
/// - `SDL_PROP_TEXTURE_METAL_TEXTURE_V_POINTER`: the MTLTexture associated
/// with the V plane of a YUV texture (since SDL 3.6.0)
///
/// With the vulkan renderer:
///
/// - `SDL_PROP_TEXTURE_VULKAN_TEXTURE_NUMBER`: the VkImage associated with the
/// texture. For NV12 style textures this is the single two plane VkImage
/// holding both the Y and UV planes, and for YUV style textures it is the
/// VkImage holding the Y plane.
/// - `SDL_PROP_TEXTURE_VULKAN_TEXTURE_UV_NUMBER`: the VkImage associated with
/// the UV plane of an NV12 texture, if it was created with separate planes.
/// (since SDL 3.6.0)
/// - `SDL_PROP_TEXTURE_VULKAN_TEXTURE_U_NUMBER`: the VkImage associated with
/// the U plane of a YUV texture (since SDL 3.6.0)
/// - `SDL_PROP_TEXTURE_VULKAN_TEXTURE_V_NUMBER`: the VkImage associated with
/// the V plane of a YUV texture (since SDL 3.6.0)
///
/// With the opengl renderer:
///
/// - `SDL_PROP_TEXTURE_OPENGL_TEXTURE_NUMBER`: the GLuint texture associated
/// with the texture
/// - `SDL_PROP_TEXTURE_OPENGL_TEXTURE_UV_NUMBER`: the GLuint texture
/// associated with the UV plane of an NV12 texture
/// - `SDL_PROP_TEXTURE_OPENGL_TEXTURE_U_NUMBER`: the GLuint texture associated
/// with the U plane of a YUV texture
/// - `SDL_PROP_TEXTURE_OPENGL_TEXTURE_V_NUMBER`: the GLuint texture associated
/// with the V plane of a YUV texture
/// - `SDL_PROP_TEXTURE_OPENGL_TEXTURE_TARGET_NUMBER`: the GLenum for the
/// texture target (`GL_TEXTURE_2D`, `GL_TEXTURE_RECTANGLE_ARB`, etc)
/// - `SDL_PROP_TEXTURE_OPENGL_TEX_W_FLOAT`: the texture coordinate width of
/// the texture (0.0 - 1.0)
/// - `SDL_PROP_TEXTURE_OPENGL_TEX_H_FLOAT`: the texture coordinate height of
/// the texture (0.0 - 1.0)
///
/// With the opengles2 renderer:
///
/// - `SDL_PROP_TEXTURE_OPENGLES2_TEXTURE_NUMBER`: the GLuint texture
/// associated with the texture
/// - `SDL_PROP_TEXTURE_OPENGLES2_TEXTURE_UV_NUMBER`: the GLuint texture
/// associated with the UV plane of an NV12 texture
/// - `SDL_PROP_TEXTURE_OPENGLES2_TEXTURE_U_NUMBER`: the GLuint texture
/// associated with the U plane of a YUV texture
/// - `SDL_PROP_TEXTURE_OPENGLES2_TEXTURE_V_NUMBER`: the GLuint texture
/// associated with the V plane of a YUV texture
/// - `SDL_PROP_TEXTURE_OPENGLES2_TEXTURE_TARGET_NUMBER`: the GLenum for the
/// texture target (`GL_TEXTURE_2D`, `GL_TEXTURE_EXTERNAL_OES`, etc)
///
/// With the gpu renderer:
///
/// - `SDL_PROP_TEXTURE_GPU_TEXTURE_POINTER`: the SDL_GPUTexture associated
/// with the texture
/// - `SDL_PROP_TEXTURE_GPU_TEXTURE_UV_POINTER`: the SDL_GPUTexture associated
/// with the UV plane of an NV12 texture
/// - `SDL_PROP_TEXTURE_GPU_TEXTURE_U_POINTER`: the SDL_GPUTexture associated
/// with the U plane of a YUV texture
/// - `SDL_PROP_TEXTURE_GPU_TEXTURE_V_POINTER`: the SDL_GPUTexture associated
/// with the V plane of a YUV texture
///
/// \param texture the texture to query.
/// \returns a valid property ID on success or 0 on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_PropertiesID SDLCALL SDL_GetTextureProperties(SDL_Texture *texture)
/// ```
///
/// See also:
/// - [SDL_GetTextureProperties - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTextureProperties)
///
/// {@category render}
int sdlGetTextureProperties(Pointer<SdlTexture> texture) {
  final sdlGetTexturePropertiesLookupFunction = _libSdl
      .lookupFunction<
        Uint32 Function(Pointer<SdlTexture> texture),
        int Function(Pointer<SdlTexture> texture)
      >('SDL_GetTextureProperties');
  return sdlGetTexturePropertiesLookupFunction(texture);
}

///
/// Get the renderer that created an SDL_Texture.
///
/// \param texture the texture to query.
/// \returns a pointer to the SDL_Renderer that created the texture, or NULL on
/// failure; call SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_Renderer * SDLCALL SDL_GetRendererFromTexture(SDL_Texture *texture)
/// ```
///
/// See also:
/// - [SDL_GetRendererFromTexture - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRendererFromTexture)
///
/// {@category render}
Pointer<SdlRenderer> sdlGetRendererFromTexture(Pointer<SdlTexture> texture) {
  final sdlGetRendererFromTextureLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlRenderer> Function(Pointer<SdlTexture> texture),
        Pointer<SdlRenderer> Function(Pointer<SdlTexture> texture)
      >('SDL_GetRendererFromTexture');
  return sdlGetRendererFromTextureLookupFunction(texture);
}

///
/// Get the size of a texture, as floating point values.
///
/// \param texture the texture to query.
/// \param w a pointer filled in with the width of the texture in pixels. This
/// argument can be NULL if you don't need this information.
/// \param h a pointer filled in with the height of the texture in pixels. This
/// argument can be NULL if you don't need this information.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetTextureSize(SDL_Texture *texture, float *w, float *h)
/// ```
///
/// See also:
/// - [SDL_GetTextureSize - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTextureSize)
///
/// {@category render}
bool sdlGetTextureSize(
  Pointer<SdlTexture> texture,
  Pointer<Float> w,
  Pointer<Float> h,
) {
  final sdlGetTextureSizeLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlTexture> texture,
          Pointer<Float> w,
          Pointer<Float> h,
        ),
        bool Function(
          Pointer<SdlTexture> texture,
          Pointer<Float> w,
          Pointer<Float> h,
        )
      >('SDL_GetTextureSize');
  return sdlGetTextureSizeLookupFunction(texture, w, h);
}

///
/// Set the palette used by a texture.
///
/// Setting the palette keeps an internal reference to the palette, which can
/// be safely destroyed afterwards.
///
/// A single palette can be shared with many textures.
///
/// \param texture the texture to update.
/// \param palette the SDL_Palette structure to use.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.4.0.
///
/// \sa SDL_CreatePalette
/// \sa SDL_GetTexturePalette
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetTexturePalette(SDL_Texture *texture, SDL_Palette *palette)
/// ```
///
/// See also:
/// - [SDL_SetTexturePalette - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetTexturePalette)
///
/// {@category render}
bool sdlSetTexturePalette(
  Pointer<SdlTexture> texture,
  Pointer<SdlPalette> palette,
) {
  final sdlSetTexturePaletteLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTexture> texture, Pointer<SdlPalette> palette),
        bool Function(Pointer<SdlTexture> texture, Pointer<SdlPalette> palette)
      >('SDL_SetTexturePalette');
  return sdlSetTexturePaletteLookupFunction(texture, palette);
}

///
/// Get the palette used by a texture.
///
/// \param texture the texture to query.
/// \returns a pointer to the palette used by the texture, or NULL if there is
/// no palette used.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.4.0.
///
/// \sa SDL_SetTexturePalette
///
/// ```c
/// extern SDL_DECLSPEC SDL_Palette * SDLCALL SDL_GetTexturePalette(SDL_Texture *texture)
/// ```
///
/// See also:
/// - [SDL_GetTexturePalette - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTexturePalette)
///
/// {@category render}
Pointer<SdlPalette> sdlGetTexturePalette(Pointer<SdlTexture> texture) {
  final sdlGetTexturePaletteLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlPalette> Function(Pointer<SdlTexture> texture),
        Pointer<SdlPalette> Function(Pointer<SdlTexture> texture)
      >('SDL_GetTexturePalette');
  return sdlGetTexturePaletteLookupFunction(texture);
}

///
/// Set an additional color value multiplied into render copy operations.
///
/// When this texture is rendered, during the copy operation each source color
/// channel is modulated by the appropriate color value according to the
/// following formula:
///
/// `srcC = srcC * (color / 255)`
///
/// Color modulation is not always supported by the renderer; it will return
/// false if color modulation is not supported.
///
/// \param texture the texture to update.
/// \param r the red color value multiplied into copy operations.
/// \param g the green color value multiplied into copy operations.
/// \param b the blue color value multiplied into copy operations.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTextureColorMod
/// \sa SDL_SetTextureAlphaMod
/// \sa SDL_SetTextureColorModFloat
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetTextureColorMod(SDL_Texture *texture, Uint8 r, Uint8 g, Uint8 b)
/// ```
///
/// See also:
/// - [SDL_SetTextureColorMod - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetTextureColorMod)
///
/// {@category render}
bool sdlSetTextureColorMod(Pointer<SdlTexture> texture, int r, int g, int b) {
  final sdlSetTextureColorModLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTexture> texture, Uint8 r, Uint8 g, Uint8 b),
        bool Function(Pointer<SdlTexture> texture, int r, int g, int b)
      >('SDL_SetTextureColorMod');
  return sdlSetTextureColorModLookupFunction(texture, r, g, b);
}

///
/// Set an additional color value multiplied into render copy operations.
///
/// When this texture is rendered, during the copy operation each source color
/// channel is modulated by the appropriate color value according to the
/// following formula:
///
/// `srcC = srcC * color`
///
/// Color modulation is not always supported by the renderer; it will return
/// false if color modulation is not supported.
///
/// \param texture the texture to update.
/// \param r the red color value multiplied into copy operations.
/// \param g the green color value multiplied into copy operations.
/// \param b the blue color value multiplied into copy operations.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTextureColorModFloat
/// \sa SDL_SetTextureAlphaModFloat
/// \sa SDL_SetTextureColorMod
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetTextureColorModFloat(SDL_Texture *texture, float r, float g, float b)
/// ```
///
/// See also:
/// - [SDL_SetTextureColorModFloat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetTextureColorModFloat)
///
/// {@category render}
bool sdlSetTextureColorModFloat(
  Pointer<SdlTexture> texture,
  double r,
  double g,
  double b,
) {
  final sdlSetTextureColorModFloatLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTexture> texture, Float r, Float g, Float b),
        bool Function(Pointer<SdlTexture> texture, double r, double g, double b)
      >('SDL_SetTextureColorModFloat');
  return sdlSetTextureColorModFloatLookupFunction(texture, r, g, b);
}

///
/// Get the additional color value multiplied into render copy operations.
///
/// \param texture the texture to query.
/// \param r a pointer filled in with the current red color value.
/// \param g a pointer filled in with the current green color value.
/// \param b a pointer filled in with the current blue color value.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTextureAlphaMod
/// \sa SDL_GetTextureColorModFloat
/// \sa SDL_SetTextureColorMod
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetTextureColorMod(SDL_Texture *texture, Uint8 *r, Uint8 *g, Uint8 *b)
/// ```
///
/// See also:
/// - [SDL_GetTextureColorMod - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTextureColorMod)
///
/// {@category render}
bool sdlGetTextureColorMod(
  Pointer<SdlTexture> texture,
  Pointer<Uint8> r,
  Pointer<Uint8> g,
  Pointer<Uint8> b,
) {
  final sdlGetTextureColorModLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlTexture> texture,
          Pointer<Uint8> r,
          Pointer<Uint8> g,
          Pointer<Uint8> b,
        ),
        bool Function(
          Pointer<SdlTexture> texture,
          Pointer<Uint8> r,
          Pointer<Uint8> g,
          Pointer<Uint8> b,
        )
      >('SDL_GetTextureColorMod');
  return sdlGetTextureColorModLookupFunction(texture, r, g, b);
}

///
/// Get the additional color value multiplied into render copy operations.
///
/// \param texture the texture to query.
/// \param r a pointer filled in with the current red color value.
/// \param g a pointer filled in with the current green color value.
/// \param b a pointer filled in with the current blue color value.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTextureAlphaModFloat
/// \sa SDL_GetTextureColorMod
/// \sa SDL_SetTextureColorModFloat
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetTextureColorModFloat(SDL_Texture *texture, float *r, float *g, float *b)
/// ```
///
/// See also:
/// - [SDL_GetTextureColorModFloat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTextureColorModFloat)
///
/// {@category render}
bool sdlGetTextureColorModFloat(
  Pointer<SdlTexture> texture,
  Pointer<Float> r,
  Pointer<Float> g,
  Pointer<Float> b,
) {
  final sdlGetTextureColorModFloatLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlTexture> texture,
          Pointer<Float> r,
          Pointer<Float> g,
          Pointer<Float> b,
        ),
        bool Function(
          Pointer<SdlTexture> texture,
          Pointer<Float> r,
          Pointer<Float> g,
          Pointer<Float> b,
        )
      >('SDL_GetTextureColorModFloat');
  return sdlGetTextureColorModFloatLookupFunction(texture, r, g, b);
}

///
/// Set an additional alpha value multiplied into render copy operations.
///
/// When this texture is rendered, during the copy operation the source alpha
/// value is modulated by this alpha value according to the following formula:
///
/// `srcA = srcA * (alpha / 255)`
///
/// Alpha modulation is not always supported by the renderer; it will return
/// false if alpha modulation is not supported.
///
/// \param texture the texture to update.
/// \param alpha the source alpha value multiplied into copy operations.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTextureAlphaMod
/// \sa SDL_SetTextureAlphaModFloat
/// \sa SDL_SetTextureColorMod
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetTextureAlphaMod(SDL_Texture *texture, Uint8 alpha)
/// ```
///
/// See also:
/// - [SDL_SetTextureAlphaMod - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetTextureAlphaMod)
///
/// {@category render}
bool sdlSetTextureAlphaMod(Pointer<SdlTexture> texture, int alpha) {
  final sdlSetTextureAlphaModLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTexture> texture, Uint8 alpha),
        bool Function(Pointer<SdlTexture> texture, int alpha)
      >('SDL_SetTextureAlphaMod');
  return sdlSetTextureAlphaModLookupFunction(texture, alpha);
}

///
/// Set an additional alpha value multiplied into render copy operations.
///
/// When this texture is rendered, during the copy operation the source alpha
/// value is modulated by this alpha value according to the following formula:
///
/// `srcA = srcA * alpha`
///
/// Alpha modulation is not always supported by the renderer; it will return
/// false if alpha modulation is not supported.
///
/// \param texture the texture to update.
/// \param alpha the source alpha value multiplied into copy operations.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTextureAlphaModFloat
/// \sa SDL_SetTextureAlphaMod
/// \sa SDL_SetTextureColorModFloat
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetTextureAlphaModFloat(SDL_Texture *texture, float alpha)
/// ```
///
/// See also:
/// - [SDL_SetTextureAlphaModFloat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetTextureAlphaModFloat)
///
/// {@category render}
bool sdlSetTextureAlphaModFloat(Pointer<SdlTexture> texture, double alpha) {
  final sdlSetTextureAlphaModFloatLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTexture> texture, Float alpha),
        bool Function(Pointer<SdlTexture> texture, double alpha)
      >('SDL_SetTextureAlphaModFloat');
  return sdlSetTextureAlphaModFloatLookupFunction(texture, alpha);
}

///
/// Get the additional alpha value multiplied into render copy operations.
///
/// \param texture the texture to query.
/// \param alpha a pointer filled in with the current alpha value.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTextureAlphaModFloat
/// \sa SDL_GetTextureColorMod
/// \sa SDL_SetTextureAlphaMod
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetTextureAlphaMod(SDL_Texture *texture, Uint8 *alpha)
/// ```
///
/// See also:
/// - [SDL_GetTextureAlphaMod - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTextureAlphaMod)
///
/// {@category render}
bool sdlGetTextureAlphaMod(Pointer<SdlTexture> texture, Pointer<Uint8> alpha) {
  final sdlGetTextureAlphaModLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTexture> texture, Pointer<Uint8> alpha),
        bool Function(Pointer<SdlTexture> texture, Pointer<Uint8> alpha)
      >('SDL_GetTextureAlphaMod');
  return sdlGetTextureAlphaModLookupFunction(texture, alpha);
}

///
/// Get the additional alpha value multiplied into render copy operations.
///
/// \param texture the texture to query.
/// \param alpha a pointer filled in with the current alpha value.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTextureAlphaMod
/// \sa SDL_GetTextureColorModFloat
/// \sa SDL_SetTextureAlphaModFloat
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetTextureAlphaModFloat(SDL_Texture *texture, float *alpha)
/// ```
///
/// See also:
/// - [SDL_GetTextureAlphaModFloat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTextureAlphaModFloat)
///
/// {@category render}
bool sdlGetTextureAlphaModFloat(
  Pointer<SdlTexture> texture,
  Pointer<Float> alpha,
) {
  final sdlGetTextureAlphaModFloatLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTexture> texture, Pointer<Float> alpha),
        bool Function(Pointer<SdlTexture> texture, Pointer<Float> alpha)
      >('SDL_GetTextureAlphaModFloat');
  return sdlGetTextureAlphaModFloatLookupFunction(texture, alpha);
}

///
/// Set the blend mode for a texture.
///
/// This blend mode is used for any drawing that involves this texture.
///
/// If the blend mode is not supported, the closest supported mode is chosen
/// and this function returns false.
///
/// \param texture the texture to update.
/// \param blendMode the SDL_BlendMode to use for texture blending.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTextureBlendMode
/// \sa SDL_SetRenderDrawBlendMode
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetTextureBlendMode(SDL_Texture *texture, SDL_BlendMode blendMode)
/// ```
///
/// See also:
/// - [SDL_SetTextureBlendMode - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetTextureBlendMode)
///
/// {@category render}
bool sdlSetTextureBlendMode(Pointer<SdlTexture> texture, int blendMode) {
  final sdlSetTextureBlendModeLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTexture> texture, Uint32 blendMode),
        bool Function(Pointer<SdlTexture> texture, int blendMode)
      >('SDL_SetTextureBlendMode');
  return sdlSetTextureBlendModeLookupFunction(texture, blendMode);
}

///
/// Get the blend mode used for texture copy operations.
///
/// \param texture the texture to query.
/// \param blendMode a pointer filled in with the current SDL_BlendMode.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetTextureBlendMode
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetTextureBlendMode(SDL_Texture *texture, SDL_BlendMode *blendMode)
/// ```
///
/// See also:
/// - [SDL_GetTextureBlendMode - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTextureBlendMode)
///
/// {@category render}
bool sdlGetTextureBlendMode(
  Pointer<SdlTexture> texture,
  Pointer<Uint32> blendMode,
) {
  final sdlGetTextureBlendModeLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTexture> texture, Pointer<Uint32> blendMode),
        bool Function(Pointer<SdlTexture> texture, Pointer<Uint32> blendMode)
      >('SDL_GetTextureBlendMode');
  return sdlGetTextureBlendModeLookupFunction(texture, blendMode);
}

///
/// Set the scale mode used for texture scale operations.
///
/// The default texture scale mode is SDL_SCALEMODE_LINEAR.
///
/// If the scale mode is not supported, the closest supported mode is chosen.
///
/// \param texture the texture to update.
/// \param scaleMode the SDL_ScaleMode to use for texture scaling.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTextureScaleMode
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetTextureScaleMode(SDL_Texture *texture, SDL_ScaleMode scaleMode)
/// ```
///
/// See also:
/// - [SDL_SetTextureScaleMode - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetTextureScaleMode)
///
/// {@category render}
bool sdlSetTextureScaleMode(Pointer<SdlTexture> texture, int scaleMode) {
  final sdlSetTextureScaleModeLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTexture> texture, Int32 scaleMode),
        bool Function(Pointer<SdlTexture> texture, int scaleMode)
      >('SDL_SetTextureScaleMode');
  return sdlSetTextureScaleModeLookupFunction(texture, scaleMode);
}

///
/// Get the scale mode used for texture scale operations.
///
/// \param texture the texture to query.
/// \param scaleMode a pointer filled in with the current scale mode.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetTextureScaleMode
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetTextureScaleMode(SDL_Texture *texture, SDL_ScaleMode *scaleMode)
/// ```
///
/// See also:
/// - [SDL_GetTextureScaleMode - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTextureScaleMode)
///
/// {@category render}
bool sdlGetTextureScaleMode(
  Pointer<SdlTexture> texture,
  Pointer<Int32> scaleMode,
) {
  final sdlGetTextureScaleModeLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTexture> texture, Pointer<Int32> scaleMode),
        bool Function(Pointer<SdlTexture> texture, Pointer<Int32> scaleMode)
      >('SDL_GetTextureScaleMode');
  return sdlGetTextureScaleModeLookupFunction(texture, scaleMode);
}

///
/// Update the given texture rectangle with new pixel data.
///
/// The pixel data must be in the pixel format of the texture, which can be
/// queried using the SDL_PROP_TEXTURE_FORMAT_NUMBER property.
///
/// This is a fairly slow function, intended for use with static textures that
/// do not change often.
///
/// If the texture is intended to be updated often, it is preferred to create
/// the texture as streaming and use the locking functions referenced below.
/// While this function will work with streaming textures, for optimization
/// reasons you may not get the pixels back if you lock the texture afterward.
///
/// \param texture the texture to update.
/// \param rect an SDL_Rect structure representing the area to update, or NULL
/// to update the entire texture.
/// \param pixels the raw pixel data in the format of the texture.
/// \param pitch the number of bytes in a row of pixel data, including padding
/// between lines.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_LockTexture
/// \sa SDL_UnlockTexture
/// \sa SDL_UpdateNVTexture
/// \sa SDL_UpdateYUVTexture
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_UpdateTexture(SDL_Texture *texture, const SDL_Rect *rect, const void *pixels, int pitch)
/// ```
///
/// See also:
/// - [SDL_UpdateTexture - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_UpdateTexture)
///
/// {@category render}
bool sdlUpdateTexture(
  Pointer<SdlTexture> texture,
  Pointer<SdlRect> rect,
  Pointer<Void> pixels,
  int pitch,
) {
  final sdlUpdateTextureLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlTexture> texture,
          Pointer<SdlRect> rect,
          Pointer<Void> pixels,
          Int32 pitch,
        ),
        bool Function(
          Pointer<SdlTexture> texture,
          Pointer<SdlRect> rect,
          Pointer<Void> pixels,
          int pitch,
        )
      >('SDL_UpdateTexture');
  return sdlUpdateTextureLookupFunction(texture, rect, pixels, pitch);
}

///
/// Update a rectangle within a planar YV12 or IYUV texture with new pixel
/// data.
///
/// You can use SDL_UpdateTexture() as long as your pixel data is a contiguous
/// block of Y and U/V planes in the proper order, but this function is
/// available if your pixel data is not contiguous.
///
/// \param texture the texture to update.
/// \param rect a pointer to the rectangle of pixels to update, or NULL to
/// update the entire texture.
/// \param Yplane the raw pixel data for the Y plane.
/// \param Ypitch the number of bytes between rows of pixel data for the Y
/// plane.
/// \param Uplane the raw pixel data for the U plane.
/// \param Upitch the number of bytes between rows of pixel data for the U
/// plane.
/// \param Vplane the raw pixel data for the V plane.
/// \param Vpitch the number of bytes between rows of pixel data for the V
/// plane.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_UpdateNVTexture
/// \sa SDL_UpdateTexture
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_UpdateYUVTexture(SDL_Texture *texture, const SDL_Rect *rect, const Uint8 *Yplane, int Ypitch, const Uint8 *Uplane, int Upitch, const Uint8 *Vplane, int Vpitch)
/// ```
///
/// See also:
/// - [SDL_UpdateYUVTexture - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_UpdateYUVTexture)
///
/// {@category render}
bool sdlUpdateYuvTexture(
  Pointer<SdlTexture> texture,
  Pointer<SdlRect> rect,
  Pointer<Uint8> yplane,
  int ypitch,
  Pointer<Uint8> uplane,
  int upitch,
  Pointer<Uint8> vplane,
  int vpitch,
) {
  final sdlUpdateYuvTextureLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlTexture> texture,
          Pointer<SdlRect> rect,
          Pointer<Uint8> yplane,
          Int32 ypitch,
          Pointer<Uint8> uplane,
          Int32 upitch,
          Pointer<Uint8> vplane,
          Int32 vpitch,
        ),
        bool Function(
          Pointer<SdlTexture> texture,
          Pointer<SdlRect> rect,
          Pointer<Uint8> yplane,
          int ypitch,
          Pointer<Uint8> uplane,
          int upitch,
          Pointer<Uint8> vplane,
          int vpitch,
        )
      >('SDL_UpdateYUVTexture');
  return sdlUpdateYuvTextureLookupFunction(
    texture,
    rect,
    yplane,
    ypitch,
    uplane,
    upitch,
    vplane,
    vpitch,
  );
}

///
/// Update a rectangle within a planar NV12 or NV21 texture with new pixels.
///
/// You can use SDL_UpdateTexture() as long as your pixel data is a contiguous
/// block of NV12/21 planes in the proper order, but this function is available
/// if your pixel data is not contiguous.
///
/// \param texture the texture to update.
/// \param rect a pointer to the rectangle of pixels to update, or NULL to
/// update the entire texture.
/// \param Yplane the raw pixel data for the Y plane.
/// \param Ypitch the number of bytes between rows of pixel data for the Y
/// plane.
/// \param UVplane the raw pixel data for the UV plane.
/// \param UVpitch the number of bytes between rows of pixel data for the UV
/// plane.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_UpdateTexture
/// \sa SDL_UpdateYUVTexture
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_UpdateNVTexture(SDL_Texture *texture, const SDL_Rect *rect, const Uint8 *Yplane, int Ypitch, const Uint8 *UVplane, int UVpitch)
/// ```
///
/// See also:
/// - [SDL_UpdateNVTexture - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_UpdateNVTexture)
///
/// {@category render}
bool sdlUpdateNvTexture(
  Pointer<SdlTexture> texture,
  Pointer<SdlRect> rect,
  Pointer<Uint8> yplane,
  int ypitch,
  Pointer<Uint8> uVplane,
  int uVpitch,
) {
  final sdlUpdateNvTextureLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlTexture> texture,
          Pointer<SdlRect> rect,
          Pointer<Uint8> yplane,
          Int32 ypitch,
          Pointer<Uint8> uVplane,
          Int32 uVpitch,
        ),
        bool Function(
          Pointer<SdlTexture> texture,
          Pointer<SdlRect> rect,
          Pointer<Uint8> yplane,
          int ypitch,
          Pointer<Uint8> uVplane,
          int uVpitch,
        )
      >('SDL_UpdateNVTexture');
  return sdlUpdateNvTextureLookupFunction(
    texture,
    rect,
    yplane,
    ypitch,
    uVplane,
    uVpitch,
  );
}

///
/// Lock a portion of the texture for **write-only** pixel access.
///
/// As an optimization, the pixels made available for editing don't necessarily
/// contain the old texture data. This is a write-only operation, and if you
/// need to keep a copy of the texture data you should do that at the
/// application level.
///
/// You must use SDL_UnlockTexture() to unlock the pixels and apply any
/// changes.
///
/// \param texture the texture to lock for access, which was created with
/// `SDL_TEXTUREACCESS_STREAMING`.
/// \param rect an SDL_Rect structure representing the area to lock for access;
/// NULL to lock the entire texture.
/// \param pixels this is filled in with a pointer to the locked pixels,
/// appropriately offset by the locked area.
/// \param pitch this is filled in with the pitch of the locked pixels; the
/// pitch is the length of one row in bytes.
/// \returns true on success or false if the texture is not valid or was not
/// created with `SDL_TEXTUREACCESS_STREAMING`; call SDL_GetError()
/// for more information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_LockTextureToSurface
/// \sa SDL_UnlockTexture
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_LockTexture(SDL_Texture *texture, const SDL_Rect *rect, void **pixels, int *pitch)
/// ```
///
/// See also:
/// - [SDL_LockTexture - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_LockTexture)
///
/// {@category render}
bool sdlLockTexture(
  Pointer<SdlTexture> texture,
  Pointer<SdlRect> rect,
  Pointer<Pointer<Void>> pixels,
  Pointer<Int32> pitch,
) {
  final sdlLockTextureLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlTexture> texture,
          Pointer<SdlRect> rect,
          Pointer<Pointer<Void>> pixels,
          Pointer<Int32> pitch,
        ),
        bool Function(
          Pointer<SdlTexture> texture,
          Pointer<SdlRect> rect,
          Pointer<Pointer<Void>> pixels,
          Pointer<Int32> pitch,
        )
      >('SDL_LockTexture');
  return sdlLockTextureLookupFunction(texture, rect, pixels, pitch);
}

///
/// Lock a portion of the texture for **write-only** pixel access, and expose
/// it as a SDL surface.
///
/// Besides providing an SDL_Surface instead of raw pixel data, this function
/// operates like SDL_LockTexture.
///
/// As an optimization, the pixels made available for editing don't necessarily
/// contain the old texture data. This is a write-only operation, and if you
/// need to keep a copy of the texture data you should do that at the
/// application level.
///
/// You must use SDL_UnlockTexture() to unlock the pixels and apply any
/// changes.
///
/// The returned surface is freed internally after calling SDL_UnlockTexture()
/// or SDL_DestroyTexture(). The caller should not free it.
///
/// \param texture the texture to lock for access, which must be created with
/// `SDL_TEXTUREACCESS_STREAMING`.
/// \param rect a pointer to the rectangle to lock for access. If the rect is
/// NULL, the entire texture will be locked.
/// \param surface a pointer to an SDL surface of size **rect**. Don't assume
/// any specific pixel content.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_LockTexture
/// \sa SDL_UnlockTexture
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_LockTextureToSurface(SDL_Texture *texture, const SDL_Rect *rect, SDL_Surface **surface)
/// ```
///
/// See also:
/// - [SDL_LockTextureToSurface - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_LockTextureToSurface)
///
/// {@category render}
bool sdlLockTextureToSurface(
  Pointer<SdlTexture> texture,
  Pointer<SdlRect> rect,
  Pointer<Pointer<SdlSurface>> surface,
) {
  final sdlLockTextureToSurfaceLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlTexture> texture,
          Pointer<SdlRect> rect,
          Pointer<Pointer<SdlSurface>> surface,
        ),
        bool Function(
          Pointer<SdlTexture> texture,
          Pointer<SdlRect> rect,
          Pointer<Pointer<SdlSurface>> surface,
        )
      >('SDL_LockTextureToSurface');
  return sdlLockTextureToSurfaceLookupFunction(texture, rect, surface);
}

///
/// Unlock a texture, uploading the changes to video memory, if needed.
///
/// **Warning**: Please note that SDL_LockTexture() is intended to be
/// write-only; it will not guarantee the previous contents of the texture will
/// be provided. You must fully initialize any area of a texture that you lock
/// before unlocking it, as the pixels might otherwise be uninitialized memory.
///
/// Which is to say: locking and immediately unlocking a texture can result in
/// corrupted textures, depending on the renderer in use.
///
/// \param texture a texture locked by SDL_LockTexture().
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_LockTexture
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_UnlockTexture(SDL_Texture *texture)
/// ```
///
/// See also:
/// - [SDL_UnlockTexture - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_UnlockTexture)
///
/// {@category render}
void sdlUnlockTexture(Pointer<SdlTexture> texture) {
  final sdlUnlockTextureLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlTexture> texture),
        void Function(Pointer<SdlTexture> texture)
      >('SDL_UnlockTexture');
  return sdlUnlockTextureLookupFunction(texture);
}

///
/// Set a texture as the current rendering target.
///
/// The default render target is the window for which the renderer was created.
/// To stop rendering to a texture and render to the window again, call this
/// function with a NULL `texture`.
///
/// Viewport, cliprect, scale, and logical presentation are unique to each
/// render target. Get and set functions for these states apply to the current
/// render target set by this function, and those states persist on each target
/// when the current render target changes.
///
/// \param renderer the rendering context.
/// \param texture the targeted texture, which must be created with the
/// `SDL_TEXTUREACCESS_TARGET` flag, or NULL to render to the
/// window instead of a texture.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderTarget
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetRenderTarget(SDL_Renderer *renderer, SDL_Texture *texture)
/// ```
///
/// See also:
/// - [SDL_SetRenderTarget - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetRenderTarget)
///
/// {@category render}
bool sdlSetRenderTarget(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlTexture> texture,
) {
  final sdlSetRenderTargetLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
        )
      >('SDL_SetRenderTarget');
  return sdlSetRenderTargetLookupFunction(renderer, texture);
}

///
/// Get the current render target.
///
/// The default render target is the window for which the renderer was created,
/// and is reported a NULL here.
///
/// \param renderer the rendering context.
/// \returns the current render target or NULL for the default render target.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetRenderTarget
///
/// ```c
/// extern SDL_DECLSPEC SDL_Texture * SDLCALL SDL_GetRenderTarget(SDL_Renderer *renderer)
/// ```
///
/// See also:
/// - [SDL_GetRenderTarget - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderTarget)
///
/// {@category render}
Pointer<SdlTexture> sdlGetRenderTarget(Pointer<SdlRenderer> renderer) {
  final sdlGetRenderTargetLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTexture> Function(Pointer<SdlRenderer> renderer),
        Pointer<SdlTexture> Function(Pointer<SdlRenderer> renderer)
      >('SDL_GetRenderTarget');
  return sdlGetRenderTargetLookupFunction(renderer);
}

///
/// Set a device-independent resolution and presentation mode for rendering.
///
/// This function sets the width and height of the logical rendering output.
/// The renderer will act as if the current render target is always the
/// requested dimensions, scaling to the actual resolution as necessary.
///
/// This can be useful for games that expect a fixed size, but would like to
/// scale the output to whatever is available, regardless of how a user resizes
/// a window, or if the display is high DPI.
///
/// Logical presentation can be used with both render target textures and the
/// renderer's window; the state is unique to each render target, and this
/// function sets the state for the current render target. It might be useful
/// to draw to a texture that matches the window dimensions with logical
/// presentation enabled, and then draw that texture across the entire window
/// with logical presentation disabled. Be careful not to render both with
/// logical presentation enabled, however, as this could produce
/// double-letterboxing, etc.
///
/// You can disable logical coordinates by setting the mode to
/// SDL_LOGICAL_PRESENTATION_DISABLED, and in that case you get the full pixel
/// resolution of the render target; it is safe to toggle logical presentation
/// during the rendering of a frame: perhaps most of the rendering is done to
/// specific dimensions but to make fonts look sharp, the app turns off logical
/// presentation while drawing text, for example.
///
/// If you set the mode to SDL_LOGICAL_PRESENTATION_CUSTOM, you should also set
/// the rectangle with SDL_SetRenderLogicalPresentationRect(). Setting this
/// mode without setting a rectangle is equivalent to
/// SDL_LOGICAL_PRESENTATION_STRETCH.
///
/// You can convert coordinates in an event into rendering coordinates using
/// SDL_ConvertEventToRenderCoordinates().
///
/// \param renderer the rendering context.
/// \param w the width of the logical resolution.
/// \param h the height of the logical resolution.
/// \param mode the presentation mode used.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_ConvertEventToRenderCoordinates
/// \sa SDL_GetRenderLogicalPresentation
/// \sa SDL_GetRenderLogicalPresentationRect
/// \sa SDL_SetRenderLogicalPresentationRect
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetRenderLogicalPresentation(SDL_Renderer *renderer, int w, int h, SDL_RendererLogicalPresentation mode)
/// ```
///
/// See also:
/// - [SDL_SetRenderLogicalPresentation - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetRenderLogicalPresentation)
///
/// {@category render}
bool sdlSetRenderLogicalPresentation(
  Pointer<SdlRenderer> renderer,
  int w,
  int h,
  int mode,
) {
  final sdlSetRenderLogicalPresentationLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Int32 w,
          Int32 h,
          Int32 mode,
        ),
        bool Function(Pointer<SdlRenderer> renderer, int w, int h, int mode)
      >('SDL_SetRenderLogicalPresentation');
  return sdlSetRenderLogicalPresentationLookupFunction(renderer, w, h, mode);
}

///
/// Get device independent resolution and presentation mode for rendering.
///
/// This function gets the width and height of the logical rendering output, or
/// 0 if a logical resolution is not enabled.
///
/// Each render target has its own logical presentation state. This function
/// gets the state for the current render target.
///
/// \param renderer the rendering context.
/// \param w an int filled with the logical presentation width.
/// \param h an int filled with the logical presentation height.
/// \param mode a variable filled with the logical presentation mode being
/// used.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetRenderLogicalPresentation
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderLogicalPresentation(SDL_Renderer *renderer, int *w, int *h, SDL_RendererLogicalPresentation *mode)
/// ```
///
/// See also:
/// - [SDL_GetRenderLogicalPresentation - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderLogicalPresentation)
///
/// {@category render}
bool sdlGetRenderLogicalPresentation(
  Pointer<SdlRenderer> renderer,
  Pointer<Int32> w,
  Pointer<Int32> h,
  Pointer<Int32> mode,
) {
  final sdlGetRenderLogicalPresentationLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<Int32> w,
          Pointer<Int32> h,
          Pointer<Int32> mode,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<Int32> w,
          Pointer<Int32> h,
          Pointer<Int32> mode,
        )
      >('SDL_GetRenderLogicalPresentation');
  return sdlGetRenderLogicalPresentationLookupFunction(renderer, w, h, mode);
}

///
/// Set the final presentation rectangle for rendering.
///
/// This function sets the rectangle used when the logical presentation mode is
/// SDL_LOGICAL_PRESENTATION_CUSTOM.
///
/// The logical size is scaled to fit the rectangle, so if the rectangle has a
/// different aspect ratio than the logical size, the output will be stretched.
/// The rectangle is in pixels and may extend past the edges of the output.
///
/// Each render target has its own logical presentation state. This function
/// sets the rectangle for the current render target.
///
/// \param renderer the rendering context.
/// \param rect the presentation rectangle, in pixels, or NULL to stretch to
/// the full output size.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_GetRenderLogicalPresentationRect
/// \sa SDL_SetRenderLogicalPresentation
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetRenderLogicalPresentationRect(SDL_Renderer *renderer, const SDL_FRect *rect)
/// ```
///
/// See also:
/// - [SDL_SetRenderLogicalPresentationRect - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetRenderLogicalPresentationRect)
///
/// {@category render}
bool sdlSetRenderLogicalPresentationRect(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlFRect> rect,
) {
  final sdlSetRenderLogicalPresentationRectLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect)
      >('SDL_SetRenderLogicalPresentationRect');
  return sdlSetRenderLogicalPresentationRectLookupFunction(renderer, rect);
}

///
/// Get the final presentation rectangle for rendering.
///
/// This function returns the rectangle used for logical presentation. For
/// custom presentation this will return the rectangle set with
/// SDL_SetRenderLogicalPresentationRect(), otherwise it will return a
/// rectangle based on the presentation mode and output size. If logical
/// presentation is disabled, it will fill the rectangle with the output size,
/// in pixels.
///
/// Each render target has its own logical presentation state. This function
/// gets the rectangle for the current render target.
///
/// \param renderer the rendering context.
/// \param rect a pointer filled in with the final presentation rectangle, may
/// be NULL.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetRenderLogicalPresentation
/// \sa SDL_SetRenderLogicalPresentationRect
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderLogicalPresentationRect(SDL_Renderer *renderer, SDL_FRect *rect)
/// ```
///
/// See also:
/// - [SDL_GetRenderLogicalPresentationRect - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderLogicalPresentationRect)
///
/// {@category render}
bool sdlGetRenderLogicalPresentationRect(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlFRect> rect,
) {
  final sdlGetRenderLogicalPresentationRectLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect)
      >('SDL_GetRenderLogicalPresentationRect');
  return sdlGetRenderLogicalPresentationRectLookupFunction(renderer, rect);
}

///
/// Get a point in render coordinates when given a point in window coordinates.
///
/// This takes into account several states:
///
/// - The window dimensions.
/// - The logical presentation settings (SDL_SetRenderLogicalPresentation)
/// - The scale (SDL_SetRenderScale)
/// - The viewport (SDL_SetRenderViewport)
///
/// \param renderer the rendering context.
/// \param window_x the x coordinate in window coordinates.
/// \param window_y the y coordinate in window coordinates.
/// \param x a pointer filled with the x coordinate in render coordinates.
/// \param y a pointer filled with the y coordinate in render coordinates.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetRenderLogicalPresentation
/// \sa SDL_SetRenderScale
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderCoordinatesFromWindow(SDL_Renderer *renderer, float window_x, float window_y, float *x, float *y)
/// ```
///
/// See also:
/// - [SDL_RenderCoordinatesFromWindow - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderCoordinatesFromWindow)
///
/// {@category render}
bool sdlRenderCoordinatesFromWindow(
  Pointer<SdlRenderer> renderer,
  double windowX,
  double windowY,
  Pointer<Float> x,
  Pointer<Float> y,
) {
  final sdlRenderCoordinatesFromWindowLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Float windowX,
          Float windowY,
          Pointer<Float> x,
          Pointer<Float> y,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          double windowX,
          double windowY,
          Pointer<Float> x,
          Pointer<Float> y,
        )
      >('SDL_RenderCoordinatesFromWindow');
  return sdlRenderCoordinatesFromWindowLookupFunction(
    renderer,
    windowX,
    windowY,
    x,
    y,
  );
}

///
/// Get a point in window coordinates when given a point in render coordinates.
///
/// This takes into account several states:
///
/// - The window dimensions.
/// - The logical presentation settings (SDL_SetRenderLogicalPresentation)
/// - The scale (SDL_SetRenderScale)
/// - The viewport (SDL_SetRenderViewport)
///
/// \param renderer the rendering context.
/// \param x the x coordinate in render coordinates.
/// \param y the y coordinate in render coordinates.
/// \param window_x a pointer filled with the x coordinate in window
/// coordinates.
/// \param window_y a pointer filled with the y coordinate in window
/// coordinates.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetRenderLogicalPresentation
/// \sa SDL_SetRenderScale
/// \sa SDL_SetRenderViewport
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderCoordinatesToWindow(SDL_Renderer *renderer, float x, float y, float *window_x, float *window_y)
/// ```
///
/// See also:
/// - [SDL_RenderCoordinatesToWindow - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderCoordinatesToWindow)
///
/// {@category render}
bool sdlRenderCoordinatesToWindow(
  Pointer<SdlRenderer> renderer,
  double x,
  double y,
  Pointer<Float> windowX,
  Pointer<Float> windowY,
) {
  final sdlRenderCoordinatesToWindowLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Float x,
          Float y,
          Pointer<Float> windowX,
          Pointer<Float> windowY,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          double x,
          double y,
          Pointer<Float> windowX,
          Pointer<Float> windowY,
        )
      >('SDL_RenderCoordinatesToWindow');
  return sdlRenderCoordinatesToWindowLookupFunction(
    renderer,
    x,
    y,
    windowX,
    windowY,
  );
}

///
/// Convert the coordinates in an event to render coordinates.
///
/// This takes into account several states:
///
/// - The window dimensions.
/// - The logical presentation settings (SDL_SetRenderLogicalPresentation)
/// - The scale (SDL_SetRenderScale)
/// - The viewport (SDL_SetRenderViewport)
///
/// Various event types are converted with this function: mouse, touch, pen,
/// etc.
///
/// Touch coordinates are converted from normalized coordinates in the window
/// to non-normalized rendering coordinates.
///
/// Relative mouse coordinates (xrel and yrel event fields) are _also_
/// converted. Applications that do not want these fields converted should use
/// SDL_RenderCoordinatesFromWindow() on the specific event fields instead of
/// converting the entire event structure.
///
/// Once converted, coordinates may be outside the rendering area.
///
/// \param renderer the rendering context.
/// \param event the event to modify.
/// \returns true if the event is converted or doesn't need conversion, or
/// false on failure; call SDL_GetError() for more information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderCoordinatesFromWindow
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_ConvertEventToRenderCoordinates(SDL_Renderer *renderer, SDL_Event *event)
/// ```
///
/// See also:
/// - [SDL_ConvertEventToRenderCoordinates - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ConvertEventToRenderCoordinates)
///
/// {@category render}
bool sdlConvertEventToRenderCoordinates(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlEvent> event,
) {
  final sdlConvertEventToRenderCoordinatesLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlEvent> event),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlEvent> event)
      >('SDL_ConvertEventToRenderCoordinates');
  return sdlConvertEventToRenderCoordinatesLookupFunction(renderer, event);
}

///
/// Set the drawing area for rendering on the current target.
///
/// Drawing will clip to this area (separately from any clipping done with
/// SDL_SetRenderClipRect), and the top left of the area will become coordinate
/// (0, 0) for future drawing commands.
///
/// The area's width and height must be >= 0.
///
/// Each render target has its own viewport. This function sets the viewport
/// for the current render target.
///
/// \param renderer the rendering context.
/// \param rect the SDL_Rect structure representing the drawing area, or NULL
/// to set the viewport to the entire target.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderViewport
/// \sa SDL_RenderViewportSet
/// \sa SDL_SetRenderViewportFloat
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetRenderViewport(SDL_Renderer *renderer, const SDL_Rect *rect)
/// ```
///
/// See also:
/// - [SDL_SetRenderViewport - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetRenderViewport)
///
/// {@category render}
bool sdlSetRenderViewport(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlRect> rect,
) {
  final sdlSetRenderViewportLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlRect> rect),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlRect> rect)
      >('SDL_SetRenderViewport');
  return sdlSetRenderViewportLookupFunction(renderer, rect);
}

///
/// Get the drawing area for the current target.
///
/// Each render target has its own viewport. This function gets the viewport
/// for the current render target.
///
/// \param renderer the rendering context.
/// \param rect an SDL_Rect structure filled in with the current drawing area.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderViewportFloat
/// \sa SDL_RenderViewportSet
/// \sa SDL_SetRenderViewport
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderViewport(SDL_Renderer *renderer, SDL_Rect *rect)
/// ```
///
/// See also:
/// - [SDL_GetRenderViewport - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderViewport)
///
/// {@category render}
bool sdlGetRenderViewport(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlRect> rect,
) {
  final sdlGetRenderViewportLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlRect> rect),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlRect> rect)
      >('SDL_GetRenderViewport');
  return sdlGetRenderViewportLookupFunction(renderer, rect);
}

///
/// Set the drawing area for rendering on the current target.
///
/// Drawing will clip to this area (separately from any clipping done with
/// SDL_SetRenderClipRect), and the top left of the area will become coordinate
/// (0, 0) for future drawing commands.
///
/// The area's width and height must be >= 0.
///
/// Each render target has its own viewport. This function sets the viewport
/// for the current render target.
///
/// \param renderer the rendering context.
/// \param rect the SDL_FRect structure representing the drawing area, or NULL
/// to set the viewport to the entire target.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_GetRenderViewportFloat
/// \sa SDL_RenderViewportSet
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetRenderViewportFloat(SDL_Renderer *renderer, const SDL_FRect *rect)
/// ```
///
/// See also:
/// - [SDL_SetRenderViewportFloat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetRenderViewportFloat)
///
/// {@category render}
bool sdlSetRenderViewportFloat(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlFRect> rect,
) {
  final sdlSetRenderViewportFloatLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect)
      >('SDL_SetRenderViewportFloat');
  return sdlSetRenderViewportFloatLookupFunction(renderer, rect);
}

///
/// Get the drawing area for the current target.
///
/// Each render target has its own viewport. This function gets the viewport
/// for the current render target.
///
/// \param renderer the rendering context.
/// \param rect an SDL_FRect structure filled in with the current drawing area.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_RenderViewportSet
/// \sa SDL_SetRenderViewportFloat
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderViewportFloat(SDL_Renderer *renderer, SDL_FRect *rect)
/// ```
///
/// See also:
/// - [SDL_GetRenderViewportFloat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderViewportFloat)
///
/// {@category render}
bool sdlGetRenderViewportFloat(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlFRect> rect,
) {
  final sdlGetRenderViewportFloatLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect)
      >('SDL_GetRenderViewportFloat');
  return sdlGetRenderViewportFloatLookupFunction(renderer, rect);
}

///
/// Return whether an explicit rectangle was set as the viewport.
///
/// This is useful if you're saving and restoring the viewport and want to know
/// whether you should restore a specific rectangle or NULL.
///
/// Each render target has its own viewport. This function checks the viewport
/// for the current render target.
///
/// \param renderer the rendering context.
/// \returns true if the viewport was set to a specific rectangle, or false if
/// it was set to NULL (the entire target).
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderViewport
/// \sa SDL_GetRenderViewportFloat
/// \sa SDL_SetRenderViewport
/// \sa SDL_SetRenderViewportFloat
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderViewportSet(SDL_Renderer *renderer)
/// ```
///
/// See also:
/// - [SDL_RenderViewportSet - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderViewportSet)
///
/// {@category render}
bool sdlRenderViewportSet(Pointer<SdlRenderer> renderer) {
  final sdlRenderViewportSetLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer),
        bool Function(Pointer<SdlRenderer> renderer)
      >('SDL_RenderViewportSet');
  return sdlRenderViewportSetLookupFunction(renderer);
}

///
/// Get the safe area for rendering within the current viewport.
///
/// Some devices have portions of the screen which are partially obscured or
/// not interactive, possibly due to on-screen controls, curved edges, camera
/// notches, TV overscan, etc. This function provides the area of the current
/// viewport which is safe to have interactible content. You should continue
/// rendering into the rest of the render target, but it should not contain
/// visually important or interactible content.
///
/// \param renderer the rendering context.
/// \param rect a pointer filled in with the area that is safe for interactive
/// content.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderSafeArea(SDL_Renderer *renderer, SDL_Rect *rect)
/// ```
///
/// See also:
/// - [SDL_GetRenderSafeArea - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderSafeArea)
///
/// {@category render}
bool sdlGetRenderSafeArea(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlRect> rect,
) {
  final sdlGetRenderSafeAreaLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlRect> rect),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlRect> rect)
      >('SDL_GetRenderSafeArea');
  return sdlGetRenderSafeAreaLookupFunction(renderer, rect);
}

///
/// Set the clip rectangle for rendering on the specified target.
///
/// Each render target has its own clip rectangle. This function sets the
/// cliprect for the current render target.
///
/// \param renderer the rendering context.
/// \param rect an SDL_Rect structure representing the clip area, relative to
/// the viewport, or NULL to disable clipping.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderClipRect
/// \sa SDL_RenderClipEnabled
/// \sa SDL_SetRenderClipRectFloat
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetRenderClipRect(SDL_Renderer *renderer, const SDL_Rect *rect)
/// ```
///
/// See also:
/// - [SDL_SetRenderClipRect - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetRenderClipRect)
///
/// {@category render}
bool sdlSetRenderClipRect(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlRect> rect,
) {
  final sdlSetRenderClipRectLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlRect> rect),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlRect> rect)
      >('SDL_SetRenderClipRect');
  return sdlSetRenderClipRectLookupFunction(renderer, rect);
}

///
/// Get the clip rectangle for the current target.
///
/// Each render target has its own clip rectangle. This function gets the
/// cliprect for the current render target.
///
/// \param renderer the rendering context.
/// \param rect an SDL_Rect structure filled in with the current clipping area
/// or an empty rectangle if clipping is disabled.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderClipRectFloat
/// \sa SDL_RenderClipEnabled
/// \sa SDL_SetRenderClipRect
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderClipRect(SDL_Renderer *renderer, SDL_Rect *rect)
/// ```
///
/// See also:
/// - [SDL_GetRenderClipRect - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderClipRect)
///
/// {@category render}
bool sdlGetRenderClipRect(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlRect> rect,
) {
  final sdlGetRenderClipRectLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlRect> rect),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlRect> rect)
      >('SDL_GetRenderClipRect');
  return sdlGetRenderClipRectLookupFunction(renderer, rect);
}

///
/// Set the clip rectangle for rendering on the specified target.
///
/// Each render target has its own clip rectangle. This function sets the
/// cliprect for the current render target.
///
/// \param renderer the rendering context.
/// \param rect an SDL_FRect structure representing the clip area, relative to
/// the viewport, or NULL to disable clipping.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_GetRenderClipRectFloat
/// \sa SDL_RenderClipEnabled
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetRenderClipRectFloat(SDL_Renderer *renderer, const SDL_FRect *rect)
/// ```
///
/// See also:
/// - [SDL_SetRenderClipRectFloat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetRenderClipRectFloat)
///
/// {@category render}
bool sdlSetRenderClipRectFloat(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlFRect> rect,
) {
  final sdlSetRenderClipRectFloatLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect)
      >('SDL_SetRenderClipRectFloat');
  return sdlSetRenderClipRectFloatLookupFunction(renderer, rect);
}

///
/// Get the clip rectangle for the current target.
///
/// Each render target has its own clip rectangle. This function gets the
/// cliprect for the current render target.
///
/// \param renderer the rendering context.
/// \param rect an SDL_FRect structure filled in with the current clipping area
/// or an empty rectangle if clipping is disabled.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_RenderClipEnabled
/// \sa SDL_SetRenderClipRectFloat
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderClipRectFloat(SDL_Renderer *renderer, SDL_FRect *rect)
/// ```
///
/// See also:
/// - [SDL_GetRenderClipRectFloat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderClipRectFloat)
///
/// {@category render}
bool sdlGetRenderClipRectFloat(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlFRect> rect,
) {
  final sdlGetRenderClipRectFloatLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect)
      >('SDL_GetRenderClipRectFloat');
  return sdlGetRenderClipRectFloatLookupFunction(renderer, rect);
}

///
/// Get whether clipping is enabled on the given render target.
///
/// Each render target has its own clip rectangle. This function checks the
/// cliprect for the current render target.
///
/// \param renderer the rendering context.
/// \returns true if clipping is enabled or false if not; call SDL_GetError()
/// for more information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderClipRect
/// \sa SDL_GetRenderClipRectFloat
/// \sa SDL_SetRenderClipRect
/// \sa SDL_SetRenderClipRectFloat
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderClipEnabled(SDL_Renderer *renderer)
/// ```
///
/// See also:
/// - [SDL_RenderClipEnabled - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderClipEnabled)
///
/// {@category render}
bool sdlRenderClipEnabled(Pointer<SdlRenderer> renderer) {
  final sdlRenderClipEnabledLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer),
        bool Function(Pointer<SdlRenderer> renderer)
      >('SDL_RenderClipEnabled');
  return sdlRenderClipEnabledLookupFunction(renderer);
}

///
/// Set the drawing scale for rendering on the current target.
///
/// The drawing coordinates are scaled by the x/y scaling factors before they
/// are used by the renderer. This allows resolution independent drawing with a
/// single coordinate system.
///
/// If this results in scaling or subpixel drawing by the rendering backend, it
/// will be handled using the appropriate quality hints. For best results use
/// integer scaling factors.
///
/// Each render target has its own scale. This function sets the scale for the
/// current render target.
///
/// \param renderer the rendering context.
/// \param scaleX the horizontal scaling factor.
/// \param scaleY the vertical scaling factor.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderScale
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetRenderScale(SDL_Renderer *renderer, float scaleX, float scaleY)
/// ```
///
/// See also:
/// - [SDL_SetRenderScale - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetRenderScale)
///
/// {@category render}
bool sdlSetRenderScale(
  Pointer<SdlRenderer> renderer,
  double scaleX,
  double scaleY,
) {
  final sdlSetRenderScaleLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Float scaleX,
          Float scaleY,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          double scaleX,
          double scaleY,
        )
      >('SDL_SetRenderScale');
  return sdlSetRenderScaleLookupFunction(renderer, scaleX, scaleY);
}

///
/// Get the drawing scale for the current target.
///
/// Each render target has its own scale. This function gets the scale for the
/// current render target.
///
/// \param renderer the rendering context.
/// \param scaleX a pointer filled in with the horizontal scaling factor.
/// \param scaleY a pointer filled in with the vertical scaling factor.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetRenderScale
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderScale(SDL_Renderer *renderer, float *scaleX, float *scaleY)
/// ```
///
/// See also:
/// - [SDL_GetRenderScale - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderScale)
///
/// {@category render}
bool sdlGetRenderScale(
  Pointer<SdlRenderer> renderer,
  Pointer<Float> scaleX,
  Pointer<Float> scaleY,
) {
  final sdlGetRenderScaleLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<Float> scaleX,
          Pointer<Float> scaleY,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<Float> scaleX,
          Pointer<Float> scaleY,
        )
      >('SDL_GetRenderScale');
  return sdlGetRenderScaleLookupFunction(renderer, scaleX, scaleY);
}

///
/// Set the color used for drawing operations.
///
/// Set the color for drawing or filling rectangles, lines, and points, and for
/// SDL_RenderClear().
///
/// \param renderer the rendering context.
/// \param r the red value used to draw on the rendering target.
/// \param g the green value used to draw on the rendering target.
/// \param b the blue value used to draw on the rendering target.
/// \param a the alpha value used to draw on the rendering target; usually
/// `SDL_ALPHA_OPAQUE` (255). Use SDL_SetRenderDrawBlendMode to
/// specify how the alpha channel is used.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderDrawColor
/// \sa SDL_SetRenderDrawColorFloat
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetRenderDrawColor(SDL_Renderer *renderer, Uint8 r, Uint8 g, Uint8 b, Uint8 a)
/// ```
///
/// See also:
/// - [SDL_SetRenderDrawColor - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetRenderDrawColor)
///
/// {@category render}
bool sdlSetRenderDrawColor(
  Pointer<SdlRenderer> renderer,
  int r,
  int g,
  int b,
  int a,
) {
  final sdlSetRenderDrawColorLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Uint8 r,
          Uint8 g,
          Uint8 b,
          Uint8 a,
        ),
        bool Function(Pointer<SdlRenderer> renderer, int r, int g, int b, int a)
      >('SDL_SetRenderDrawColor');
  return sdlSetRenderDrawColorLookupFunction(renderer, r, g, b, a);
}

///
/// Set the color used for drawing operations (Rect, Line and Clear).
///
/// Set the color for drawing or filling rectangles, lines, and points, and for
/// SDL_RenderClear().
///
/// \param renderer the rendering context.
/// \param r the red value used to draw on the rendering target.
/// \param g the green value used to draw on the rendering target.
/// \param b the blue value used to draw on the rendering target.
/// \param a the alpha value used to draw on the rendering target. Use
/// SDL_SetRenderDrawBlendMode to specify how the alpha channel is
/// used.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderDrawColorFloat
/// \sa SDL_SetRenderDrawColor
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetRenderDrawColorFloat(SDL_Renderer *renderer, float r, float g, float b, float a)
/// ```
///
/// See also:
/// - [SDL_SetRenderDrawColorFloat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetRenderDrawColorFloat)
///
/// {@category render}
bool sdlSetRenderDrawColorFloat(
  Pointer<SdlRenderer> renderer,
  double r,
  double g,
  double b,
  double a,
) {
  final sdlSetRenderDrawColorFloatLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Float r,
          Float g,
          Float b,
          Float a,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          double r,
          double g,
          double b,
          double a,
        )
      >('SDL_SetRenderDrawColorFloat');
  return sdlSetRenderDrawColorFloatLookupFunction(renderer, r, g, b, a);
}

///
/// Get the color used for drawing operations (Rect, Line and Clear).
///
/// \param renderer the rendering context.
/// \param r a pointer filled in with the red value used to draw on the
/// rendering target.
/// \param g a pointer filled in with the green value used to draw on the
/// rendering target.
/// \param b a pointer filled in with the blue value used to draw on the
/// rendering target.
/// \param a a pointer filled in with the alpha value used to draw on the
/// rendering target; usually `SDL_ALPHA_OPAQUE` (255).
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderDrawColorFloat
/// \sa SDL_SetRenderDrawColor
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderDrawColor(SDL_Renderer *renderer, Uint8 *r, Uint8 *g, Uint8 *b, Uint8 *a)
/// ```
///
/// See also:
/// - [SDL_GetRenderDrawColor - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderDrawColor)
///
/// {@category render}
bool sdlGetRenderDrawColor(
  Pointer<SdlRenderer> renderer,
  Pointer<Uint8> r,
  Pointer<Uint8> g,
  Pointer<Uint8> b,
  Pointer<Uint8> a,
) {
  final sdlGetRenderDrawColorLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<Uint8> r,
          Pointer<Uint8> g,
          Pointer<Uint8> b,
          Pointer<Uint8> a,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<Uint8> r,
          Pointer<Uint8> g,
          Pointer<Uint8> b,
          Pointer<Uint8> a,
        )
      >('SDL_GetRenderDrawColor');
  return sdlGetRenderDrawColorLookupFunction(renderer, r, g, b, a);
}

///
/// Get the color used for drawing operations (Rect, Line and Clear).
///
/// \param renderer the rendering context.
/// \param r a pointer filled in with the red value used to draw on the
/// rendering target.
/// \param g a pointer filled in with the green value used to draw on the
/// rendering target.
/// \param b a pointer filled in with the blue value used to draw on the
/// rendering target.
/// \param a a pointer filled in with the alpha value used to draw on the
/// rendering target.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetRenderDrawColorFloat
/// \sa SDL_GetRenderDrawColor
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderDrawColorFloat(SDL_Renderer *renderer, float *r, float *g, float *b, float *a)
/// ```
///
/// See also:
/// - [SDL_GetRenderDrawColorFloat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderDrawColorFloat)
///
/// {@category render}
bool sdlGetRenderDrawColorFloat(
  Pointer<SdlRenderer> renderer,
  Pointer<Float> r,
  Pointer<Float> g,
  Pointer<Float> b,
  Pointer<Float> a,
) {
  final sdlGetRenderDrawColorFloatLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<Float> r,
          Pointer<Float> g,
          Pointer<Float> b,
          Pointer<Float> a,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<Float> r,
          Pointer<Float> g,
          Pointer<Float> b,
          Pointer<Float> a,
        )
      >('SDL_GetRenderDrawColorFloat');
  return sdlGetRenderDrawColorFloatLookupFunction(renderer, r, g, b, a);
}

///
/// Set the color scale used for render operations.
///
/// The color scale is an additional scale multiplied into the pixel color
/// value while rendering. This can be used to adjust the brightness of colors
/// during HDR rendering, or changing HDR video brightness when playing on an
/// SDR display.
///
/// The color scale does not affect the alpha channel, only the color
/// brightness.
///
/// \param renderer the rendering context.
/// \param scale the color scale value.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderColorScale
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetRenderColorScale(SDL_Renderer *renderer, float scale)
/// ```
///
/// See also:
/// - [SDL_SetRenderColorScale - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetRenderColorScale)
///
/// {@category render}
bool sdlSetRenderColorScale(Pointer<SdlRenderer> renderer, double scale) {
  final sdlSetRenderColorScaleLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Float scale),
        bool Function(Pointer<SdlRenderer> renderer, double scale)
      >('SDL_SetRenderColorScale');
  return sdlSetRenderColorScaleLookupFunction(renderer, scale);
}

///
/// Get the color scale used for render operations.
///
/// \param renderer the rendering context.
/// \param scale a pointer filled in with the current color scale value.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetRenderColorScale
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderColorScale(SDL_Renderer *renderer, float *scale)
/// ```
///
/// See also:
/// - [SDL_GetRenderColorScale - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderColorScale)
///
/// {@category render}
bool sdlGetRenderColorScale(
  Pointer<SdlRenderer> renderer,
  Pointer<Float> scale,
) {
  final sdlGetRenderColorScaleLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<Float> scale),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<Float> scale)
      >('SDL_GetRenderColorScale');
  return sdlGetRenderColorScaleLookupFunction(renderer, scale);
}

///
/// Set the HDR headroom for render output.
///
/// The HDR headroom is used to set the HDR metadata for HDR10 output and for
/// tone mapping textures that are set to a higher headroom.
///
/// By default the HDR headroom comes from the window associated with the
/// renderer, but this function allows you to override that and set a specific
/// value.
///
/// \param renderer the rendering context.
/// \param headroom the HDR headroom to use, or 0 to use the window headroom.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_GetRenderHDRHeadroom
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetRenderHDRHeadroom(SDL_Renderer *renderer, float headroom)
/// ```
///
/// See also:
/// - [SDL_SetRenderHDRHeadroom - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetRenderHDRHeadroom)
///
/// {@category render}
bool sdlSetRenderHdrHeadroom(Pointer<SdlRenderer> renderer, double headroom) {
  final sdlSetRenderHdrHeadroomLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Float headroom),
        bool Function(Pointer<SdlRenderer> renderer, double headroom)
      >('SDL_SetRenderHDRHeadroom');
  return sdlSetRenderHdrHeadroomLookupFunction(renderer, headroom);
}

///
/// Get the HDR headroom used for render output.
///
/// \param renderer the rendering context.
/// \param headroom a pointer filled in with the HDR headroom being used for
/// rendering.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_SetRenderHDRHeadroom
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderHDRHeadroom(SDL_Renderer *renderer, float *headroom)
/// ```
///
/// See also:
/// - [SDL_GetRenderHDRHeadroom - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderHDRHeadroom)
///
/// {@category render}
bool sdlGetRenderHdrHeadroom(
  Pointer<SdlRenderer> renderer,
  Pointer<Float> headroom,
) {
  final sdlGetRenderHdrHeadroomLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<Float> headroom),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<Float> headroom)
      >('SDL_GetRenderHDRHeadroom');
  return sdlGetRenderHdrHeadroomLookupFunction(renderer, headroom);
}

///
/// Set the blend mode used for drawing operations.
///
/// This blend mode is used for any drawing that doesn't involve textures.
///
/// If the blend mode is not supported, the closest supported mode is chosen.
///
/// \param renderer the rendering context.
/// \param blendMode the SDL_BlendMode to use for blending.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderDrawBlendMode
/// \sa SDL_SetTextureBlendMode
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetRenderDrawBlendMode(SDL_Renderer *renderer, SDL_BlendMode blendMode)
/// ```
///
/// See also:
/// - [SDL_SetRenderDrawBlendMode - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetRenderDrawBlendMode)
///
/// {@category render}
bool sdlSetRenderDrawBlendMode(Pointer<SdlRenderer> renderer, int blendMode) {
  final sdlSetRenderDrawBlendModeLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Uint32 blendMode),
        bool Function(Pointer<SdlRenderer> renderer, int blendMode)
      >('SDL_SetRenderDrawBlendMode');
  return sdlSetRenderDrawBlendModeLookupFunction(renderer, blendMode);
}

///
/// Get the blend mode used for drawing operations.
///
/// \param renderer the rendering context.
/// \param blendMode a pointer filled in with the current SDL_BlendMode.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetRenderDrawBlendMode
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderDrawBlendMode(SDL_Renderer *renderer, SDL_BlendMode *blendMode)
/// ```
///
/// See also:
/// - [SDL_GetRenderDrawBlendMode - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderDrawBlendMode)
///
/// {@category render}
bool sdlGetRenderDrawBlendMode(
  Pointer<SdlRenderer> renderer,
  Pointer<Uint32> blendMode,
) {
  final sdlGetRenderDrawBlendModeLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<Uint32> blendMode),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<Uint32> blendMode)
      >('SDL_GetRenderDrawBlendMode');
  return sdlGetRenderDrawBlendModeLookupFunction(renderer, blendMode);
}

///
/// Clear the current rendering target with the drawing color.
///
/// This function clears the entire rendering target, ignoring the viewport and
/// the clip rectangle. Note, that clearing will also set/fill all pixels of
/// the rendering target to current renderer draw color, so make sure to invoke
/// SDL_SetRenderDrawColor() when needed.
///
/// \param renderer the rendering context.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetRenderDrawColor
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderClear(SDL_Renderer *renderer)
/// ```
///
/// See also:
/// - [SDL_RenderClear - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderClear)
///
/// {@category render}
bool sdlRenderClear(Pointer<SdlRenderer> renderer) {
  final sdlRenderClearLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer),
        bool Function(Pointer<SdlRenderer> renderer)
      >('SDL_RenderClear');
  return sdlRenderClearLookupFunction(renderer);
}

///
/// Draw a point on the current rendering target at subpixel precision.
///
/// \param renderer the renderer which should draw a point.
/// \param x the x coordinate of the point.
/// \param y the y coordinate of the point.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderPoints
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderPoint(SDL_Renderer *renderer, float x, float y)
/// ```
///
/// See also:
/// - [SDL_RenderPoint - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderPoint)
///
/// {@category render}
bool sdlRenderPoint(Pointer<SdlRenderer> renderer, double x, double y) {
  final sdlRenderPointLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Float x, Float y),
        bool Function(Pointer<SdlRenderer> renderer, double x, double y)
      >('SDL_RenderPoint');
  return sdlRenderPointLookupFunction(renderer, x, y);
}

///
/// Draw multiple points on the current rendering target at subpixel precision.
///
/// \param renderer the renderer which should draw multiple points.
/// \param points the points to draw.
/// \param count the number of points to draw.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderPoint
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderPoints(SDL_Renderer *renderer, const SDL_FPoint *points, int count)
/// ```
///
/// See also:
/// - [SDL_RenderPoints - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderPoints)
///
/// {@category render}
bool sdlRenderPoints(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlFPoint> points,
  int count,
) {
  final sdlRenderPointsLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlFPoint> points,
          Int32 count,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlFPoint> points,
          int count,
        )
      >('SDL_RenderPoints');
  return sdlRenderPointsLookupFunction(renderer, points, count);
}

///
/// Draw a line on the current rendering target at subpixel precision.
///
/// \param renderer the renderer which should draw a line.
/// \param x1 the x coordinate of the start point.
/// \param y1 the y coordinate of the start point.
/// \param x2 the x coordinate of the end point.
/// \param y2 the y coordinate of the end point.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderLines
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderLine(SDL_Renderer *renderer, float x1, float y1, float x2, float y2)
/// ```
///
/// See also:
/// - [SDL_RenderLine - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderLine)
///
/// {@category render}
bool sdlRenderLine(
  Pointer<SdlRenderer> renderer,
  double x1,
  double y1,
  double x2,
  double y2,
) {
  final sdlRenderLineLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Float x1,
          Float y1,
          Float x2,
          Float y2,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          double x1,
          double y1,
          double x2,
          double y2,
        )
      >('SDL_RenderLine');
  return sdlRenderLineLookupFunction(renderer, x1, y1, x2, y2);
}

///
/// Draw a series of connected lines on the current rendering target at
/// subpixel precision.
///
/// \param renderer the renderer which should draw multiple lines.
/// \param points the points along the lines.
/// \param count the number of points, drawing count-1 lines.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderLine
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderLines(SDL_Renderer *renderer, const SDL_FPoint *points, int count)
/// ```
///
/// See also:
/// - [SDL_RenderLines - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderLines)
///
/// {@category render}
bool sdlRenderLines(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlFPoint> points,
  int count,
) {
  final sdlRenderLinesLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlFPoint> points,
          Int32 count,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlFPoint> points,
          int count,
        )
      >('SDL_RenderLines');
  return sdlRenderLinesLookupFunction(renderer, points, count);
}

///
/// Draw a rectangle on the current rendering target at subpixel precision.
///
/// \param renderer the renderer which should draw a rectangle.
/// \param rect a pointer to the destination rectangle, or NULL to outline the
/// entire rendering target.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderRects
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderRect(SDL_Renderer *renderer, const SDL_FRect *rect)
/// ```
///
/// See also:
/// - [SDL_RenderRect - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderRect)
///
/// {@category render}
bool sdlRenderRect(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect) {
  final sdlRenderRectLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect)
      >('SDL_RenderRect');
  return sdlRenderRectLookupFunction(renderer, rect);
}

///
/// Draw some number of rectangles on the current rendering target at subpixel
/// precision.
///
/// \param renderer the renderer which should draw multiple rectangles.
/// \param rects a pointer to an array of destination rectangles.
/// \param count the number of rectangles.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderRect
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderRects(SDL_Renderer *renderer, const SDL_FRect *rects, int count)
/// ```
///
/// See also:
/// - [SDL_RenderRects - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderRects)
///
/// {@category render}
bool sdlRenderRects(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlFRect> rects,
  int count,
) {
  final sdlRenderRectsLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlFRect> rects,
          Int32 count,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlFRect> rects,
          int count,
        )
      >('SDL_RenderRects');
  return sdlRenderRectsLookupFunction(renderer, rects, count);
}

///
/// Fill a rectangle on the current rendering target with the drawing color at
/// subpixel precision.
///
/// \param renderer the renderer which should fill a rectangle.
/// \param rect a pointer to the destination rectangle, or NULL for the entire
/// rendering target.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderFillRects
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderFillRect(SDL_Renderer *renderer, const SDL_FRect *rect)
/// ```
///
/// See also:
/// - [SDL_RenderFillRect - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderFillRect)
///
/// {@category render}
bool sdlRenderFillRect(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect) {
  final sdlRenderFillRectLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<SdlFRect> rect)
      >('SDL_RenderFillRect');
  return sdlRenderFillRectLookupFunction(renderer, rect);
}

///
/// Fill some number of rectangles on the current rendering target with the
/// drawing color at subpixel precision.
///
/// \param renderer the renderer which should fill multiple rectangles.
/// \param rects a pointer to an array of destination rectangles.
/// \param count the number of rectangles.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderFillRect
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderFillRects(SDL_Renderer *renderer, const SDL_FRect *rects, int count)
/// ```
///
/// See also:
/// - [SDL_RenderFillRects - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderFillRects)
///
/// {@category render}
bool sdlRenderFillRects(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlFRect> rects,
  int count,
) {
  final sdlRenderFillRectsLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlFRect> rects,
          Int32 count,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlFRect> rects,
          int count,
        )
      >('SDL_RenderFillRects');
  return sdlRenderFillRectsLookupFunction(renderer, rects, count);
}

///
/// Copy a portion of the texture to the current rendering target at subpixel
/// precision.
///
/// \param renderer the renderer which should copy parts of a texture.
/// \param texture the source texture.
/// \param srcrect a pointer to the source rectangle, or NULL for the entire
/// texture.
/// \param dstrect a pointer to the destination rectangle, or NULL for the
/// entire rendering target.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderTextureRotated
/// \sa SDL_RenderTextureTiled
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderTexture(SDL_Renderer *renderer, SDL_Texture *texture, const SDL_FRect *srcrect, const SDL_FRect *dstrect)
/// ```
///
/// See also:
/// - [SDL_RenderTexture - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderTexture)
///
/// {@category render}
bool sdlRenderTexture(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlTexture> texture,
  Pointer<SdlFRect> srcrect,
  Pointer<SdlFRect> dstrect,
) {
  final sdlRenderTextureLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<SdlFRect> srcrect,
          Pointer<SdlFRect> dstrect,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<SdlFRect> srcrect,
          Pointer<SdlFRect> dstrect,
        )
      >('SDL_RenderTexture');
  return sdlRenderTextureLookupFunction(renderer, texture, srcrect, dstrect);
}

///
/// Copy a portion of the source texture to the current rendering target, with
/// rotation and flipping, at subpixel precision.
///
/// \param renderer the renderer which should copy parts of a texture.
/// \param texture the source texture.
/// \param srcrect a pointer to the source rectangle, or NULL for the entire
/// texture.
/// \param dstrect a pointer to the destination rectangle, or NULL for the
/// entire rendering target.
/// \param angle an angle in degrees that indicates the rotation that will be
/// applied to dstrect, rotating it in a clockwise direction.
/// \param center a pointer to a point indicating the point around which
/// dstrect will be rotated (if NULL, rotation will be done
/// around dstrect.w/2, dstrect.h/2).
/// \param flip an SDL_FlipMode value stating which flipping actions should be
/// performed on the texture.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderTexture
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderTextureRotated(SDL_Renderer *renderer, SDL_Texture *texture, const SDL_FRect *srcrect, const SDL_FRect *dstrect, double angle, const SDL_FPoint *center, SDL_FlipMode flip)
/// ```
///
/// See also:
/// - [SDL_RenderTextureRotated - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderTextureRotated)
///
/// {@category render}
bool sdlRenderTextureRotated(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlTexture> texture,
  Pointer<SdlFRect> srcrect,
  Pointer<SdlFRect> dstrect,
  double angle,
  Pointer<SdlFPoint> center,
  int flip,
) {
  final sdlRenderTextureRotatedLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<SdlFRect> srcrect,
          Pointer<SdlFRect> dstrect,
          Double angle,
          Pointer<SdlFPoint> center,
          Int32 flip,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<SdlFRect> srcrect,
          Pointer<SdlFRect> dstrect,
          double angle,
          Pointer<SdlFPoint> center,
          int flip,
        )
      >('SDL_RenderTextureRotated');
  return sdlRenderTextureRotatedLookupFunction(
    renderer,
    texture,
    srcrect,
    dstrect,
    angle,
    center,
    flip,
  );
}

///
/// Copy a portion of the source texture to the current rendering target, with
/// affine transform, at subpixel precision.
///
/// \param renderer the renderer which should copy parts of a texture.
/// \param texture the source texture.
/// \param srcrect a pointer to the source rectangle, or NULL for the entire
/// texture.
/// \param origin a pointer to a point indicating where the top-left corner of
/// srcrect should be mapped to, or NULL for the rendering
/// target's origin.
/// \param right a pointer to a point indicating where the top-right corner of
/// srcrect should be mapped to, or NULL for the rendering
/// target's top-right corner.
/// \param down a pointer to a point indicating where the bottom-left corner of
/// srcrect should be mapped to, or NULL for the rendering target's
/// bottom-left corner.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety You may only call this function from the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderTexture
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderTextureAffine(SDL_Renderer *renderer, SDL_Texture *texture, const SDL_FRect *srcrect, const SDL_FPoint *origin, const SDL_FPoint *right, const SDL_FPoint *down)
/// ```
///
/// See also:
/// - [SDL_RenderTextureAffine - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderTextureAffine)
///
/// {@category render}
bool sdlRenderTextureAffine(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlTexture> texture,
  Pointer<SdlFRect> srcrect,
  Pointer<SdlFPoint> origin,
  Pointer<SdlFPoint> right,
  Pointer<SdlFPoint> down,
) {
  final sdlRenderTextureAffineLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<SdlFRect> srcrect,
          Pointer<SdlFPoint> origin,
          Pointer<SdlFPoint> right,
          Pointer<SdlFPoint> down,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<SdlFRect> srcrect,
          Pointer<SdlFPoint> origin,
          Pointer<SdlFPoint> right,
          Pointer<SdlFPoint> down,
        )
      >('SDL_RenderTextureAffine');
  return sdlRenderTextureAffineLookupFunction(
    renderer,
    texture,
    srcrect,
    origin,
    right,
    down,
  );
}

///
/// Tile a portion of the texture to the current rendering target at subpixel
/// precision.
///
/// The pixels in `srcrect` will be repeated as many times as needed to
/// completely fill `dstrect`.
///
/// \param renderer the renderer which should copy parts of a texture.
/// \param texture the source texture.
/// \param srcrect a pointer to the source rectangle, or NULL for the entire
/// texture.
/// \param scale the scale used to transform srcrect into the destination
/// rectangle, e.g. a 32x32 texture with a scale of 2 would fill
/// 64x64 tiles.
/// \param dstrect a pointer to the destination rectangle, or NULL for the
/// entire rendering target.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderTexture
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderTextureTiled(SDL_Renderer *renderer, SDL_Texture *texture, const SDL_FRect *srcrect, float scale, const SDL_FRect *dstrect)
/// ```
///
/// See also:
/// - [SDL_RenderTextureTiled - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderTextureTiled)
///
/// {@category render}
bool sdlRenderTextureTiled(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlTexture> texture,
  Pointer<SdlFRect> srcrect,
  double scale,
  Pointer<SdlFRect> dstrect,
) {
  final sdlRenderTextureTiledLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<SdlFRect> srcrect,
          Float scale,
          Pointer<SdlFRect> dstrect,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<SdlFRect> srcrect,
          double scale,
          Pointer<SdlFRect> dstrect,
        )
      >('SDL_RenderTextureTiled');
  return sdlRenderTextureTiledLookupFunction(
    renderer,
    texture,
    srcrect,
    scale,
    dstrect,
  );
}

///
/// Perform a scaled copy using the 9-grid algorithm to the current rendering
/// target at subpixel precision.
///
/// The pixels in the texture are split into a 3x3 grid, using the different
/// corner sizes for each corner, and the sides and center making up the
/// remaining pixels. The corners are then scaled using `scale` and fit into
/// the corners of the destination rectangle. The sides and center are then
/// stretched into place to cover the remaining destination rectangle.
///
/// \param renderer the renderer which should copy parts of a texture.
/// \param texture the source texture.
/// \param srcrect the SDL_Rect structure representing the rectangle to be used
/// for the 9-grid, or NULL to use the entire texture.
/// \param left_width the width, in pixels, of the left corners in `srcrect`.
/// \param right_width the width, in pixels, of the right corners in `srcrect`.
/// \param top_height the height, in pixels, of the top corners in `srcrect`.
/// \param bottom_height the height, in pixels, of the bottom corners in
/// `srcrect`.
/// \param scale the scale used to transform the corner of `srcrect` into the
/// corner of `dstrect`, or 0.0f for an unscaled copy.
/// \param dstrect a pointer to the destination rectangle, or NULL for the
/// entire rendering target.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderTexture
/// \sa SDL_RenderTexture9GridTiled
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderTexture9Grid(SDL_Renderer *renderer, SDL_Texture *texture, const SDL_FRect *srcrect, float left_width, float right_width, float top_height, float bottom_height, float scale, const SDL_FRect *dstrect)
/// ```
///
/// See also:
/// - [SDL_RenderTexture9Grid - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderTexture9Grid)
///
/// {@category render}
bool sdlRenderTexture9Grid(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlTexture> texture,
  Pointer<SdlFRect> srcrect,
  double leftWidth,
  double rightWidth,
  double topHeight,
  double bottomHeight,
  double scale,
  Pointer<SdlFRect> dstrect,
) {
  final sdlRenderTexture9GridLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<SdlFRect> srcrect,
          Float leftWidth,
          Float rightWidth,
          Float topHeight,
          Float bottomHeight,
          Float scale,
          Pointer<SdlFRect> dstrect,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<SdlFRect> srcrect,
          double leftWidth,
          double rightWidth,
          double topHeight,
          double bottomHeight,
          double scale,
          Pointer<SdlFRect> dstrect,
        )
      >('SDL_RenderTexture9Grid');
  return sdlRenderTexture9GridLookupFunction(
    renderer,
    texture,
    srcrect,
    leftWidth,
    rightWidth,
    topHeight,
    bottomHeight,
    scale,
    dstrect,
  );
}

///
/// Perform a scaled copy using the 9-grid algorithm to the current rendering
/// target at subpixel precision.
///
/// The pixels in the texture are split into a 3x3 grid, using the different
/// corner sizes for each corner, and the sides and center making up the
/// remaining pixels. The corners are then scaled using `scale` and fit into
/// the corners of the destination rectangle. The sides and center are then
/// tiled into place to cover the remaining destination rectangle.
///
/// \param renderer the renderer which should copy parts of a texture.
/// \param texture the source texture.
/// \param srcrect the SDL_Rect structure representing the rectangle to be used
/// for the 9-grid, or NULL to use the entire texture.
/// \param left_width the width, in pixels, of the left corners in `srcrect`.
/// \param right_width the width, in pixels, of the right corners in `srcrect`.
/// \param top_height the height, in pixels, of the top corners in `srcrect`.
/// \param bottom_height the height, in pixels, of the bottom corners in
/// `srcrect`.
/// \param scale the scale used to transform the corner of `srcrect` into the
/// corner of `dstrect`, or 0.0f for an unscaled copy.
/// \param dstrect a pointer to the destination rectangle, or NULL for the
/// entire rendering target.
/// \param tileScale the scale used to transform the borders and center of
/// `srcrect` into the borders and middle of `dstrect`, or
/// 1.0f for an unscaled copy.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.4.0.
///
/// \sa SDL_RenderTexture
/// \sa SDL_RenderTexture9Grid
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderTexture9GridTiled(SDL_Renderer *renderer, SDL_Texture *texture, const SDL_FRect *srcrect, float left_width, float right_width, float top_height, float bottom_height, float scale, const SDL_FRect *dstrect, float tileScale)
/// ```
///
/// See also:
/// - [SDL_RenderTexture9GridTiled - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderTexture9GridTiled)
///
/// {@category render}
bool sdlRenderTexture9GridTiled(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlTexture> texture,
  Pointer<SdlFRect> srcrect,
  double leftWidth,
  double rightWidth,
  double topHeight,
  double bottomHeight,
  double scale,
  Pointer<SdlFRect> dstrect,
  double tileScale,
) {
  final sdlRenderTexture9GridTiledLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<SdlFRect> srcrect,
          Float leftWidth,
          Float rightWidth,
          Float topHeight,
          Float bottomHeight,
          Float scale,
          Pointer<SdlFRect> dstrect,
          Float tileScale,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<SdlFRect> srcrect,
          double leftWidth,
          double rightWidth,
          double topHeight,
          double bottomHeight,
          double scale,
          Pointer<SdlFRect> dstrect,
          double tileScale,
        )
      >('SDL_RenderTexture9GridTiled');
  return sdlRenderTexture9GridTiledLookupFunction(
    renderer,
    texture,
    srcrect,
    leftWidth,
    rightWidth,
    topHeight,
    bottomHeight,
    scale,
    dstrect,
    tileScale,
  );
}

///
/// Render a list of triangles, optionally using a texture and indices into the
/// vertex array.
///
/// Color and alpha modulation is done per vertex (SDL_SetTextureColorMod and
/// SDL_SetTextureAlphaMod are ignored).
///
/// \param renderer the rendering context.
/// \param texture (optional) The SDL texture to use.
/// \param vertices vertices.
/// \param num_vertices number of vertices.
/// \param indices (optional) An array of integer indices into the 'vertices'
/// array, if NULL all vertices will be rendered in sequential
/// order.
/// \param num_indices number of indices.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderGeometryRaw
/// \sa SDL_SetRenderTextureAddressMode
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderGeometry(SDL_Renderer *renderer, SDL_Texture *texture, const SDL_Vertex *vertices, int num_vertices, const int *indices, int num_indices)
/// ```
///
/// See also:
/// - [SDL_RenderGeometry - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderGeometry)
///
/// {@category render}
bool sdlRenderGeometry(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlTexture> texture,
  Pointer<SdlVertex> vertices,
  int numVertices,
  Pointer<Int32> indices,
  int numIndices,
) {
  final sdlRenderGeometryLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<SdlVertex> vertices,
          Int32 numVertices,
          Pointer<Int32> indices,
          Int32 numIndices,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<SdlVertex> vertices,
          int numVertices,
          Pointer<Int32> indices,
          int numIndices,
        )
      >('SDL_RenderGeometry');
  return sdlRenderGeometryLookupFunction(
    renderer,
    texture,
    vertices,
    numVertices,
    indices,
    numIndices,
  );
}

///
/// Render a list of triangles, optionally using a texture and indices into the
/// vertex arrays.
///
/// Color and alpha modulation is done per vertex (SDL_SetTextureColorMod and
/// SDL_SetTextureAlphaMod are ignored).
///
/// \param renderer the rendering context.
/// \param texture (optional) The SDL texture to use.
/// \param xy vertex positions.
/// \param xy_stride byte size to move from one element to the next element.
/// \param color vertex colors (as SDL_FColor).
/// \param color_stride byte size to move from one element to the next element.
/// \param uv vertex normalized texture coordinates.
/// \param uv_stride byte size to move from one element to the next element.
/// \param num_vertices number of vertices.
/// \param indices (optional) An array of indices into the 'vertices' arrays,
/// if NULL all vertices will be rendered in sequential order.
/// \param num_indices number of indices.
/// \param size_indices index size: 1 (byte), 2 (short), 4 (int).
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderGeometry
/// \sa SDL_SetRenderTextureAddressMode
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderGeometryRaw(SDL_Renderer *renderer, SDL_Texture *texture, const float *xy, int xy_stride, const SDL_FColor *color, int color_stride, const float *uv, int uv_stride, int num_vertices, const void *indices, int num_indices, int size_indices)
/// ```
///
/// See also:
/// - [SDL_RenderGeometryRaw - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderGeometryRaw)
///
/// {@category render}
bool sdlRenderGeometryRaw(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlTexture> texture,
  Pointer<Float> xy,
  int xyStride,
  Pointer<SdlFColor> color,
  int colorStride,
  Pointer<Float> uv,
  int uvStride,
  int numVertices,
  Pointer<Void> indices,
  int numIndices,
  int sizeIndices,
) {
  final sdlRenderGeometryRawLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<Float> xy,
          Int32 xyStride,
          Pointer<SdlFColor> color,
          Int32 colorStride,
          Pointer<Float> uv,
          Int32 uvStride,
          Int32 numVertices,
          Pointer<Void> indices,
          Int32 numIndices,
          Int32 sizeIndices,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlTexture> texture,
          Pointer<Float> xy,
          int xyStride,
          Pointer<SdlFColor> color,
          int colorStride,
          Pointer<Float> uv,
          int uvStride,
          int numVertices,
          Pointer<Void> indices,
          int numIndices,
          int sizeIndices,
        )
      >('SDL_RenderGeometryRaw');
  return sdlRenderGeometryRawLookupFunction(
    renderer,
    texture,
    xy,
    xyStride,
    color,
    colorStride,
    uv,
    uvStride,
    numVertices,
    indices,
    numIndices,
    sizeIndices,
  );
}

///
/// Set the texture addressing mode used in SDL_RenderGeometry().
///
/// \param renderer the rendering context.
/// \param u_mode the SDL_TextureAddressMode to use for horizontal texture
/// coordinates in SDL_RenderGeometry().
/// \param v_mode the SDL_TextureAddressMode to use for vertical texture
/// coordinates in SDL_RenderGeometry().
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.4.0.
///
/// \sa SDL_RenderGeometry
/// \sa SDL_RenderGeometryRaw
/// \sa SDL_GetRenderTextureAddressMode
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetRenderTextureAddressMode(SDL_Renderer *renderer, SDL_TextureAddressMode u_mode, SDL_TextureAddressMode v_mode)
/// ```
///
/// See also:
/// - [SDL_SetRenderTextureAddressMode - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetRenderTextureAddressMode)
///
/// {@category render}
bool sdlSetRenderTextureAddressMode(
  Pointer<SdlRenderer> renderer,
  int uMode,
  int vMode,
) {
  final sdlSetRenderTextureAddressModeLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Int32 uMode, Int32 vMode),
        bool Function(Pointer<SdlRenderer> renderer, int uMode, int vMode)
      >('SDL_SetRenderTextureAddressMode');
  return sdlSetRenderTextureAddressModeLookupFunction(renderer, uMode, vMode);
}

///
/// Get the texture addressing mode used in SDL_RenderGeometry().
///
/// \param renderer the rendering context.
/// \param u_mode a pointer filled in with the SDL_TextureAddressMode to use
/// for horizontal texture coordinates in SDL_RenderGeometry(),
/// may be NULL.
/// \param v_mode a pointer filled in with the SDL_TextureAddressMode to use
/// for vertical texture coordinates in SDL_RenderGeometry(), may
/// be NULL.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.4.0.
///
/// \sa SDL_SetRenderTextureAddressMode
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderTextureAddressMode(SDL_Renderer *renderer, SDL_TextureAddressMode *u_mode, SDL_TextureAddressMode *v_mode)
/// ```
///
/// See also:
/// - [SDL_GetRenderTextureAddressMode - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderTextureAddressMode)
///
/// {@category render}
bool sdlGetRenderTextureAddressMode(
  Pointer<SdlRenderer> renderer,
  Pointer<Int32> uMode,
  Pointer<Int32> vMode,
) {
  final sdlGetRenderTextureAddressModeLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<Int32> uMode,
          Pointer<Int32> vMode,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<Int32> uMode,
          Pointer<Int32> vMode,
        )
      >('SDL_GetRenderTextureAddressMode');
  return sdlGetRenderTextureAddressModeLookupFunction(renderer, uMode, vMode);
}

///
/// Read pixels from the current rendering target.
///
/// The returned surface contains pixels inside the desired area clipped to the
/// current viewport, and should be freed with SDL_DestroySurface().
///
/// Note that this returns the actual pixels on the screen, so if you are using
/// logical presentation you should use SDL_GetRenderLogicalPresentationRect()
/// to get the area containing your content.
///
/// **WARNING**: This is a very slow operation, and should not be used
/// frequently. If you're using this on the main rendering target, it should be
/// called after rendering and before SDL_RenderPresent().
///
/// \param renderer the rendering context.
/// \param rect an SDL_Rect structure representing the area to read, which will
/// be clipped to the current viewport, or NULL for the entire
/// viewport.
/// \returns a new SDL_Surface on success or NULL on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_Surface * SDLCALL SDL_RenderReadPixels(SDL_Renderer *renderer, const SDL_Rect *rect)
/// ```
///
/// See also:
/// - [SDL_RenderReadPixels - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderReadPixels)
///
/// {@category render}
Pointer<SdlSurface> sdlRenderReadPixels(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlRect> rect,
) {
  final sdlRenderReadPixelsLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlSurface> Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlRect> rect,
        ),
        Pointer<SdlSurface> Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlRect> rect,
        )
      >('SDL_RenderReadPixels');
  return sdlRenderReadPixelsLookupFunction(renderer, rect);
}

///
/// Update the screen with any rendering performed since the previous call.
///
/// SDL's rendering functions operate on a backbuffer; that is, calling a
/// rendering function such as SDL_RenderLine() does not directly put a line on
/// the screen, but rather updates the backbuffer. As such, you compose your
/// entire scene and *present* the composed backbuffer to the screen as a
/// complete picture.
///
/// Therefore, when using SDL's rendering API, one does all drawing intended
/// for the frame, and then calls this function once per frame to present the
/// final drawing to the user.
///
/// The backbuffer should be considered invalidated after each present; do not
/// assume that previous contents will exist between frames. You are strongly
/// encouraged to call SDL_RenderClear() to initialize the backbuffer before
/// starting each new frame's drawing, even if you plan to overwrite every
/// pixel.
///
/// Please note, that in case of rendering to a texture - there is **no need**
/// to call `SDL_RenderPresent` after drawing needed objects to a texture, and
/// should not be done; you are only required to change back the rendering
/// target to default via `SDL_SetRenderTarget(renderer, NULL)` afterwards, as
/// textures by themselves do not have a concept of backbuffers. Calling
/// SDL_RenderPresent while rendering to a texture will fail.
///
/// \param renderer the rendering context.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CreateRenderer
/// \sa SDL_RenderClear
/// \sa SDL_RenderFillRect
/// \sa SDL_RenderFillRects
/// \sa SDL_RenderLine
/// \sa SDL_RenderLines
/// \sa SDL_RenderPoint
/// \sa SDL_RenderPoints
/// \sa SDL_RenderRect
/// \sa SDL_RenderRects
/// \sa SDL_SetRenderDrawBlendMode
/// \sa SDL_SetRenderDrawColor
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderPresent(SDL_Renderer *renderer)
/// ```
///
/// See also:
/// - [SDL_RenderPresent - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderPresent)
///
/// {@category render}
bool sdlRenderPresent(Pointer<SdlRenderer> renderer) {
  final sdlRenderPresentLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer),
        bool Function(Pointer<SdlRenderer> renderer)
      >('SDL_RenderPresent');
  return sdlRenderPresentLookupFunction(renderer);
}

///
/// Destroy the specified texture.
///
/// Passing NULL or an otherwise invalid texture will set the SDL error message
/// to "Invalid texture".
///
/// \param texture the texture to destroy.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CreateTexture
/// \sa SDL_CreateTextureFromSurface
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_DestroyTexture(SDL_Texture *texture)
/// ```
///
/// See also:
/// - [SDL_DestroyTexture - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_DestroyTexture)
///
/// {@category render}
void sdlDestroyTexture(Pointer<SdlTexture> texture) {
  final sdlDestroyTextureLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlTexture> texture),
        void Function(Pointer<SdlTexture> texture)
      >('SDL_DestroyTexture');
  return sdlDestroyTextureLookupFunction(texture);
}

///
/// Destroy the rendering context for a window and free all associated
/// textures.
///
/// This should be called before destroying the associated window.
///
/// \param renderer the rendering context.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CreateRenderer
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_DestroyRenderer(SDL_Renderer *renderer)
/// ```
///
/// See also:
/// - [SDL_DestroyRenderer - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_DestroyRenderer)
///
/// {@category render}
void sdlDestroyRenderer(Pointer<SdlRenderer> renderer) {
  final sdlDestroyRendererLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlRenderer> renderer),
        void Function(Pointer<SdlRenderer> renderer)
      >('SDL_DestroyRenderer');
  return sdlDestroyRendererLookupFunction(renderer);
}

///
/// Force the rendering context to flush any pending commands and state.
///
/// You do not need to (and in fact, shouldn't) call this function unless you
/// are planning to call into OpenGL/Direct3D/Metal/whatever directly, in
/// addition to using an SDL_Renderer.
///
/// This is for a very-specific case: if you are using SDL's render API, and
/// you plan to make OpenGL/D3D/whatever calls in addition to SDL render API
/// calls. If this applies, you should call this function between calls to
/// SDL's render API and the low-level API you're using in cooperation.
///
/// In all other cases, you can ignore this function.
///
/// This call makes SDL flush any pending rendering work it was queueing up to
/// do later in a single batch, and marks any internal cached state as invalid,
/// so it'll prepare all its state again later, from scratch.
///
/// This means you do not need to save state in your rendering code to protect
/// the SDL renderer. However, there lots of arbitrary pieces of Direct3D and
/// OpenGL state that can confuse things; you should use your best judgment and
/// be prepared to make changes if specific state needs to be protected.
///
/// \param renderer the rendering context.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_FlushRenderer(SDL_Renderer *renderer)
/// ```
///
/// See also:
/// - [SDL_FlushRenderer - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_FlushRenderer)
///
/// {@category render}
bool sdlFlushRenderer(Pointer<SdlRenderer> renderer) {
  final sdlFlushRendererLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer),
        bool Function(Pointer<SdlRenderer> renderer)
      >('SDL_FlushRenderer');
  return sdlFlushRendererLookupFunction(renderer);
}

///
/// Get the CAMetalLayer associated with the given Metal renderer.
///
/// This function returns `void *`, so SDL doesn't have to include Metal's
/// headers, but it can be safely cast to a `CAMetalLayer *`.
///
/// \param renderer the renderer to query.
/// \returns a `CAMetalLayer *` on success, or NULL if the renderer isn't a
/// Metal renderer.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderMetalCommandEncoder
///
/// ```c
/// extern SDL_DECLSPEC void * SDLCALL SDL_GetRenderMetalLayer(SDL_Renderer *renderer)
/// ```
///
/// See also:
/// - [SDL_GetRenderMetalLayer - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderMetalLayer)
///
/// {@category render}
Pointer<Void> sdlGetRenderMetalLayer(Pointer<SdlRenderer> renderer) {
  final sdlGetRenderMetalLayerLookupFunction = _libSdl
      .lookupFunction<
        Pointer<Void> Function(Pointer<SdlRenderer> renderer),
        Pointer<Void> Function(Pointer<SdlRenderer> renderer)
      >('SDL_GetRenderMetalLayer');
  return sdlGetRenderMetalLayerLookupFunction(renderer);
}

///
/// Get the Metal command encoder for the current frame.
///
/// This function returns `void *`, so SDL doesn't have to include Metal's
/// headers, but it can be safely cast to an `id<MTLRenderCommandEncoder>`.
///
/// This will return NULL if Metal refuses to give SDL a drawable to render to,
/// which might happen if the window is hidden/minimized/offscreen. This
/// doesn't apply to command encoders for render targets, just the window's
/// backbuffer. Check your return values!
///
/// \param renderer the renderer to query.
/// \returns an `id<MTLRenderCommandEncoder>` on success, or NULL if the
/// renderer isn't a Metal renderer or there was an error.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderMetalLayer
///
/// ```c
/// extern SDL_DECLSPEC void * SDLCALL SDL_GetRenderMetalCommandEncoder(SDL_Renderer *renderer)
/// ```
///
/// See also:
/// - [SDL_GetRenderMetalCommandEncoder - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderMetalCommandEncoder)
///
/// {@category render}
Pointer<Void> sdlGetRenderMetalCommandEncoder(Pointer<SdlRenderer> renderer) {
  final sdlGetRenderMetalCommandEncoderLookupFunction = _libSdl
      .lookupFunction<
        Pointer<Void> Function(Pointer<SdlRenderer> renderer),
        Pointer<Void> Function(Pointer<SdlRenderer> renderer)
      >('SDL_GetRenderMetalCommandEncoder');
  return sdlGetRenderMetalCommandEncoderLookupFunction(renderer);
}

///
/// Add a set of synchronization semaphores for the current frame.
///
/// The Vulkan renderer will wait for `wait_semaphore` before submitting
/// rendering commands and signal `signal_semaphore` after rendering commands
/// are complete for this frame.
///
/// This should be called each frame that you want semaphore synchronization.
/// The Vulkan renderer may have multiple frames in flight on the GPU, so you
/// should have multiple semaphores that are used for synchronization. Querying
/// SDL_PROP_RENDERER_VULKAN_SWAPCHAIN_IMAGE_COUNT_NUMBER will give you the
/// maximum number of semaphores you'll need.
///
/// \param renderer the rendering context.
/// \param wait_stage_mask the VkPipelineStageFlags for the wait.
/// \param wait_semaphore a VkSempahore to wait on before rendering the current
/// frame, or 0 if not needed.
/// \param signal_semaphore a VkSempahore that SDL will signal when rendering
/// for the current frame is complete, or 0 if not
/// needed.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is **NOT** safe to call this function from two threads at
/// once.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_AddVulkanRenderSemaphores(SDL_Renderer *renderer, Uint32 wait_stage_mask, Sint64 wait_semaphore, Sint64 signal_semaphore)
/// ```
///
/// See also:
/// - [SDL_AddVulkanRenderSemaphores - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_AddVulkanRenderSemaphores)
///
/// {@category render}
bool sdlAddVulkanRenderSemaphores(
  Pointer<SdlRenderer> renderer,
  int waitStageMask,
  int waitSemaphore,
  int signalSemaphore,
) {
  final sdlAddVulkanRenderSemaphoresLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Uint32 waitStageMask,
          Int64 waitSemaphore,
          Int64 signalSemaphore,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          int waitStageMask,
          int waitSemaphore,
          int signalSemaphore,
        )
      >('SDL_AddVulkanRenderSemaphores');
  return sdlAddVulkanRenderSemaphoresLookupFunction(
    renderer,
    waitStageMask,
    waitSemaphore,
    signalSemaphore,
  );
}

///
/// Toggle VSync of the given renderer.
///
/// When a renderer is created, vsync defaults to SDL_RENDERER_VSYNC_DISABLED.
///
/// The `vsync` parameter can be 1 to synchronize present with every vertical
/// refresh, 2 to synchronize present with every second vertical refresh, etc.,
/// SDL_RENDERER_VSYNC_ADAPTIVE for late swap tearing (adaptive vsync), or
/// SDL_RENDERER_VSYNC_DISABLED to disable. Not every value is supported by
/// every driver, so you should check the return value to see whether the
/// requested setting is supported.
///
/// \param renderer the renderer to toggle.
/// \param vsync the vertical refresh sync interval.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetRenderVSync
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetRenderVSync(SDL_Renderer *renderer, int vsync)
/// ```
///
/// See also:
/// - [SDL_SetRenderVSync - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetRenderVSync)
///
/// {@category render}
bool sdlSetRenderVSync(Pointer<SdlRenderer> renderer, int vsync) {
  final sdlSetRenderVSyncLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Int32 vsync),
        bool Function(Pointer<SdlRenderer> renderer, int vsync)
      >('SDL_SetRenderVSync');
  return sdlSetRenderVSyncLookupFunction(renderer, vsync);
}

///
/// Get VSync of the given renderer.
///
/// \param renderer the renderer to toggle.
/// \param vsync an int filled with the current vertical refresh sync interval.
/// See SDL_SetRenderVSync() for the meaning of the value.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetRenderVSync
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetRenderVSync(SDL_Renderer *renderer, int *vsync)
/// ```
///
/// See also:
/// - [SDL_GetRenderVSync - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRenderVSync)
///
/// {@category render}
bool sdlGetRenderVSync(Pointer<SdlRenderer> renderer, Pointer<Int32> vsync) {
  final sdlGetRenderVSyncLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<Int32> vsync),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<Int32> vsync)
      >('SDL_GetRenderVSync');
  return sdlGetRenderVSyncLookupFunction(renderer, vsync);
}

///
/// Draw debug text to an SDL_Renderer.
///
/// This function will render a string of text to an SDL_Renderer. Note that
/// this is a convenience function for debugging, with severe limitations, and
/// not intended to be used for production apps and games.
///
/// Among these limitations:
///
/// - It accepts UTF-8 strings, but will only renders ASCII characters.
/// - It has a single, tiny size (8x8 pixels). You can use logical presentation
/// or SDL_SetRenderScale() to adjust it.
/// - It uses a simple, hardcoded bitmap font. It does not allow different font
/// selections and it does not support truetype, for proper scaling.
/// - It does no word-wrapping and does not treat newline characters as a line
/// break. If the text goes out of the window, it's gone.
///
/// For serious text rendering, there are several good options, such as
/// SDL_ttf, stb_truetype, or other external libraries.
///
/// On first use, this will create an internal texture for rendering glyphs.
/// This texture will live until the renderer is destroyed.
///
/// The text is drawn in the color specified by SDL_SetRenderDrawColor().
///
/// \param renderer the renderer which should draw a line of text.
/// \param x the x coordinate where the top-left corner of the text will draw.
/// \param y the y coordinate where the top-left corner of the text will draw.
/// \param str the string to render.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderDebugTextFormat
/// \sa SDL_DEBUG_TEXT_FONT_CHARACTER_SIZE
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderDebugText(SDL_Renderer *renderer, float x, float y, const char *str)
/// ```
///
/// See also:
/// - [SDL_RenderDebugText - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderDebugText)
///
/// {@category render}
bool sdlRenderDebugText(
  Pointer<SdlRenderer> renderer,
  double x,
  double y,
  String? str,
) {
  final sdlRenderDebugTextLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Float x,
          Float y,
          Pointer<ffi.Utf8> str,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          double x,
          double y,
          Pointer<ffi.Utf8> str,
        )
      >('SDL_RenderDebugText');
  final strPointer = str != null ? str.toNativeUtf8() : nullptr;
  final result = sdlRenderDebugTextLookupFunction(renderer, x, y, strPointer);
  ffi.calloc.free(strPointer);
  return result;
}

///
/// Draw debug text to an SDL_Renderer.
///
/// This function will render a printf()-style format string to a renderer.
/// Note that this is a convenience function for debugging, with severe
/// limitations, and is not intended to be used for production apps and games.
///
/// For the full list of limitations and other useful information, see
/// SDL_RenderDebugText.
///
/// \param renderer the renderer which should draw the text.
/// \param x the x coordinate where the top-left corner of the text will draw.
/// \param y the y coordinate where the top-left corner of the text will draw.
/// \param fmt the format string to draw.
/// \param ... additional parameters matching % tokens in the `fmt` string, if
/// any.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RenderDebugText
/// \sa SDL_DEBUG_TEXT_FONT_CHARACTER_SIZE
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenderDebugTextFormat(SDL_Renderer *renderer, float x, float y, SDL_PRINTF_FORMAT_STRING const char *fmt, ...) SDL_PRINTF_VARARG_FUNC(4)
/// ```
///
/// See also:
/// - [SDL_RenderDebugTextFormat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenderDebugTextFormat)
///
/// {@category render}
bool sdlRenderDebugTextFormat(
  Pointer<SdlRenderer> renderer,
  double x,
  double y,
  String? fmt,
) {
  final sdlRenderDebugTextFormatLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Float x,
          Float y,
          Pointer<ffi.Utf8> fmt,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          double x,
          double y,
          Pointer<ffi.Utf8> fmt,
        )
      >('SDL_RenderDebugTextFormat');
  final fmtPointer = fmt != null ? fmt.toNativeUtf8() : nullptr;
  final result = sdlRenderDebugTextFormatLookupFunction(
    renderer,
    x,
    y,
    fmtPointer,
  );
  ffi.calloc.free(fmtPointer);
  return result;
}

///
/// Set default scale mode for new textures for given renderer.
///
/// When a renderer is created, scale_mode defaults to SDL_SCALEMODE_LINEAR.
///
/// \param renderer the renderer to update.
/// \param scale_mode the scale mode to change to for new textures.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.4.0.
///
/// \sa SDL_GetDefaultTextureScaleMode
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetDefaultTextureScaleMode(SDL_Renderer *renderer, SDL_ScaleMode scale_mode)
/// ```
///
/// See also:
/// - [SDL_SetDefaultTextureScaleMode - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetDefaultTextureScaleMode)
///
/// {@category render}
bool sdlSetDefaultTextureScaleMode(
  Pointer<SdlRenderer> renderer,
  int scaleMode,
) {
  final sdlSetDefaultTextureScaleModeLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Int32 scaleMode),
        bool Function(Pointer<SdlRenderer> renderer, int scaleMode)
      >('SDL_SetDefaultTextureScaleMode');
  return sdlSetDefaultTextureScaleModeLookupFunction(renderer, scaleMode);
}

///
/// Get default texture scale mode of the given renderer.
///
/// \param renderer the renderer to get data from.
/// \param scale_mode a SDL_ScaleMode filled with current default scale mode.
/// See SDL_SetDefaultTextureScaleMode() for the meaning of
/// the value.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.4.0.
///
/// \sa SDL_SetDefaultTextureScaleMode
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetDefaultTextureScaleMode(SDL_Renderer *renderer, SDL_ScaleMode *scale_mode)
/// ```
///
/// See also:
/// - [SDL_GetDefaultTextureScaleMode - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetDefaultTextureScaleMode)
///
/// {@category render}
bool sdlGetDefaultTextureScaleMode(
  Pointer<SdlRenderer> renderer,
  Pointer<Int32> scaleMode,
) {
  final sdlGetDefaultTextureScaleModeLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlRenderer> renderer, Pointer<Int32> scaleMode),
        bool Function(Pointer<SdlRenderer> renderer, Pointer<Int32> scaleMode)
      >('SDL_GetDefaultTextureScaleMode');
  return sdlGetDefaultTextureScaleModeLookupFunction(renderer, scaleMode);
}

///
/// Load a BMP, PNG or JPEG image from a seekable SDL data stream.
///
/// This is designed as a convenience function for loading images from trusted
/// sources. Crashes or other issues with invalid content should not be
/// considered security issues. If you want to load arbitrary images you should
/// use an image loading library designed with security in mind.
///
/// The new texture should be freed with SDL_DestroyTexture(). Not doing so
/// will result in a memory leak.
///
/// \param renderer the renderer to use.
/// \param src the data stream for the texture.
/// \param closeio if true, calls SDL_CloseIO() on `src` before returning, even
/// in the case of an error.
/// \returns a pointer to a new SDL_Texture structure or NULL on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_DestroyTexture
/// \sa SDL_LoadTexture
///
/// ```c
/// extern SDL_DECLSPEC SDL_Texture * SDLCALL SDL_LoadTexture_IO(SDL_Renderer *renderer, SDL_IOStream *src, bool closeio)
/// ```
///
/// See also:
/// - [SDL_LoadTexture_IO - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_LoadTexture_IO)
///
/// {@category render}
Pointer<SdlTexture> sdlLoadTextureIo(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlIoStream> src,
  bool closeio,
) {
  final sdlLoadTextureIoLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTexture> Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlIoStream> src,
          Bool closeio,
        ),
        Pointer<SdlTexture> Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlIoStream> src,
          bool closeio,
        )
      >('SDL_LoadTexture_IO');
  return sdlLoadTextureIoLookupFunction(renderer, src, closeio);
}

///
/// Load a BMP, PNG or JPEG image from a file.
///
/// This is designed as a convenience function for loading images from trusted
/// sources. Crashes or other issues with invalid content should not be
/// considered security issues. If you want to load arbitrary images you should
/// use an image loading library designed with security in mind.
///
/// The new texture should be freed with SDL_DestroyTexture(). Not doing so
/// will result in a memory leak.
///
/// \param renderer the renderer to use.
/// \param file the file to load.
/// \returns a pointer to a new SDL_Texture structure or NULL on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_DestroyTexture
/// \sa SDL_LoadTexture_IO
///
/// ```c
/// extern SDL_DECLSPEC SDL_Texture * SDLCALL SDL_LoadTexture(SDL_Renderer *renderer, const char *file)
/// ```
///
/// See also:
/// - [SDL_LoadTexture - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_LoadTexture)
///
/// {@category render}
Pointer<SdlTexture> sdlLoadTexture(
  Pointer<SdlRenderer> renderer,
  String? file,
) {
  final sdlLoadTextureLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTexture> Function(
          Pointer<SdlRenderer> renderer,
          Pointer<ffi.Utf8> file,
        ),
        Pointer<SdlTexture> Function(
          Pointer<SdlRenderer> renderer,
          Pointer<ffi.Utf8> file,
        )
      >('SDL_LoadTexture');
  final filePointer = file != null ? file.toNativeUtf8() : nullptr;
  final result = sdlLoadTextureLookupFunction(renderer, filePointer);
  ffi.calloc.free(filePointer);
  return result;
}

///
/// Create custom GPU render state.
///
/// \param renderer the renderer to use.
/// \param createinfo a struct describing the GPU render state to create.
/// \returns a custom GPU render state or NULL on failure; call SDL_GetError()
/// for more information.
///
/// \threadsafety This function should be called on the thread that created the
/// renderer.
///
/// \since This function is available since SDL 3.4.0.
///
/// \sa SDL_SetGPURenderStateFragmentUniforms
/// \sa SDL_SetGPURenderState
/// \sa SDL_DestroyGPURenderState
///
/// ```c
/// extern SDL_DECLSPEC SDL_GPURenderState * SDLCALL SDL_CreateGPURenderState(SDL_Renderer *renderer, const SDL_GPURenderStateCreateInfo *createinfo)
/// ```
///
/// See also:
/// - [SDL_CreateGPURenderState - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CreateGPURenderState)
///
/// {@category render}
Pointer<SdlGpuRenderState> sdlCreateGpuRenderState(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlGpuRenderStateCreateInfo> createinfo,
) {
  final sdlCreateGpuRenderStateLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlGpuRenderState> Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlGpuRenderStateCreateInfo> createinfo,
        ),
        Pointer<SdlGpuRenderState> Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlGpuRenderStateCreateInfo> createinfo,
        )
      >('SDL_CreateGPURenderState');
  return sdlCreateGpuRenderStateLookupFunction(renderer, createinfo);
}

///
/// Set sampler bindings variables in a custom GPU render state.
///
/// The data is copied and will be binded using SDL_BindGPUFragmentSamplers()
/// during draw call execution.
///
/// \param state the state to modify.
/// \param num_sampler_bindings The number of additional fragment samplers to
/// bind.
/// \param sampler_bindings Additional fragment samplers to bind.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should be called on the thread that created the
/// renderer.
///
/// \since This function is available since SDL 3.6.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetGPURenderStateSamplerBindings(SDL_GPURenderState *state, int num_sampler_bindings, const SDL_GPUTextureSamplerBinding *sampler_bindings)
/// ```
///
/// See also:
/// - [SDL_SetGPURenderStateSamplerBindings - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetGPURenderStateSamplerBindings)
///
/// {@category render}
bool sdlSetGpuRenderStateSamplerBindings(
  Pointer<SdlGpuRenderState> state,
  int numSamplerBindings,
  Pointer<SdlGpuTextureSamplerBinding> samplerBindings,
) {
  final sdlSetGpuRenderStateSamplerBindingsLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlGpuRenderState> state,
          Int32 numSamplerBindings,
          Pointer<SdlGpuTextureSamplerBinding> samplerBindings,
        ),
        bool Function(
          Pointer<SdlGpuRenderState> state,
          int numSamplerBindings,
          Pointer<SdlGpuTextureSamplerBinding> samplerBindings,
        )
      >('SDL_SetGPURenderStateSamplerBindings');
  return sdlSetGpuRenderStateSamplerBindingsLookupFunction(
    state,
    numSamplerBindings,
    samplerBindings,
  );
}

///
/// Set storage textures variables in a custom GPU render state.
///
/// The data is copied and will be binded using
/// SDL_BindGPUFragmentStorageTextures() during draw call execution.
///
/// \param state the state to modify.
/// \param num_storage_textures The number of storage textures to bind.
/// \param storage_textures Storage textures to bind.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should be called on the thread that created the
/// renderer.
///
/// \since This function is available since SDL 3.6.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetGPURenderStateStorageTextures(SDL_GPURenderState *state, int num_storage_textures, SDL_GPUTexture *const *storage_textures)
/// ```
///
/// See also:
/// - [SDL_SetGPURenderStateStorageTextures - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetGPURenderStateStorageTextures)
///
/// {@category render}
bool sdlSetGpuRenderStateStorageTextures(
  Pointer<SdlGpuRenderState> state,
  int numStorageTextures,
  Pointer<Pointer<SdlGpuTexture>> storageTextures,
) {
  final sdlSetGpuRenderStateStorageTexturesLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlGpuRenderState> state,
          Int32 numStorageTextures,
          Pointer<Pointer<SdlGpuTexture>> storageTextures,
        ),
        bool Function(
          Pointer<SdlGpuRenderState> state,
          int numStorageTextures,
          Pointer<Pointer<SdlGpuTexture>> storageTextures,
        )
      >('SDL_SetGPURenderStateStorageTextures');
  return sdlSetGpuRenderStateStorageTexturesLookupFunction(
    state,
    numStorageTextures,
    storageTextures,
  );
}

///
/// Set storage buffers variables in a custom GPU render state.
///
/// The data is copied and will be binded using
/// SDL_BindGPUFragmentStorageBuffers() during draw call execution.
///
/// \param state the state to modify.
/// \param num_storage_buffers The number of storage buffers to bind.
/// \param storage_buffers Storage buffers to bind.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should be called on the thread that created the
/// renderer.
///
/// \since This function is available since SDL 3.6.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetGPURenderStateStorageBuffers(SDL_GPURenderState *state, int num_storage_buffers, SDL_GPUBuffer *const *storage_buffers)
/// ```
///
/// See also:
/// - [SDL_SetGPURenderStateStorageBuffers - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetGPURenderStateStorageBuffers)
///
/// {@category render}
bool sdlSetGpuRenderStateStorageBuffers(
  Pointer<SdlGpuRenderState> state,
  int numStorageBuffers,
  Pointer<Pointer<SdlGpuBuffer>> storageBuffers,
) {
  final sdlSetGpuRenderStateStorageBuffersLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlGpuRenderState> state,
          Int32 numStorageBuffers,
          Pointer<Pointer<SdlGpuBuffer>> storageBuffers,
        ),
        bool Function(
          Pointer<SdlGpuRenderState> state,
          int numStorageBuffers,
          Pointer<Pointer<SdlGpuBuffer>> storageBuffers,
        )
      >('SDL_SetGPURenderStateStorageBuffers');
  return sdlSetGpuRenderStateStorageBuffersLookupFunction(
    state,
    numStorageBuffers,
    storageBuffers,
  );
}

///
/// Set fragment shader uniform variables in a custom GPU render state.
///
/// The data is copied and will be pushed using
/// SDL_PushGPUFragmentUniformData() during draw call execution.
///
/// \param state the state to modify.
/// \param slot_index the fragment uniform slot to push data to.
/// \param data client data to write.
/// \param length the length of the data to write.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should be called on the thread that created the
/// renderer.
///
/// \since This function is available since SDL 3.4.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetGPURenderStateFragmentUniforms(SDL_GPURenderState *state, Uint32 slot_index, const void *data, Uint32 length)
/// ```
///
/// See also:
/// - [SDL_SetGPURenderStateFragmentUniforms - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetGPURenderStateFragmentUniforms)
///
/// {@category render}
bool sdlSetGpuRenderStateFragmentUniforms(
  Pointer<SdlGpuRenderState> state,
  int slotIndex,
  Pointer<Void> data,
  int length,
) {
  final sdlSetGpuRenderStateFragmentUniformsLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlGpuRenderState> state,
          Uint32 slotIndex,
          Pointer<Void> data,
          Uint32 length,
        ),
        bool Function(
          Pointer<SdlGpuRenderState> state,
          int slotIndex,
          Pointer<Void> data,
          int length,
        )
      >('SDL_SetGPURenderStateFragmentUniforms');
  return sdlSetGpuRenderStateFragmentUniformsLookupFunction(
    state,
    slotIndex,
    data,
    length,
  );
}

///
/// Set custom GPU render state.
///
/// This function sets custom GPU render state for subsequent draw calls. This
/// allows using custom shaders with the GPU renderer.
///
/// \param renderer the renderer to use.
/// \param state the state to to use, or NULL to clear custom GPU render state.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should be called on the thread that created the
/// renderer.
///
/// \since This function is available since SDL 3.4.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetGPURenderState(SDL_Renderer *renderer, SDL_GPURenderState *state)
/// ```
///
/// See also:
/// - [SDL_SetGPURenderState - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetGPURenderState)
///
/// {@category render}
bool sdlSetGpuRenderState(
  Pointer<SdlRenderer> renderer,
  Pointer<SdlGpuRenderState> state,
) {
  final sdlSetGpuRenderStateLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlGpuRenderState> state,
        ),
        bool Function(
          Pointer<SdlRenderer> renderer,
          Pointer<SdlGpuRenderState> state,
        )
      >('SDL_SetGPURenderState');
  return sdlSetGpuRenderStateLookupFunction(renderer, state);
}

///
/// Destroy custom GPU render state.
///
/// \param state the state to destroy.
///
/// \threadsafety This function should be called on the thread that created the
/// renderer.
///
/// \since This function is available since SDL 3.4.0.
///
/// \sa SDL_CreateGPURenderState
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_DestroyGPURenderState(SDL_GPURenderState *state)
/// ```
///
/// See also:
/// - [SDL_DestroyGPURenderState - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_DestroyGPURenderState)
///
/// {@category render}
void sdlDestroyGpuRenderState(Pointer<SdlGpuRenderState> state) {
  final sdlDestroyGpuRenderStateLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlGpuRenderState> state),
        void Function(Pointer<SdlGpuRenderState> state)
      >('SDL_DestroyGPURenderState');
  return sdlDestroyGpuRenderStateLookupFunction(state);
}

///
/// Call this to suspend Render operations on Xbox after receiving the
/// SDL_EVENT_DID_ENTER_BACKGROUND event.
///
/// Do NOT call any SDL_Render functions after calling this function! This must
/// also be called before calling SDL_GDKSuspendComplete.
///
/// This function MUST be called on the application's render thread.
///
/// \param renderer the renderer which should suspend operation.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_AddEventWatch
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_GDKSuspendRenderer(SDL_Renderer *renderer)
/// ```
///
/// See also:
/// - [SDL_GDKSuspendRenderer - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GDKSuspendRenderer)
///
/// {@category render}
void sdlGdkSuspendRenderer(Pointer<SdlRenderer> renderer) {
  final sdlGdkSuspendRendererLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlRenderer> renderer),
        void Function(Pointer<SdlRenderer> renderer)
      >('SDL_GDKSuspendRenderer');
  return sdlGdkSuspendRendererLookupFunction(renderer);
}

///
/// Call this to resume Render operations on Xbox after receiving the
/// SDL_EVENT_WILL_ENTER_FOREGROUND event.
///
/// When resuming, this function MUST be called before calling any other
/// SDL_Render functions.
///
/// This function MUST be called on the application's render thread.
///
/// \param renderer the renderer which should resume operation.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_AddEventWatch
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_GDKResumeRenderer(SDL_Renderer *renderer)
/// ```
///
/// See also:
/// - [SDL_GDKResumeRenderer - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GDKResumeRenderer)
///
/// {@category render}
void sdlGdkResumeRenderer(Pointer<SdlRenderer> renderer) {
  final sdlGdkResumeRendererLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlRenderer> renderer),
        void Function(Pointer<SdlRenderer> renderer)
      >('SDL_GDKResumeRenderer');
  return sdlGdkResumeRendererLookupFunction(renderer);
}
