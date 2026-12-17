part of '../sdl_tray.dart';

extension SdlTrayEx on SdlTray {
  ///
  /// Create an icon to be placed in the operating system's tray, or equivalent.
  ///
  /// Many platforms advise not using a system tray unless persistence is a
  /// necessary feature. Avoid needlessly creating a tray icon, as the user may
  /// feel like it clutters their interface.
  ///
  /// You should set the SDL_PROP_APP_METADATA_IDENTIFIER_STRING property to
  /// ensure correct behaviour on some platforms like Linux. Some desktop
  /// environments also show SDL_PROP_APP_METADATA_NAME_STRING as the name of the
  /// tray icon.
  ///
  /// If you add alternate images to the icon with
  /// SDL_AddSurfaceAlternateImage(), SDL will use the size closest to the one
  /// requested by the system.
  ///
  /// \param icon a surface to be used as icon. May be NULL.
  /// \param tooltip a tooltip to be displayed when the mouse hovers the icon in
  /// UTF-8 encoding. Not supported on all platforms. May be NULL.
  /// \returns The newly created system tray icon.
  ///
  /// \threadsafety This function should only be called on the main thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_AddSurfaceAlternateImage
  /// \sa SDL_CreateTrayWithProperties
  /// \sa SDL_CreateTrayMenu
  /// \sa SDL_GetTrayMenu
  /// \sa SDL_DestroyTray
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_Tray * SDLCALL SDL_CreateTray(SDL_Surface *icon, const char *tooltip)
  /// ```
  ///
  /// See also:
  /// - [SDL_CreateTray - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CreateTray)
  ///
  /// {@category tray}
  static Pointer<SdlTray> create(Pointer<SdlSurface> icon, String? tooltip) =>
      sdlCreateTray(icon, tooltip);

  ///
  /// Create an icon to be placed in the operating system's tray, or equivalent.
  ///
  /// Many platforms advise not using a system tray unless persistence is a
  /// necessary feature. Avoid needlessly creating a tray icon, as the user may
  /// feel like it clutters their interface.
  ///
  /// You should set the SDL_PROP_APP_METADATA_IDENTIFIER_STRING property to
  /// ensure correct behaviour on some platforms like Linux. Some desktop
  /// environments also show SDL_PROP_APP_METADATA_NAME_STRING as the name of the
  /// tray icon.
  ///
  /// These are the supported properties:
  ///
  /// - `SDL_PROP_TRAY_CREATE_ICON_POINTER`: an SDL_Surface to be used as the
  /// tray icon. May be NULL. If you add alternate images to the icon with
  /// SDL_AddSurfaceAlternateImage(), SDL will use the size closest to the one
  /// requested by the system.
  /// - `SDL_PROP_TRAY_CREATE_TOOLTIP_STRING`: a tooltip to be displayed when the
  /// mouse hovers the icon in UTF-8 encoding. Not supported on all platforms.
  /// May be NULL.
  /// - `SDL_PROP_TRAY_CREATE_USERDATA_POINTER`: an optional pointer to associate
  /// with the tray, which will be passed to activate callbacks. May be NULL.
  /// - `SDL_PROP_TRAY_CREATE_ACTIVATE_CALLBACK_POINTER`: an
  /// SDL_TrayActivateCallback to be invoked when the tray icon is activated,
  /// usually by a left click or by selecting it with the keyboard. If this is
  /// set, the tray menu is not shown on activation. May be NULL.
  /// - `SDL_PROP_TRAY_CREATE_CONTEXT_MENU_CALLBACK_POINTER`: an
  /// SDL_TrayActivateCallback to be invoked when the context menu for the tray
  /// icon is requested, usually by a right click. If this is set, the tray
  /// menu is not shown on this request. May be NULL. On Linux, the desktop
  /// environment usually shows the tray menu itself and doesn't make this
  /// request when a tray menu is set.
  /// - `SDL_PROP_TRAY_CREATE_SECONDARY_ACTIVATE_CALLBACK_POINTER`: an
  /// SDL_TrayActivateCallback to be invoked when the tray icon gets a
  /// secondary activation, usually by a middle click. May be NULL.
  ///
  /// When a tray menu is set and there is no callback for an activation or
  /// context menu request, the tray menu will be shown. You can use
  /// SDL_SetTrayMenuOpenCallback() to be notified when a menu is opened.
  ///
  /// \param props the properties to use.
  /// \returns The newly created system tray icon.
  ///
  /// \threadsafety This function should only be called on the main thread.
  ///
  /// \since This function is available since SDL 3.6.0.
  ///
  /// \sa SDL_CreateTray
  /// \sa SDL_CreateTrayMenu
  /// \sa SDL_GetTrayMenu
  /// \sa SDL_DestroyTray
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_Tray * SDLCALL SDL_CreateTrayWithProperties(SDL_PropertiesID props)
  /// ```
  ///
  /// See also:
  /// - [SDL_CreateTrayWithProperties - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CreateTrayWithProperties)
  ///
  /// {@category tray}
  static Pointer<SdlTray> createWithProperties(int props) =>
      sdlCreateTrayWithProperties(props);
}

