// THIS FILE IS GENERATED AUTOMATICALLY AND SHOULD NOT BE EDITED DIRECTLY.
part of '../sdl_filesystem.dart';

///
/// Get the directory where the application was run from.
///
/// SDL caches the result of this call internally, but the first call to this
/// function is not necessarily fast, so plan accordingly.
///
/// **macOS and iOS Specific Functionality**: If the application is in a ".app"
/// bundle, this function returns the Resource directory (e.g.
/// MyApp.app/Contents/Resources/). This behaviour can be overridden by adding
/// a property to the Info.plist file. Adding a string key with the name
/// SDL_FILESYSTEM_BASE_DIR_TYPE with a supported value will change the
/// behaviour.
///
/// Supported values for the SDL_FILESYSTEM_BASE_DIR_TYPE property (Given an
/// application in /Applications/SDLApp/MyApp.app):
///
/// - `resource`: bundle resource directory (the default). For example:
/// `/Applications/SDLApp/MyApp.app/Contents/Resources`
/// - `bundle`: the Bundle directory. For example:
/// `/Applications/SDLApp/MyApp.app/`
/// - `parent`: the containing directory of the bundle. For example:
/// `/Applications/SDLApp/`
///
/// **Android Specific Functionality**: This function returns "./", which
/// allows filesystem operations to use internal storage and the asset system.
///
/// **Nintendo 3DS Specific Functionality**: This function returns "romfs"
/// directory of the application as it is uncommon to store resources outside
/// the executable. As such it is not a writable directory.
///
/// The returned path is guaranteed to end with a path separator ('\\' on
/// Windows, '/' on most other platforms).
///
/// \returns an absolute path in UTF-8 encoding to the application data
/// directory. NULL will be returned on error or when the platform
/// doesn't implement this functionality, call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetPrefPath
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetBasePath(void)
/// ```
///
/// See also:
/// - [SDL_GetBasePath - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetBasePath)
///
/// {@category filesystem}
String? sdlGetBasePath() {
  final sdlGetBasePathLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(),
        Pointer<ffi.Utf8> Function()
      >('SDL_GetBasePath');
  final result = sdlGetBasePathLookupFunction();
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Get the user-and-app-specific path where files can be written.
///
/// Get the "pref dir". This is meant to be where users can write personal
/// files (preferences and save games, etc) that are specific to your
/// application. This directory is unique per user, per application.
///
/// This function will decide the appropriate location in the native
/// filesystem, create the directory if necessary, and return a string of the
/// absolute path to the directory in UTF-8 encoding.
///
/// On Windows, the string might look like:
///
/// `C:\\Users\\bob\\AppData\\Roaming\\My Company\\My Program Name\\`
///
/// On Linux, the string might look like:
///
/// `/home/bob/.local/share/My Program Name/`
///
/// On macOS, the string might look like:
///
/// `/Users/bob/Library/Application Support/My Program Name/`
///
/// You should assume the path returned by this function is the only safe place
/// to write files (and that SDL_GetBasePath(), while it might be writable, or
/// even the parent of the returned path, isn't where you should be writing
/// things).
///
/// Both the org and app strings may become part of a directory name, so please
/// follow these rules:
///
/// - Try to use the same org string (_including case-sensitivity_) for all
/// your applications that use this function.
/// - Always use a unique app string for each one, and make sure it never
/// changes for an app once you've decided on it.
/// - Unicode characters are legal, as long as they are UTF-8 encoded, but...
/// - ...only use letters, numbers, and spaces. Avoid punctuation like "Game
/// Name 2: Bad Guy's Revenge!" ... "Game Name 2" is sufficient.
///
/// Due to historical mistakes, `org` is allowed to be NULL or "". In such
/// cases, SDL will omit the org subdirectory, including on platforms where it
/// shouldn't, and including on platforms where this would make your app fail
/// certification for an app store. New apps should definitely specify a real
/// string for `org`.
///
/// The returned path is guaranteed to end with a path separator ('\\' on
/// Windows, '/' on most other platforms).
///
/// \param org the name of your organization.
/// \param app the name of your application.
/// \returns a UTF-8 string of the user directory in platform-dependent
/// notation. NULL if there's a problem (creating directory failed,
/// etc.). This should be freed with SDL_free() when it is no longer
/// needed.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetBasePath
///
/// ```c
/// extern SDL_DECLSPEC char * SDLCALL SDL_GetPrefPath(const char *org, const char *app)
/// ```
///
/// See also:
/// - [SDL_GetPrefPath - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetPrefPath)
///
/// {@category filesystem}
Pointer<Int8> sdlGetPrefPath(String? org, String? app) {
  final sdlGetPrefPathLookupFunction = _libSdl
      .lookupFunction<
        Pointer<Int8> Function(Pointer<ffi.Utf8> org, Pointer<ffi.Utf8> app),
        Pointer<Int8> Function(Pointer<ffi.Utf8> org, Pointer<ffi.Utf8> app)
      >('SDL_GetPrefPath');
  final orgPointer = org != null ? org.toNativeUtf8() : nullptr;
  final appPointer = app != null ? app.toNativeUtf8() : nullptr;
  final result = sdlGetPrefPathLookupFunction(orgPointer, appPointer);
  ffi.calloc
    ..free(orgPointer)
    ..free(appPointer);
  return result;
}

///
/// Get the user-and-app-specific path where cache files can be written.
///
/// Some platforms offer a designated space on the filesystem for cached data
/// (data downloaded or calculated and saved to local files to avoid the
/// expense of obtaining it again, but can be reproduced if lost).
///
/// It's possible that the system will know not to back up these specific files
/// and/or it will know to clear these files out from time to time. If
/// available, it might be useful to take advantage of this directory instead
/// of storing everything in one place.
///
/// This function will decide the appropriate location in the native
/// filesystem, create the directory if necessary, and return a string of the
/// absolute path to the directory in UTF-8 encoding.
///
/// On Windows, the string might look like:
///
/// `C:\\Users\\bob\\AppData\\Local\\My Company\\My Program Name\\`
///
/// On Linux, the string might look like:
///
/// `/home/bob/.cache/My Program Name/`
///
/// On macOS, the string might look like:
///
/// `/Users/bob/Library/Cache/My Program Name/`
///
/// This function may return NULL if there is no designated cache directory for
/// a given platform. Best practices in this case is not to treat this as a
/// fatal error, but instead fall back to SDL_GetPrefPath() as a safe place to
/// write files generically, and write cache files somewhere under that path.
///
/// Both the org and app strings may become part of a directory name, so please
/// follow these rules:
///
/// - Use the same strings you would pass to SDL_GetPrefPath!
/// - Try to use the same org string (_including case-sensitivity_) for all
/// your applications that use this function.
/// - Always use a unique app string for each one, and make sure it never
/// changes for an app once you've decided on it.
/// - Unicode characters are legal, as long as they are UTF-8 encoded, but...
/// - ...only use letters, numbers, and spaces. Avoid punctuation like "Game
/// Name 2: Bad Guy's Revenge!" ... "Game Name 2" is sufficient.
///
/// Unlike SDL_GetPrefPath(), where historical mistakes were made, `org` is
/// _not_ allowed to be NULL or "". New apps should specify proper strings here
/// (even if they need to fall back to NULL or "" for SDL_GetPrefPath() to keep
/// existing app installations working without disruption).
///
/// The returned path is guaranteed to end with a path separator ('\\' on
/// Windows, '/' on most other platforms).
///
/// \param org the name of your organization.
/// \param app the name of your application.
/// \returns a UTF-8 string of the user's cache directory in platform-dependent
/// notation. NULL if there's a problem (creating directory failed,
/// etc.). This should be freed with SDL_free() when it is no longer
/// needed. Returns NULL if platform has no separate cache directory,
/// but this isn't strictly speaking an error.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_GetPrefPath
/// \sa SDL_GetBasePath
///
/// ```c
/// extern SDL_DECLSPEC char * SDLCALL SDL_GetCachePath(const char *org, const char *app)
/// ```
///
/// See also:
/// - [SDL_GetCachePath - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetCachePath)
///
/// {@category filesystem}
Pointer<Int8> sdlGetCachePath(String? org, String? app) {
  final sdlGetCachePathLookupFunction = _libSdl
      .lookupFunction<
        Pointer<Int8> Function(Pointer<ffi.Utf8> org, Pointer<ffi.Utf8> app),
        Pointer<Int8> Function(Pointer<ffi.Utf8> org, Pointer<ffi.Utf8> app)
      >('SDL_GetCachePath');
  final orgPointer = org != null ? org.toNativeUtf8() : nullptr;
  final appPointer = app != null ? app.toNativeUtf8() : nullptr;
  final result = sdlGetCachePathLookupFunction(orgPointer, appPointer);
  ffi.calloc
    ..free(orgPointer)
    ..free(appPointer);
  return result;
}

///
/// Finds the most suitable user folder for a specific purpose.
///
/// Many OSes provide certain standard folders for certain purposes, such as
/// storing pictures, music or videos for a certain user. This function gives
/// the path for many of those special locations.
///
/// This function is specifically for _user_ folders, which are meant for the
/// user to access and manage. For application-specific folders, meant to hold
/// data for the application to manage, see SDL_GetBasePath() and
/// SDL_GetPrefPath().
///
/// The returned path is guaranteed to end with a path separator ('\\' on
/// Windows, '/' on most other platforms).
///
/// If NULL is returned, the error may be obtained with SDL_GetError().
///
/// \param folder the type of folder to find.
/// \returns either a null-terminated C string containing the full path to the
/// folder, or NULL if an error happened.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetUserFolder(SDL_Folder folder)
/// ```
///
/// See also:
/// - [SDL_GetUserFolder - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetUserFolder)
///
/// {@category filesystem}
String? sdlGetUserFolder(int folder) {
  final sdlGetUserFolderLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(Int32 folder),
        Pointer<ffi.Utf8> Function(int folder)
      >('SDL_GetUserFolder');
  final result = sdlGetUserFolderLookupFunction(folder);
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Create a directory, and any missing parent directories.
///
/// This reports success if `path` already exists as a directory.
///
/// If parent directories are missing, it will also create them. Note that if
/// this fails, it will not remove any parent directories it already made.
///
/// \param path the path of the directory to create.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_CreateDirectory(const char *path)
/// ```
///
/// See also:
/// - [SDL_CreateDirectory - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CreateDirectory)
///
/// {@category filesystem}
bool sdlCreateDirectory(String? path) {
  final sdlCreateDirectoryLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<ffi.Utf8> path),
        bool Function(Pointer<ffi.Utf8> path)
      >('SDL_CreateDirectory');
  final pathPointer = path != null ? path.toNativeUtf8() : nullptr;
  final result = sdlCreateDirectoryLookupFunction(pathPointer);
  ffi.calloc.free(pathPointer);
  return result;
}

///
/// Enumerate a directory through a callback function.
///
/// This function provides every directory entry through an app-provided
/// callback, called once for each directory entry, until all results have been
/// provided or the callback returns either SDL_ENUM_SUCCESS or
/// SDL_ENUM_FAILURE.
///
/// This will return false if there was a system problem in general, or if a
/// callback returns SDL_ENUM_FAILURE. A successful return means a callback
/// returned SDL_ENUM_SUCCESS to halt enumeration, or all directory entries
/// were enumerated.
///
/// \param path the path of the directory to enumerate.
/// \param callback a function that is called for each entry in the directory.
/// \param userdata a pointer that is passed to `callback`.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_EnumerateDirectory(const char *path, SDL_EnumerateDirectoryCallback callback, void *userdata)
/// ```
///
/// See also:
/// - [SDL_EnumerateDirectory - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_EnumerateDirectory)
///
/// {@category filesystem}
bool sdlEnumerateDirectory(
  String? path,
  Pointer<NativeFunction<SdlEnumerateDirectoryCallback>> callback,
  Pointer<Void> userdata,
) {
  final sdlEnumerateDirectoryLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<ffi.Utf8> path,
          Pointer<NativeFunction<SdlEnumerateDirectoryCallback>> callback,
          Pointer<Void> userdata,
        ),
        bool Function(
          Pointer<ffi.Utf8> path,
          Pointer<NativeFunction<SdlEnumerateDirectoryCallback>> callback,
          Pointer<Void> userdata,
        )
      >('SDL_EnumerateDirectory');
  final pathPointer = path != null ? path.toNativeUtf8() : nullptr;
  final result = sdlEnumerateDirectoryLookupFunction(
    pathPointer,
    callback,
    userdata,
  );
  ffi.calloc.free(pathPointer);
  return result;
}

