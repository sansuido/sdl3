part of '../sdl_tray.dart';

extension SdlTrayMenuPointerEx on Pointer<SdlTrayMenu> {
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
  List<Pointer<SdlTrayEntry>> getEntries() => sdlxGetTrayEntries(this);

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
  Pointer<SdlTrayEntry> insertEntryAt(int pos, String? label, int flags) =>
      sdlInsertTrayEntryAt(this, pos, label, flags);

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
  bool setOpenCallback(
    Pointer<NativeFunction<SdlTrayMenuOpenCallback>> callback,
    Pointer<Void> userdata,
  ) => sdlSetTrayMenuOpenCallback(this, callback, userdata);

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
  Pointer<SdlTrayEntry> getParentEntry() => sdlGetTrayMenuParentEntry(this);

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
  Pointer<SdlTray> getParentTray() => sdlGetTrayMenuParentTray(this);
}