extension SdlTrayPointerEx on Pointer<SdlTray> {
  ///
  /// Updates the system tray icon's icon.
  ///
  /// If you add alternate images to the icon with
  /// SDL_AddSurfaceAlternateImage(), SDL will use the size closest to the one
  /// requested by the system.
  ///
  /// \param tray the tray icon to be updated.
  /// \param icon the new icon. May be NULL.
  ///
  /// \threadsafety This function should be called on the thread that created the
  /// tray.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_AddSurfaceAlternateImage
  /// \sa SDL_CreateTray
  ///
  /// ```c
  /// extern SDL_DECLSPEC void SDLCALL SDL_SetTrayIcon(SDL_Tray *tray, SDL_Surface *icon)
  /// ```
  ///
  /// See also:
  /// - [SDL_SetTrayIcon - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetTrayIcon)
  ///
  /// {@category tray}
  void setIcon(Pointer<SdlSurface> icon) => sdlSetTrayIcon(this, icon);

  ///
  /// Get the area of a tray icon in global screen coordinates.
  ///
  /// This can be used to position a window next to the tray icon.
  ///
  /// This is not supported on Linux, where the desktop environment doesn't
  /// report where the tray icon is. The area may also not be available if the
  /// tray icon is hidden.
  ///
  /// \param tray the tray icon to query.
  /// \param rect a pointer filled in with the tray icon area.
  /// \returns true on success or false on failure; call SDL_GetError() for more
  /// information.
  ///
  /// \threadsafety This function should be called on the thread that created the
  /// tray.
  ///
  /// \since This function is available since SDL 3.6.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_GetTrayIconRect(SDL_Tray *tray, SDL_Rect *rect)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetTrayIconRect - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTrayIconRect)
  ///
  /// {@category tray}
  SdlxRect? getIconRect() => sdlxGetTrayIconRect(this);

  ///
  /// Updates the system tray icon's tooltip.
  ///
  /// \param tray the tray icon to be updated.
  /// \param tooltip the new tooltip in UTF-8 encoding. May be NULL.
  ///
  /// \threadsafety This function should be called on the thread that created the
  /// tray.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_CreateTray
  ///
  /// ```c
  /// extern SDL_DECLSPEC void SDLCALL SDL_SetTrayTooltip(SDL_Tray *tray, const char *tooltip)
  /// ```
  ///
  /// See also:
  /// - [SDL_SetTrayTooltip - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetTrayTooltip)
  ///
  /// {@category tray}
  void setTooltip(String? tooltip) => sdlSetTrayTooltip(this, tooltip);

  ///
  /// Create a menu for a system tray.
  ///
  /// This should be called at most once per tray icon.
  ///
  /// This function does the same thing as SDL_CreateTraySubmenu(), except that
  /// it takes a SDL_Tray instead of a SDL_TrayEntry.
  ///
  /// A menu does not need to be destroyed; it will be destroyed with the tray.
  ///
  /// \param tray the tray to bind the menu to.
  /// \returns the newly created menu.
  ///
  /// \threadsafety This function should be called on the thread that created the
  /// tray.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_CreateTray
  /// \sa SDL_GetTrayMenu
  /// \sa SDL_GetTrayMenuParentTray
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_TrayMenu * SDLCALL SDL_CreateTrayMenu(SDL_Tray *tray)
  /// ```
  ///
  /// See also:
  /// - [SDL_CreateTrayMenu - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CreateTrayMenu)
  ///
  /// {@category tray}
  Pointer<SdlTrayMenu> createMenu() => sdlCreateTrayMenu(this);

