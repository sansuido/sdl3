part of '../sdl_tray.dart';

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
SdlxRect? sdlxGetTrayIconRect(Pointer<SdlTray> tray) => ffi.using((arena) {
  final rectPtr = arena<SdlRect>();
  final ok = sdlGetTrayIconRect(tray, rectPtr);
  if (!ok) {
    return null;
  }
  return SdlxRect.fromPointer(rectPtr);
});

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
List<Pointer<SdlTrayEntry>> sdlxGetTrayEntries(Pointer<SdlTrayMenu> menu) =>
    ffi.using((arena) {
      final countPointer = arena<Int32>();
      final trayEntriesPointer = sdlGetTrayEntries(menu, countPointer);

      if (trayEntriesPointer == nullptr) {
        return [];
      }

      return [
        for (var i = 0; i < countPointer.value; i++) trayEntriesPointer[i],
      ];
    });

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
bool sdlxShowTrayMenu(Pointer<SdlTray> tray, [SdlxFPoint? position]) {
  if (position == null) {
    return sdlShowTrayMenu(tray, nullptr);
  }
  return ffi.using((arena) {
    final posPointer = position.toNative(arena);
    return sdlShowTrayMenu(tray, posPointer);
  });
}