///
/// Remove a file or an empty directory.
///
/// Directories that are not empty will fail; this function will not recursely
/// delete directory trees.
///
/// \param path the path to remove from the filesystem.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RemovePath(const char *path)
/// ```
///
/// See also:
/// - [SDL_RemovePath - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RemovePath)
///
/// {@category filesystem}
bool sdlRemovePath(String? path) {
  final sdlRemovePathLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<ffi.Utf8> path),
        bool Function(Pointer<ffi.Utf8> path)
      >('SDL_RemovePath');
  final pathPointer = path != null ? path.toNativeUtf8() : nullptr;
  final result = sdlRemovePathLookupFunction(pathPointer);
  ffi.calloc.free(pathPointer);
  return result;
}

///
/// Rename a file or directory.
///
/// If the file at `newpath` already exists, it will be replaced.
///
/// Note that this will not copy files across filesystems/drives/volumes, as
/// that is a much more complicated (and possibly time-consuming) operation.
///
/// Which is to say, if this function fails, SDL_CopyFile() to a temporary file
/// in the same directory as `newpath`, then SDL_RenamePath() from the
/// temporary file to `newpath` and SDL_RemovePath() on `oldpath` might work
/// for files. Renaming a non-empty directory across filesystems is
/// dramatically more complex, however.
///
/// \param oldpath the old path.
/// \param newpath the new path.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RenamePath(const char *oldpath, const char *newpath)
/// ```
///
/// See also:
/// - [SDL_RenamePath - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RenamePath)
///
/// {@category filesystem}
bool sdlRenamePath(String? oldpath, String? newpath) {
  final sdlRenamePathLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<ffi.Utf8> oldpath, Pointer<ffi.Utf8> newpath),
        bool Function(Pointer<ffi.Utf8> oldpath, Pointer<ffi.Utf8> newpath)
      >('SDL_RenamePath');
  final oldpathPointer = oldpath != null ? oldpath.toNativeUtf8() : nullptr;
  final newpathPointer = newpath != null ? newpath.toNativeUtf8() : nullptr;
  final result = sdlRenamePathLookupFunction(oldpathPointer, newpathPointer);
  ffi.calloc
    ..free(oldpathPointer)
    ..free(newpathPointer);
  return result;
}

