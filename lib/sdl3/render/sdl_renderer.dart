part of '../sdl_render.dart';

extension SdlRendererPointerEx on Pointer<SdlRenderer> {
  // lib_sdl_renderer.dart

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
  Pointer<SdlWindow> getWindow() => sdlGetRenderWindow(this);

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
  int getProperties() => sdlGetRendererProperties(this);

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
  ({int w, int h})? getOutputSize() => sdlxGetRenderOutputSize(this);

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
  ({int w, int h})? getCurrentOutputSize() =>
      sdlxGetCurrentRenderOutputSize(this);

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
  Pointer<SdlTexture> createTexture(int format, int access, int w, int h) =>
      sdlCreateTexture(this, format, access, w, h);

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
  Pointer<SdlTexture> createTextureFromSurface(Pointer<SdlSurface> surface) =>
      sdlCreateTextureFromSurface(this, surface);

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
  Pointer<SdlTexture> createTextureWithProperties(int props) =>
      sdlCreateTextureWithProperties(this, props);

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
  bool setTarget(Pointer<SdlTexture> texture) =>
      sdlSetRenderTarget(this, texture);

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
  Pointer<SdlTexture> getTarget() => sdlGetRenderTarget(this);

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
  bool setLogicalPresentation(int w, int h, int mode) =>
      sdlSetRenderLogicalPresentation(this, w, h, mode);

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
  ({int w, int h, int mode})? getLogicalPresentation() =>
      sdlxGetRenderLogicalPresentation(this);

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
  bool setLogicalPresentationRect(SdlxFRect rect) =>
      sdlxSetRenderLogicalPresentationRect(this, rect);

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
  SdlxFRect? getLogicalPresentationRect() =>
      sdlxGetRenderLogicalPresentationRect(this);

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
  ({double x, double y})? coordinatesFromWindow(
    double windowX,
    double windowY,
  ) => sdlxRenderCoordinatesFromWindow(this, windowX, windowY);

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
  ({double windowX, double windowY})? coordinatesToWindow(double x, double y) =>
      sdlxRenderCoordinatesToWindow(this, x, y);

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
  bool convertEventToCoordinates(Pointer<SdlEvent> event) =>
      sdlConvertEventToRenderCoordinates(this, event);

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
  bool setVierport(SdlxRect? rect) => sdlxSetRenderViewport(this, rect);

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
  SdlxRect? getViewport() => sdlxGetRenderViewport(this);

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
  bool setVierportFloat(SdlxFRect? rect) =>
      sdlxSetRenderViewportFloat(this, rect);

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
  SdlxFRect? getViewportFloat() => sdlxGetRenderViewportFloat(this);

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
  SdlxRect? getSafeArea() => sdlxGetRenderSafeArea(this);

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
  bool setClipRect(SdlxRect? rect) => sdlxSetRenderClipRect(this, rect);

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
  SdlxRect? getClipRect() => sdlxGetRenderClipRect(this);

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
  bool setClipRectFloat(SdlxFRect? rect) =>
      sdlxSetRenderClipRectFloat(this, rect);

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
  SdlxFRect? getClipRectFloat() => sdlxGetRenderClipRectFloat(this);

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
  bool clipEnabled() => sdlRenderClipEnabled(this);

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
  bool setScale(double scaleX, double scaleY) =>
      sdlSetRenderScale(this, scaleX, scaleY);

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
  ({double scaleX, double scaleY})? getScale() => sdlxGetRenderScale(this);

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
  bool setDrawColor(SdlxColor color) => sdlxSetRenderDrawColor(this, color);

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
  bool setDrawColorFloat(SdlxFColor color) =>
      sdlxSetRenderDrawColorFloat(this, color);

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
  SdlxColor? getDrawColor(SdlxColor color) => sdlxGetRenderDrawColor(this);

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
  SdlxFColor? getDrawColorFloat() => sdlxGetRenderDrawColorFloat(this);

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
  bool setColorScale(double scale) => sdlSetRenderColorScale(this, scale);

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
  double? getColorScale() => sdlxGetRenderColorScale(this);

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
  bool setDrawBlendMode(int blendMode) =>
      sdlSetRenderDrawBlendMode(this, blendMode);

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
  int? getDrawBlendMode() => sdlxGetRenderDrawBlendMode(this);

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
  bool clear() => sdlRenderClear(this);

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
  bool point(SdlxFPoint point) => sdlxRenderPoint(this, point);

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
  bool points(List<SdlxFPoint> points) => sdlxRenderPoints(this, points);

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
  bool line(SdlxFPoint p1, SdlxFPoint p2) => sdlxRenderLine(this, p1, p2);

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

