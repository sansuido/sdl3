// THIS FILE IS GENERATED AUTOMATICALLY AND SHOULD NOT BE EDITED DIRECTLY.
part of '../sdl_tray.dart';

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
Pointer<SdlTray> sdlCreateTray(Pointer<SdlSurface> icon, String? tooltip) {
  final sdlCreateTrayLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTray> Function(
          Pointer<SdlSurface> icon,
          Pointer<ffi.Utf8> tooltip,
        ),
        Pointer<SdlTray> Function(
          Pointer<SdlSurface> icon,
          Pointer<ffi.Utf8> tooltip,
        )
      >('SDL_CreateTray');
  final tooltipPointer = tooltip != null ? tooltip.toNativeUtf8() : nullptr;
  final result = sdlCreateTrayLookupFunction(icon, tooltipPointer);
  ffi.calloc.free(tooltipPointer);
  return result;
}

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
Pointer<SdlTray> sdlCreateTrayWithProperties(int props) {
  final sdlCreateTrayWithPropertiesLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTray> Function(Uint32 props),
        Pointer<SdlTray> Function(int props)
      >('SDL_CreateTrayWithProperties');
  return sdlCreateTrayWithPropertiesLookupFunction(props);
}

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
void sdlSetTrayIcon(Pointer<SdlTray> tray, Pointer<SdlSurface> icon) {
  final sdlSetTrayIconLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlTray> tray, Pointer<SdlSurface> icon),
        void Function(Pointer<SdlTray> tray, Pointer<SdlSurface> icon)
      >('SDL_SetTrayIcon');
  return sdlSetTrayIconLookupFunction(tray, icon);
}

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
bool sdlGetTrayIconRect(Pointer<SdlTray> tray, Pointer<SdlRect> rect) {
  final sdlGetTrayIconRectLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTray> tray, Pointer<SdlRect> rect),
        bool Function(Pointer<SdlTray> tray, Pointer<SdlRect> rect)
      >('SDL_GetTrayIconRect');
  return sdlGetTrayIconRectLookupFunction(tray, rect);
}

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
void sdlSetTrayTooltip(Pointer<SdlTray> tray, String? tooltip) {
  final sdlSetTrayTooltipLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlTray> tray, Pointer<ffi.Utf8> tooltip),
        void Function(Pointer<SdlTray> tray, Pointer<ffi.Utf8> tooltip)
      >('SDL_SetTrayTooltip');
  final tooltipPointer = tooltip != null ? tooltip.toNativeUtf8() : nullptr;
  final result = sdlSetTrayTooltipLookupFunction(tray, tooltipPointer);
  ffi.calloc.free(tooltipPointer);
  return result;
}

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
Pointer<SdlTrayMenu> sdlCreateTrayMenu(Pointer<SdlTray> tray) {
  final sdlCreateTrayMenuLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTrayMenu> Function(Pointer<SdlTray> tray),
        Pointer<SdlTrayMenu> Function(Pointer<SdlTray> tray)
      >('SDL_CreateTrayMenu');
  return sdlCreateTrayMenuLookupFunction(tray);
}

///
/// Create a submenu for a system tray entry.
///
/// This should be called at most once per tray entry.
///
/// This function does the same thing as SDL_CreateTrayMenu, except that it
/// takes a SDL_TrayEntry instead of a SDL_Tray.
///
/// A menu does not need to be destroyed; it will be destroyed with the tray.
///
/// \param entry the tray entry to bind the menu to.
/// \returns the newly created menu.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_InsertTrayEntryAt
/// \sa SDL_GetTraySubmenu
/// \sa SDL_GetTrayMenuParentEntry
///
/// ```c
/// extern SDL_DECLSPEC SDL_TrayMenu * SDLCALL SDL_CreateTraySubmenu(SDL_TrayEntry *entry)
/// ```
///
/// See also:
/// - [SDL_CreateTraySubmenu - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CreateTraySubmenu)
///
/// {@category tray}
Pointer<SdlTrayMenu> sdlCreateTraySubmenu(Pointer<SdlTrayEntry> entry) {
  final sdlCreateTraySubmenuLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTrayMenu> Function(Pointer<SdlTrayEntry> entry),
        Pointer<SdlTrayMenu> Function(Pointer<SdlTrayEntry> entry)
      >('SDL_CreateTraySubmenu');
  return sdlCreateTraySubmenuLookupFunction(entry);
}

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
Pointer<SdlTrayMenu> sdlGetTrayMenu(Pointer<SdlTray> tray) {
  final sdlGetTrayMenuLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTrayMenu> Function(Pointer<SdlTray> tray),
        Pointer<SdlTrayMenu> Function(Pointer<SdlTray> tray)
      >('SDL_GetTrayMenu');
  return sdlGetTrayMenuLookupFunction(tray);
}