///
/// Copy a file.
///
/// If the file at `newpath` already exists, it will be overwritten with the
/// contents of the file at `oldpath`.
///
/// This function will block until the copy is complete, which might be a
/// significant time for large files on slow disks. On some platforms, the copy
/// can be handed off to the OS itself, but on others SDL might just open both
/// paths, and read from one and write to the other.
///
/// Note that this is not an atomic operation! If something tries to read from
/// `newpath` while the copy is in progress, it will see an incomplete copy of
/// the data, and if the calling thread terminates (or the power goes out)
/// during the copy, `newpath`'s previous contents will be gone, replaced with
/// an incomplete copy of the data. To avoid this risk, it is recommended that
/// the app copy to a temporary file in the same directory as `newpath`, and if
/// the copy is successful, use SDL_RenamePath() to replace `newpath` with the
/// temporary file. This will ensure that reads of `newpath` will either see a
/// complete copy of the data, or it will see the pre-copy state of `newpath`.
///
/// This function attempts to synchronize the newly-copied data to disk before
/// returning, if the platform allows it, so that the renaming trick will not
/// have a problem in a system crash or power failure, where the file could be
/// renamed but the contents never made it from the system file cache to the
/// physical disk.
///
/// If the copy fails for any reason, the state of `newpath` is undefined. It
/// might be half a copy, it might be the untouched data of what was already
/// there, or it might be a zero-byte file, etc.
///
/// \param oldpath the old path.
/// \param newpath the new path.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread, but this
/// operation is not atomic, so the app might need to protect
/// access to specific paths from other threads if appropriate.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_CopyFile(const char *oldpath, const char *newpath)
/// ```
///
/// See also:
/// - [SDL_CopyFile - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CopyFile)
///
/// {@category filesystem}
bool sdlCopyFile(String? oldpath, String? newpath) {
  final sdlCopyFileLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<ffi.Utf8> oldpath, Pointer<ffi.Utf8> newpath),
        bool Function(Pointer<ffi.Utf8> oldpath, Pointer<ffi.Utf8> newpath)
      >('SDL_CopyFile');
  final oldpathPointer = oldpath != null ? oldpath.toNativeUtf8() : nullptr;
  final newpathPointer = newpath != null ? newpath.toNativeUtf8() : nullptr;
  final result = sdlCopyFileLookupFunction(oldpathPointer, newpathPointer);
  ffi.calloc
    ..free(oldpathPointer)
    ..free(newpathPointer);
  return result;
}