  bool lines(List<SdlxFPoint> points) => sdlxRenderLines(this, points);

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
  bool rect(SdlxFRect? rect) => sdlxRenderRect(this, rect);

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
  bool rects(List<SdlxFRect> rects) => sdlxRenderRects(this, rects);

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
  bool fillRect(SdlxFRect? rect) => sdlxRenderFillRect(this, rect);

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
  bool fillRects(List<SdlxFRect> rects) => sdlxRenderFillRects(this, rects);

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
  bool texture(
    Pointer<SdlTexture> texture, {
    SdlxFRect? srcrect,
    SdlxFRect? dstrect,
  }) => sdlxRenderTexture(this, texture, srcrect: srcrect, dstrect: dstrect);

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
  bool textureRotated(
    Pointer<SdlTexture> texture, {
    SdlxFRect? srcrect,
    SdlxFRect? dstrect,
    double angle = 0,
    SdlxFPoint? center,
    int flip = SdlkFlip.none,
  }) => sdlxRenderTextureRotated(
    this,
    texture,
    srcrect: srcrect,
    dstrect: dstrect,
    angle: angle,
    center: center,
    flip: flip,
  );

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
  bool textureAffine(
    Pointer<SdlTexture> texture, {
    SdlxFRect? srcrect,
    SdlxFPoint? origin,
    SdlxFPoint? right,
    SdlxFPoint? down,
  }) => sdlxRenderTextureAffine(
    this,
    texture,
    srcrect: srcrect,
    origin: origin,
    right: right,
    down: down,
  );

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
  bool textureTiled(
    Pointer<SdlTexture> texture, {
    SdlxFRect? srcrect,
    double scale = 1,
    SdlxFRect? dstrect,
  }) => sdlxRenderTextureTiled(
    this,
    texture,
    srcrect: srcrect,
    scale: scale,
    dstrect: dstrect,
  );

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
  bool texture9Grid(
    Pointer<SdlTexture> texture, {
    required double leftWidth,
    required double rightWidth,
    required double topHeight,
    required double bottomHeight,
    SdlxFRect? srcrect,
    double scale = 1,
    SdlxFRect? dstrect,
  }) => sdlxRenderTexture9Grid(
    this,
    texture,
    leftWidth: leftWidth,
    rightWidth: rightWidth,
    topHeight: topHeight,
    bottomHeight: bottomHeight,
    srcrect: srcrect,
    scale: scale,
    dstrect: dstrect,
  );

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
  bool geometry(
    List<SdlxVertex> vertices, {
    Pointer<SdlTexture>? texture,
    List<int>? indices,
  }) => sdlxRenderGeometry(this, vertices, texture: texture, indices: indices);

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
  bool geometryRaw(
    List<SdlxFPoint> positions, {
    Pointer<SdlTexture>? texture,
    List<SdlxFColor>? colors,
    List<SdlxFPoint>? texCoords,
    List<int>? indices,
  }) => sdlxRenderGeometryRaw(
    this,
    positions,
    texture: texture,
    colors: colors,
    texCoords: texCoords,
    indices: indices,
  );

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
  Pointer<SdlSurface> readPixels(SdlxRect? rect) =>
      sdlxRenderReadPixels(this, rect);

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
  bool present() => sdlRenderPresent(this);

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
  bool destroy() {
    if (this != nullptr) {
      sdlDestroyRenderer(this);
      return true;
    }
    return false;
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
  bool flush() => sdlFlushRenderer(this);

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
  Pointer<Void> getMetalLayer() => sdlGetRenderMetalLayer(this);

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
  Pointer<Void> getMetalCommandEncoder() =>
      sdlGetRenderMetalCommandEncoder(this);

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
  bool addVulkanSemaphores(
    int waitStageMask,
    int waitSemaphore,
    int signalSemaphore,
  ) => sdlAddVulkanRenderSemaphores(
    this,
    waitStageMask,
    waitSemaphore,
    signalSemaphore,
  );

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
  bool setVSync(int vsync) => sdlSetRenderVSync(this, vsync);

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
  int getVSync() => ffi.using((arena) {
    final vSyncPointer = arena<Int32>();
    sdlGetRenderVSync(this, vSyncPointer);
    return vSyncPointer.value;
  });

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
  bool debugText(double x, double y, String? str) =>
      sdlRenderDebugText(this, x, y, str);
}