///
/// Gets a previously created tray entry submenu.
///
/// You should have called SDL_CreateTraySubmenu() on the entry object. This
/// function allows you to fetch it again later.
///
/// This function does the same thing as SDL_GetTrayMenu(), except that it
/// takes a SDL_TrayEntry instead of a SDL_Tray.
///
/// A menu does not need to be destroyed; it will be destroyed with the tray.
///
/// \param entry the tray entry to bind the menu to.
/// \returns the newly created menu.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_InsertTrayEntryAt
/// \sa SDL_CreateTraySubmenu
///
/// ```c
/// extern SDL_DECLSPEC SDL_TrayMenu * SDLCALL SDL_GetTraySubmenu(SDL_TrayEntry *entry)
/// ```
///
/// See also:
/// - [SDL_GetTraySubmenu - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTraySubmenu)
///
/// {@category tray}
Pointer<SdlTrayMenu> sdlGetTraySubmenu(Pointer<SdlTrayEntry> entry) {
  final sdlGetTraySubmenuLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTrayMenu> Function(Pointer<SdlTrayEntry> entry),
        Pointer<SdlTrayMenu> Function(Pointer<SdlTrayEntry> entry)
      >('SDL_GetTraySubmenu');
  return sdlGetTraySubmenuLookupFunction(entry);
}

///
/// Returns a list of entries in the menu, in order.
///
/// \param menu The menu to get entries from.
/// \param count An optional pointer to obtain the number of entries in the
/// menu.
/// \returns a NULL-terminated list of entries within the given menu. The
/// pointer becomes invalid when any function that inserts or deletes
/// entries in the menu is called.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RemoveTrayEntry
/// \sa SDL_InsertTrayEntryAt
///
/// ```c
/// extern SDL_DECLSPEC const SDL_TrayEntry ** SDLCALL SDL_GetTrayEntries(SDL_TrayMenu *menu, int *count)
/// ```
///
/// See also:
/// - [SDL_GetTrayEntries - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTrayEntries)
///
/// {@category tray}
Pointer<Pointer<SdlTrayEntry>> sdlGetTrayEntries(
  Pointer<SdlTrayMenu> menu,
  Pointer<Int32> count,
) {
  final sdlGetTrayEntriesLookupFunction = _libSdl
      .lookupFunction<
        Pointer<Pointer<SdlTrayEntry>> Function(
          Pointer<SdlTrayMenu> menu,
          Pointer<Int32> count,
        ),
        Pointer<Pointer<SdlTrayEntry>> Function(
          Pointer<SdlTrayMenu> menu,
          Pointer<Int32> count,
        )
      >('SDL_GetTrayEntries');
  return sdlGetTrayEntriesLookupFunction(menu, count);
}

///
/// Removes a tray entry.
///
/// \param entry The entry to be deleted.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTrayEntries
/// \sa SDL_InsertTrayEntryAt
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_RemoveTrayEntry(SDL_TrayEntry *entry)
/// ```
///
/// See also:
/// - [SDL_RemoveTrayEntry - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RemoveTrayEntry)
///
/// {@category tray}
void sdlRemoveTrayEntry(Pointer<SdlTrayEntry> entry) {
  final sdlRemoveTrayEntryLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlTrayEntry> entry),
        void Function(Pointer<SdlTrayEntry> entry)
      >('SDL_RemoveTrayEntry');
  return sdlRemoveTrayEntryLookupFunction(entry);
}