  ///
  /// Gets a previously created tray menu.
  ///
  /// You should have called SDL_CreateTrayMenu() on the tray object. This
  /// function allows you to fetch it again later.
  ///
  /// This function does the same thing as SDL_GetTraySubmenu(), except that it
  /// takes a SDL_Tray instead of a SDL_TrayEntry.
  ///
  /// A menu does not need to be destroyed; it will be destroyed with the tray.
  ///
  /// \param tray the tray entry to bind the menu to.
  /// \returns the newly created menu.
  ///
  /// \threadsafety This function should be called on the thread that created the
  /// tray.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_CreateTray
  /// \sa SDL_CreateTrayMenu
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_TrayMenu * SDLCALL SDL_GetTrayMenu(SDL_Tray *tray)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetTrayMenu - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTrayMenu)
  ///
  /// {@category tray}
  Pointer<SdlTrayMenu> getMenu() => sdlGetTrayMenu(this);

  ///
  /// Destroys a tray object.
  ///
  /// This also destroys all associated menus and entries.
  ///
  /// \param tray the tray icon to be destroyed.
  ///
  /// \threadsafety This function should be called on the thread that created the
  /// tray.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_CreateTray
  ///
  /// ```c
  /// extern SDL_DECLSPEC void SDLCALL SDL_DestroyTray(SDL_Tray *tray)
  /// ```
  ///
  /// See also:
  /// - [SDL_DestroyTray - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_DestroyTray)
  ///
  /// {@category tray}
  void destroy() => sdlDestroyTray(this);

  ///
  /// Show or hide a tray icon.
  ///
  /// Tray icons are visible when they are created.
  ///
  /// \param tray the tray icon to be updated.
  /// \param visible true to show the tray icon, false to hide it.
  /// \returns true on success or false on failure; call SDL_GetError() for more
  /// information.
  ///
  /// \threadsafety This function should be called on the thread that created the
  /// tray.
  ///
  /// \since This function is available since SDL 3.6.0.
  ///
  /// \sa SDL_GetTrayVisible
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_SetTrayVisible(SDL_Tray *tray, bool visible)
  /// ```
  ///
  /// See also:
  /// - [SDL_SetTrayVisible - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetTrayVisible)
  ///
  /// {@category tray}
  bool setVisible(bool visible) => sdlSetTrayVisible(this, visible);

  ///
  /// Get whether a tray icon is visible.
  ///
  /// \param tray the tray icon to query.
  /// \returns true if the tray icon is visible, false if it is hidden or on
  /// failure; call SDL_GetError() for more information.
  ///
  /// \threadsafety This function should be called on the thread that created the
  /// tray.
  ///
  /// \since This function is available since SDL 3.6.0.
  ///
  /// \sa SDL_SetTrayVisible
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_GetTrayVisible(SDL_Tray *tray)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetTrayVisible - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTrayVisible)
  ///
  /// {@category tray}
  bool getVisible() => sdlGetTrayVisible(this);

  ///
  /// Show the tray menu.
  ///
  /// This can be used to show the tray menu from an activate callback, for
  /// example to decide whether to show the menu based on application state.
  ///
  /// On Windows, the menu is shown at the given position, or at the mouse
  /// position if it's NULL. To show the menu where the tray icon was activated,
  /// pass the position given to the activate callback. On macOS, the menu is
  /// always shown below the tray icon.
  ///
  /// This is not supported on Linux, where the desktop environment decides when
  /// to show the tray menu.
  ///
  /// \param tray the tray icon whose menu should be shown.
  /// \param position the position to show the menu in global screen coordinates,
  /// or NULL to use the default position.
  /// \returns true on success or false on failure; call SDL_GetError() for more
  /// information.
  ///
  /// \threadsafety This function should be called on the thread that created the
  /// tray.
  ///
  /// \since This function is available since SDL 3.6.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_ShowTrayMenu(SDL_Tray *tray, const SDL_FPoint *position)
  /// ```
  ///
  /// See also:
  /// - [SDL_ShowTrayMenu - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShowTrayMenu)
  ///
  /// {@category tray}
  bool showMenu([SdlxFPoint? position]) => sdlxShowTrayMenu(this, position);
}