///
/// Get information about a filesystem path.
///
/// Symlinks, on filesystems that support them, are always followed, so you
/// will always get information on what the symlink eventually points to, and
/// not the symlink itself.
///
/// \param path the path to query.
/// \param info a pointer filled in with information about the path, or NULL to
/// check for the existence of a file.
/// \returns true on success or false if the file doesn't exist, or another
/// failure; call SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetPathInfo(const char *path, SDL_PathInfo *info)
/// ```
///
/// See also:
/// - [SDL_GetPathInfo - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetPathInfo)
///
/// {@category filesystem}
bool sdlGetPathInfo(String? path, Pointer<SdlPathInfo> info) {
  final sdlGetPathInfoLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<ffi.Utf8> path, Pointer<SdlPathInfo> info),
        bool Function(Pointer<ffi.Utf8> path, Pointer<SdlPathInfo> info)
      >('SDL_GetPathInfo');
  final pathPointer = path != null ? path.toNativeUtf8() : nullptr;
  final result = sdlGetPathInfoLookupFunction(pathPointer, info);
  ffi.calloc.free(pathPointer);
  return result;
}

///
/// Enumerate a directory tree, filtered by pattern, and return a list.
///
/// Files are filtered out if they don't match the string in `pattern`, which
/// may contain wildcard characters `*` (match everything) and `?` (match one
/// character). If pattern is NULL, no filtering is done and all results are
/// returned. Subdirectories are permitted, and are specified with a path
/// separator of `/`. Wildcard characters `*` and `?` never match a path
/// separator.
///
/// `flags` may be set to SDL_GLOB_CASEINSENSITIVE to make the pattern matching
/// case-insensitive.
///
/// The returned array is always NULL-terminated, for your iterating
/// convenience, but if `count` is non-NULL, on return it will contain the
/// number of items in the array, not counting the NULL terminator.
///
/// \param path the path of the directory to enumerate.
/// \param pattern the pattern that files in the directory must match. Can be
/// NULL.
/// \param flags `SDL_GLOB_*` bitflags that affect this search.
/// \param count on return, will be set to the number of items in the returned
/// array. Can be NULL.
/// \returns an array of strings on success or NULL on failure; call
/// SDL_GetError() for more information. This is a single allocation
/// that should be freed with SDL_free() when it is no longer needed.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC char ** SDLCALL SDL_GlobDirectory(const char *path, const char *pattern, SDL_GlobFlags flags, int *count)
/// ```
///
/// See also:
/// - [SDL_GlobDirectory - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GlobDirectory)
///
/// {@category filesystem}
Pointer<Pointer<Int8>> sdlGlobDirectory(
  String? path,
  String? pattern,
  int flags,
  Pointer<Int32> count,
) {
  final sdlGlobDirectoryLookupFunction = _libSdl
      .lookupFunction<
        Pointer<Pointer<Int8>> Function(
          Pointer<ffi.Utf8> path,
          Pointer<ffi.Utf8> pattern,
          Uint32 flags,
          Pointer<Int32> count,
        ),
        Pointer<Pointer<Int8>> Function(
          Pointer<ffi.Utf8> path,
          Pointer<ffi.Utf8> pattern,
          int flags,
          Pointer<Int32> count,
        )
      >('SDL_GlobDirectory');
  final pathPointer = path != null ? path.toNativeUtf8() : nullptr;
  final patternPointer = pattern != null ? pattern.toNativeUtf8() : nullptr;
  final result = sdlGlobDirectoryLookupFunction(
    pathPointer,
    patternPointer,
    flags,
    count,
  );
  ffi.calloc
    ..free(pathPointer)
    ..free(patternPointer);
  return result;
}

///
/// Get what the system believes is the "current working directory."
///
/// For systems without a concept of a current working directory, this will
/// still attempt to provide something reasonable.
///
/// SDL does not provide a means to _change_ the current working directory; for
/// platforms without this concept, this would cause surprises with file access
/// outside of SDL.
///
/// The returned path is guaranteed to end with a path separator ('\\' on
/// Windows, '/' on most other platforms).
///
/// \returns a UTF-8 string of the current working directory in
/// platform-dependent notation. NULL if there's a problem. This
/// should be freed with SDL_free() when it is no longer needed.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC char * SDLCALL SDL_GetCurrentDirectory(void)
/// ```
///
/// See also:
/// - [SDL_GetCurrentDirectory - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetCurrentDirectory)
///
/// {@category filesystem}
Pointer<Int8> sdlGetCurrentDirectory() {
  final sdlGetCurrentDirectoryLookupFunction = _libSdl
      .lookupFunction<Pointer<Int8> Function(), Pointer<Int8> Function()>(
        'SDL_GetCurrentDirectory',
      );
  return sdlGetCurrentDirectoryLookupFunction();
}