///
/// Insert a tray entry at a given position.
///
/// If label is NULL, the entry will be a separator. Many functions won't work
/// for an entry that is a separator.
///
/// An entry does not need to be destroyed; it will be destroyed with the tray.
///
/// \param menu the menu to append the entry to.
/// \param pos the desired position for the new entry. Entries at or following
/// this place will be moved. If pos is -1, the entry is appended.
/// \param label the text to be displayed on the entry, in UTF-8 encoding, or
/// NULL for a separator.
/// \param flags a combination of flags, some of which are mandatory.
/// \returns the newly created entry, or NULL if pos is out of bounds.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_TrayEntryFlags
/// \sa SDL_GetTrayEntries
/// \sa SDL_RemoveTrayEntry
/// \sa SDL_GetTrayEntryParent
///
/// ```c
/// extern SDL_DECLSPEC SDL_TrayEntry * SDLCALL SDL_InsertTrayEntryAt(SDL_TrayMenu *menu, int pos, const char *label, SDL_TrayEntryFlags flags)
/// ```
///
/// See also:
/// - [SDL_InsertTrayEntryAt - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_InsertTrayEntryAt)
///
/// {@category tray}
Pointer<SdlTrayEntry> sdlInsertTrayEntryAt(
  Pointer<SdlTrayMenu> menu,
  int pos,
  String? label,
  int flags,
) {
  final sdlInsertTrayEntryAtLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTrayEntry> Function(
          Pointer<SdlTrayMenu> menu,
          Int32 pos,
          Pointer<ffi.Utf8> label,
          Uint32 flags,
        ),
        Pointer<SdlTrayEntry> Function(
          Pointer<SdlTrayMenu> menu,
          int pos,
          Pointer<ffi.Utf8> label,
          int flags,
        )
      >('SDL_InsertTrayEntryAt');
  final labelPointer = label != null ? label.toNativeUtf8() : nullptr;
  final result = sdlInsertTrayEntryAtLookupFunction(
    menu,
    pos,
    labelPointer,
    flags,
  );
  ffi.calloc.free(labelPointer);
  return result;
}

///
/// Sets the label of an entry.
///
/// An entry cannot change between a separator and an ordinary entry; that is,
/// it is not possible to set a non-NULL label on an entry that has a NULL
/// label (separators), or to set a NULL label to an entry that has a non-NULL
/// label. The function will silently fail if that happens.
///
/// \param entry the entry to be updated.
/// \param label the new label for the entry in UTF-8 encoding.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTrayEntries
/// \sa SDL_InsertTrayEntryAt
/// \sa SDL_GetTrayEntryLabel
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_SetTrayEntryLabel(SDL_TrayEntry *entry, const char *label)
/// ```
///
/// See also:
/// - [SDL_SetTrayEntryLabel - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetTrayEntryLabel)
///
/// {@category tray}
void sdlSetTrayEntryLabel(Pointer<SdlTrayEntry> entry, String? label) {
  final sdlSetTrayEntryLabelLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlTrayEntry> entry, Pointer<ffi.Utf8> label),
        void Function(Pointer<SdlTrayEntry> entry, Pointer<ffi.Utf8> label)
      >('SDL_SetTrayEntryLabel');
  final labelPointer = label != null ? label.toNativeUtf8() : nullptr;
  final result = sdlSetTrayEntryLabelLookupFunction(entry, labelPointer);
  ffi.calloc.free(labelPointer);
  return result;
}

///
/// Gets the label of an entry.
///
/// If the returned value is NULL, the entry is a separator.
///
/// \param entry the entry to be read.
/// \returns the label of the entry in UTF-8 encoding.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTrayEntries
/// \sa SDL_InsertTrayEntryAt
/// \sa SDL_SetTrayEntryLabel
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetTrayEntryLabel(SDL_TrayEntry *entry)
/// ```
///
/// See also:
/// - [SDL_GetTrayEntryLabel - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTrayEntryLabel)
///
/// {@category tray}
String? sdlGetTrayEntryLabel(Pointer<SdlTrayEntry> entry) {
  final sdlGetTrayEntryLabelLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(Pointer<SdlTrayEntry> entry),
        Pointer<ffi.Utf8> Function(Pointer<SdlTrayEntry> entry)
      >('SDL_GetTrayEntryLabel');
  final result = sdlGetTrayEntryLabelLookupFunction(entry);
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Sets whether or not an entry is checked.
///
/// The entry must have been created with the SDL_TRAYENTRY_CHECKBOX flag.
///
/// \param entry the entry to be updated.
/// \param checked true if the entry should be checked; false otherwise.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTrayEntries
/// \sa SDL_InsertTrayEntryAt
/// \sa SDL_GetTrayEntryChecked
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_SetTrayEntryChecked(SDL_TrayEntry *entry, bool checked)
/// ```
///
/// See also:
/// - [SDL_SetTrayEntryChecked - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetTrayEntryChecked)
///
/// {@category tray}
void sdlSetTrayEntryChecked(Pointer<SdlTrayEntry> entry, bool checked) {
  final sdlSetTrayEntryCheckedLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlTrayEntry> entry, Bool checked),
        void Function(Pointer<SdlTrayEntry> entry, bool checked)
      >('SDL_SetTrayEntryChecked');
  return sdlSetTrayEntryCheckedLookupFunction(entry, checked);
}

///
/// Gets whether or not an entry is checked.
///
/// The entry must have been created with the SDL_TRAYENTRY_CHECKBOX flag.
///
/// \param entry the entry to be read.
/// \returns true if the entry is checked; false otherwise.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTrayEntries
/// \sa SDL_InsertTrayEntryAt
/// \sa SDL_SetTrayEntryChecked
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetTrayEntryChecked(SDL_TrayEntry *entry)
/// ```
///
/// See also:
/// - [SDL_GetTrayEntryChecked - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTrayEntryChecked)
///
/// {@category tray}
bool sdlGetTrayEntryChecked(Pointer<SdlTrayEntry> entry) {
  final sdlGetTrayEntryCheckedLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTrayEntry> entry),
        bool Function(Pointer<SdlTrayEntry> entry)
      >('SDL_GetTrayEntryChecked');
  return sdlGetTrayEntryCheckedLookupFunction(entry);
}

///
/// Sets whether or not an entry is enabled.
///
/// \param entry the entry to be updated.
/// \param enabled true if the entry should be enabled; false otherwise.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTrayEntries
/// \sa SDL_InsertTrayEntryAt
/// \sa SDL_GetTrayEntryEnabled
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_SetTrayEntryEnabled(SDL_TrayEntry *entry, bool enabled)
/// ```
///
/// See also:
/// - [SDL_SetTrayEntryEnabled - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetTrayEntryEnabled)
///
/// {@category tray}
void sdlSetTrayEntryEnabled(Pointer<SdlTrayEntry> entry, bool enabled) {
  final sdlSetTrayEntryEnabledLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlTrayEntry> entry, Bool enabled),
        void Function(Pointer<SdlTrayEntry> entry, bool enabled)
      >('SDL_SetTrayEntryEnabled');
  return sdlSetTrayEntryEnabledLookupFunction(entry, enabled);
}

///
/// Gets whether or not an entry is enabled.
///
/// \param entry the entry to be read.
/// \returns true if the entry is enabled; false otherwise.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTrayEntries
/// \sa SDL_InsertTrayEntryAt
/// \sa SDL_SetTrayEntryEnabled
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetTrayEntryEnabled(SDL_TrayEntry *entry)
/// ```
///
/// See also:
/// - [SDL_GetTrayEntryEnabled - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTrayEntryEnabled)
///
/// {@category tray}
bool sdlGetTrayEntryEnabled(Pointer<SdlTrayEntry> entry) {
  final sdlGetTrayEntryEnabledLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTrayEntry> entry),
        bool Function(Pointer<SdlTrayEntry> entry)
      >('SDL_GetTrayEntryEnabled');
  return sdlGetTrayEntryEnabledLookupFunction(entry);
}

///
/// Sets a callback to be invoked when the entry is selected.
///
/// \param entry the entry to be updated.
/// \param callback a callback to be invoked when the entry is selected.
/// \param userdata an optional pointer to pass extra data to the callback when
/// it will be invoked.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetTrayEntries
/// \sa SDL_InsertTrayEntryAt
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_SetTrayEntryCallback(SDL_TrayEntry *entry, SDL_TrayCallback callback, void *userdata)
/// ```
///
/// See also:
/// - [SDL_SetTrayEntryCallback - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetTrayEntryCallback)
///
/// {@category tray}
void sdlSetTrayEntryCallback(
  Pointer<SdlTrayEntry> entry,
  Pointer<NativeFunction<SdlTrayCallback>> callback,
  Pointer<Void> userdata,
) {
  final sdlSetTrayEntryCallbackLookupFunction = _libSdl
      .lookupFunction<
        Void Function(
          Pointer<SdlTrayEntry> entry,
          Pointer<NativeFunction<SdlTrayCallback>> callback,
          Pointer<Void> userdata,
        ),
        void Function(
          Pointer<SdlTrayEntry> entry,
          Pointer<NativeFunction<SdlTrayCallback>> callback,
          Pointer<Void> userdata,
        )
      >('SDL_SetTrayEntryCallback');
  return sdlSetTrayEntryCallbackLookupFunction(entry, callback, userdata);
}

///
/// Sets a callback to be invoked when the menu is opened or closed.
///
/// The callback is invoked before the menu is displayed, so it can be used to
/// update the menu contents, and again after the menu has closed. This works
/// for both tray menus and submenus.
///
/// This is not supported on Linux, where the desktop environment doesn't
/// reliably report when a menu is opened and closed.
///
/// \param menu the menu to be updated.
/// \param callback a callback to be invoked when the menu is opened or closed.
/// \param userdata an optional pointer to pass extra data to the callback when
/// it will be invoked.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_GetTraySubmenu
/// \sa SDL_TrayMenuOpenCallback
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetTrayMenuOpenCallback(SDL_TrayMenu *menu, SDL_TrayMenuOpenCallback callback, void *userdata)
/// ```
///
/// See also:
/// - [SDL_SetTrayMenuOpenCallback - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetTrayMenuOpenCallback)
///
/// {@category tray}
bool sdlSetTrayMenuOpenCallback(
  Pointer<SdlTrayMenu> menu,
  Pointer<NativeFunction<SdlTrayMenuOpenCallback>> callback,
  Pointer<Void> userdata,
) {
  final sdlSetTrayMenuOpenCallbackLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlTrayMenu> menu,
          Pointer<NativeFunction<SdlTrayMenuOpenCallback>> callback,
          Pointer<Void> userdata,
        ),
        bool Function(
          Pointer<SdlTrayMenu> menu,
          Pointer<NativeFunction<SdlTrayMenuOpenCallback>> callback,
          Pointer<Void> userdata,
        )
      >('SDL_SetTrayMenuOpenCallback');
  return sdlSetTrayMenuOpenCallbackLookupFunction(menu, callback, userdata);
}

///
/// Simulate a click on a tray entry.
///
/// \param entry The entry to activate.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_ClickTrayEntry(SDL_TrayEntry *entry)
/// ```
///
/// See also:
/// - [SDL_ClickTrayEntry - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ClickTrayEntry)
///
/// {@category tray}
void sdlClickTrayEntry(Pointer<SdlTrayEntry> entry) {
  final sdlClickTrayEntryLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlTrayEntry> entry),
        void Function(Pointer<SdlTrayEntry> entry)
      >('SDL_ClickTrayEntry');
  return sdlClickTrayEntryLookupFunction(entry);
}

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
void sdlDestroyTray(Pointer<SdlTray> tray) {
  final sdlDestroyTrayLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlTray> tray),
        void Function(Pointer<SdlTray> tray)
      >('SDL_DestroyTray');
  return sdlDestroyTrayLookupFunction(tray);
}

///
/// Gets the menu containing a certain tray entry.
///
/// \param entry the entry for which to get the parent menu.
/// \returns the parent menu.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_InsertTrayEntryAt
///
/// ```c
/// extern SDL_DECLSPEC SDL_TrayMenu * SDLCALL SDL_GetTrayEntryParent(SDL_TrayEntry *entry)
/// ```
///
/// See also:
/// - [SDL_GetTrayEntryParent - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTrayEntryParent)
///
/// {@category tray}
Pointer<SdlTrayMenu> sdlGetTrayEntryParent(Pointer<SdlTrayEntry> entry) {
  final sdlGetTrayEntryParentLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTrayMenu> Function(Pointer<SdlTrayEntry> entry),
        Pointer<SdlTrayMenu> Function(Pointer<SdlTrayEntry> entry)
      >('SDL_GetTrayEntryParent');
  return sdlGetTrayEntryParentLookupFunction(entry);
}

///
/// Gets the entry for which the menu is a submenu, if the current menu is a
/// submenu.
///
/// Either this function or SDL_GetTrayMenuParentTray() will return non-NULL
/// for any given menu.
///
/// \param menu the menu for which to get the parent entry.
/// \returns the parent entry, or NULL if this menu is not a submenu.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CreateTraySubmenu
/// \sa SDL_GetTrayMenuParentTray
///
/// ```c
/// extern SDL_DECLSPEC SDL_TrayEntry * SDLCALL SDL_GetTrayMenuParentEntry(SDL_TrayMenu *menu)
/// ```
///
/// See also:
/// - [SDL_GetTrayMenuParentEntry - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTrayMenuParentEntry)
///
/// {@category tray}
Pointer<SdlTrayEntry> sdlGetTrayMenuParentEntry(Pointer<SdlTrayMenu> menu) {
  final sdlGetTrayMenuParentEntryLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTrayEntry> Function(Pointer<SdlTrayMenu> menu),
        Pointer<SdlTrayEntry> Function(Pointer<SdlTrayMenu> menu)
      >('SDL_GetTrayMenuParentEntry');
  return sdlGetTrayMenuParentEntryLookupFunction(menu);
}

///
/// Gets the tray for which this menu is the first-level menu, if the current
/// menu isn't a submenu.
///
/// Either this function or SDL_GetTrayMenuParentEntry() will return non-NULL
/// for any given menu.
///
/// \param menu the menu for which to get the parent enttrayry.
/// \returns the parent tray, or NULL if this menu is a submenu.
///
/// \threadsafety This function should be called on the thread that created the
/// tray.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CreateTrayMenu
/// \sa SDL_GetTrayMenuParentEntry
///
/// ```c
/// extern SDL_DECLSPEC SDL_Tray * SDLCALL SDL_GetTrayMenuParentTray(SDL_TrayMenu *menu)
/// ```
///
/// See also:
/// - [SDL_GetTrayMenuParentTray - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetTrayMenuParentTray)
///
/// {@category tray}
Pointer<SdlTray> sdlGetTrayMenuParentTray(Pointer<SdlTrayMenu> menu) {
  final sdlGetTrayMenuParentTrayLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlTray> Function(Pointer<SdlTrayMenu> menu),
        Pointer<SdlTray> Function(Pointer<SdlTrayMenu> menu)
      >('SDL_GetTrayMenuParentTray');
  return sdlGetTrayMenuParentTrayLookupFunction(menu);
}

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
bool sdlSetTrayVisible(Pointer<SdlTray> tray, bool visible) {
  final sdlSetTrayVisibleLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTray> tray, Bool visible),
        bool Function(Pointer<SdlTray> tray, bool visible)
      >('SDL_SetTrayVisible');
  return sdlSetTrayVisibleLookupFunction(tray, visible);
}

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
bool sdlGetTrayVisible(Pointer<SdlTray> tray) {
  final sdlGetTrayVisibleLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTray> tray),
        bool Function(Pointer<SdlTray> tray)
      >('SDL_GetTrayVisible');
  return sdlGetTrayVisibleLookupFunction(tray);
}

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
bool sdlShowTrayMenu(Pointer<SdlTray> tray, Pointer<SdlFPoint> position) {
  final sdlShowTrayMenuLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlTray> tray, Pointer<SdlFPoint> position),
        bool Function(Pointer<SdlTray> tray, Pointer<SdlFPoint> position)
      >('SDL_ShowTrayMenu');
  return sdlShowTrayMenuLookupFunction(tray, position);
}

///
/// Update the trays.
///
/// This is called automatically by the event loop and is only needed if you're
/// using trays but aren't handling SDL events.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_UpdateTrays(void)
/// ```
///
/// See also:
/// - [SDL_UpdateTrays - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_UpdateTrays)
///
/// {@category tray}
void sdlUpdateTrays() {
  final sdlUpdateTraysLookupFunction = _libSdl
      .lookupFunction<Void Function(), void Function()>('SDL_UpdateTrays');
  return sdlUpdateTraysLookupFunction();
}
