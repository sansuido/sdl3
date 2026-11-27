// THIS FILE IS GENERATED AUTOMATICALLY AND SHOULD NOT BE EDITED DIRECTLY.
part of '../sdl_system.dart';

///
/// Set a callback for every Windows message, run before TranslateMessage().
///
/// The callback may modify the message, and should return true if the message
/// should continue to be processed, or false to prevent further processing.
///
/// \param callback the SDL_WindowsMessageHook function to call.
/// \param userdata a pointer to pass to every iteration of `callback`.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_WindowsMessageHook
/// \sa SDL_HINT_WINDOWS_ENABLE_MESSAGELOOP
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_SetWindowsMessageHook(SDL_WindowsMessageHook callback, void *userdata)
/// ```
///
/// See also:
/// - [SDL_SetWindowsMessageHook - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetWindowsMessageHook)
///
/// {@category system}
void sdlSetWindowsMessageHook(
  Pointer<NativeFunction<SdlWindowsMessageHook>> callback,
  Pointer<Void> userdata,
) {
  final sdlSetWindowsMessageHookLookupFunction = _libSdl
      .lookupFunction<
        Void Function(
          Pointer<NativeFunction<SdlWindowsMessageHook>> callback,
          Pointer<Void> userdata,
        ),
        void Function(
          Pointer<NativeFunction<SdlWindowsMessageHook>> callback,
          Pointer<Void> userdata,
        )
      >('SDL_SetWindowsMessageHook');
  return sdlSetWindowsMessageHookLookupFunction(callback, userdata);
}

///
/// Get the D3D9 adapter index that matches the specified display.
///
/// The returned adapter index can be passed to `IDirect3D9::CreateDevice` and
/// controls on which monitor a full screen application will appear.
///
/// \param displayID the instance of the display to query.
/// \returns the D3D9 adapter index on success or -1 on failure; call
/// SDL_GetError() for more information.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC int SDLCALL SDL_GetDirect3D9AdapterIndex(SDL_DisplayID displayID)
/// ```
///
/// See also:
/// - [SDL_GetDirect3D9AdapterIndex - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetDirect3D9AdapterIndex)
///
/// {@category system}
int sdlGetDirect3D9AdapterIndex(int displayId) {
  final sdlGetDirect3D9AdapterIndexLookupFunction = _libSdl
      .lookupFunction<
        Int32 Function(Uint32 displayId),
        int Function(int displayId)
      >('SDL_GetDirect3D9AdapterIndex');
  return sdlGetDirect3D9AdapterIndexLookupFunction(displayId);
}

///
/// Get the DXGI Adapter and Output indices for the specified display.
///
/// The DXGI Adapter and Output indices can be passed to `EnumAdapters` and
/// `EnumOutputs` respectively to get the objects required to create a DX10 or
/// DX11 device and swap chain.
///
/// \param displayID the instance of the display to query.
/// \param adapterIndex a pointer to be filled in with the adapter index.
/// \param outputIndex a pointer to be filled in with the output index.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetDXGIOutputInfo(SDL_DisplayID displayID, int *adapterIndex, int *outputIndex)
/// ```
///
/// See also:
/// - [SDL_GetDXGIOutputInfo - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetDXGIOutputInfo)
///
/// {@category system}
bool sdlGetDxgiOutputInfo(
  int displayId,
  Pointer<Int32> adapterIndex,
  Pointer<Int32> outputIndex,
) {
  final sdlGetDxgiOutputInfoLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Uint32 displayId,
          Pointer<Int32> adapterIndex,
          Pointer<Int32> outputIndex,
        ),
        bool Function(
          int displayId,
          Pointer<Int32> adapterIndex,
          Pointer<Int32> outputIndex,
        )
      >('SDL_GetDXGIOutputInfo');
  return sdlGetDxgiOutputInfoLookupFunction(
    displayId,
    adapterIndex,
    outputIndex,
  );
}

///
/// Set a callback for every X11 event.
///
/// The callback may modify the event, and should return true if the event
/// should continue to be processed, or false to prevent further processing.
///
/// \param callback the SDL_X11EventHook function to call.
/// \param userdata a pointer to pass to every iteration of `callback`.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_SetX11EventHook(SDL_X11EventHook callback, void *userdata)
/// ```
///
/// See also:
/// - [SDL_SetX11EventHook - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetX11EventHook)
///
/// {@category system}
void sdlSetX11EventHook(
  Pointer<NativeFunction<SdlX11EventHook>> callback,
  Pointer<Void> userdata,
) {
  final sdlSetX11EventHookLookupFunction = _libSdl
      .lookupFunction<
        Void Function(
          Pointer<NativeFunction<SdlX11EventHook>> callback,
          Pointer<Void> userdata,
        ),
        void Function(
          Pointer<NativeFunction<SdlX11EventHook>> callback,
          Pointer<Void> userdata,
        )
      >('SDL_SetX11EventHook');
  return sdlSetX11EventHookLookupFunction(callback, userdata);
}

///
/// Sets the UNIX nice value for a thread.
///
/// This uses setpriority() if possible, and RealtimeKit if available.
///
/// \param threadID the Unix thread ID to change priority of.
/// \param priority the new, Unix-specific, priority value.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetLinuxThreadPriority(Sint64 threadID, int priority)
/// ```
///
/// See also:
/// - [SDL_SetLinuxThreadPriority - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetLinuxThreadPriority)
///
/// {@category system}
bool sdlSetLinuxThreadPriority(int threadId, int priority) {
  final sdlSetLinuxThreadPriorityLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Int64 threadId, Int32 priority),
        bool Function(int threadId, int priority)
      >('SDL_SetLinuxThreadPriority');
  return sdlSetLinuxThreadPriorityLookupFunction(threadId, priority);
}

///
/// Sets the priority (not nice level) and scheduling policy for a thread.
///
/// This uses setpriority() if possible, and RealtimeKit if available.
///
/// \param threadID the Unix thread ID to change priority of.
/// \param sdlPriority the new SDL_ThreadPriority value.
/// \param schedPolicy the new scheduling policy (SCHED_FIFO, SCHED_RR,
/// SCHED_OTHER, etc...).
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetLinuxThreadPriorityAndPolicy(Sint64 threadID, int sdlPriority, int schedPolicy)
/// ```
///
/// See also:
/// - [SDL_SetLinuxThreadPriorityAndPolicy - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetLinuxThreadPriorityAndPolicy)
///
/// {@category system}
bool sdlSetLinuxThreadPriorityAndPolicy(
  int threadId,
  int sdlPriority,
  int schedPolicy,
) {
  final sdlSetLinuxThreadPriorityAndPolicyLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Int64 threadId, Int32 sdlPriority, Int32 schedPolicy),
        bool Function(int threadId, int sdlPriority, int schedPolicy)
      >('SDL_SetLinuxThreadPriorityAndPolicy');
  return sdlSetLinuxThreadPriorityAndPolicyLookupFunction(
    threadId,
    sdlPriority,
    schedPolicy,
  );
}

///
/// Use this function to set the animation callback on Apple iOS.
///
/// The function prototype for `callback` is:
///
/// ```c
/// void callback(void *callbackParam);
/// ```
///
/// Where its parameter, `callbackParam`, is what was passed as `callbackParam`
/// to SDL_SetiOSAnimationCallback().
///
/// This function is only available on Apple iOS.
///
/// For more information see:
///
/// https://wiki.libsdl.org/SDL3/README-ios
///
/// Note that if you use the "main callbacks" instead of a standard C `main`
/// function, you don't have to use this API, as SDL will manage this for you.
///
/// Details on main callbacks are here:
///
/// https://wiki.libsdl.org/SDL3/README-main-functions
///
/// \param window the window for which the animation callback should be set.
/// \param interval the number of frames after which **callback** will be
/// called.
/// \param callback the function to call for every frame.
/// \param callbackParam a pointer that is passed to `callback`.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetiOSEventPump
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetiOSAnimationCallback(SDL_Window *window, int interval, SDL_iOSAnimationCallback callback, void *callbackParam)
/// ```
///
/// See also:
/// - [SDL_SetiOSAnimationCallback - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetiOSAnimationCallback)
///
/// {@category system}
bool sdlSetiOsAnimationCallback(
  Pointer<SdlWindow> window,
  int interval,
  Pointer<NativeFunction<SdlIOsAnimationCallback>> callback,
  Pointer<Void> callbackParam,
) {
  final sdlSetiOsAnimationCallbackLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlWindow> window,
          Int32 interval,
          Pointer<NativeFunction<SdlIOsAnimationCallback>> callback,
          Pointer<Void> callbackParam,
        ),
        bool Function(
          Pointer<SdlWindow> window,
          int interval,
          Pointer<NativeFunction<SdlIOsAnimationCallback>> callback,
          Pointer<Void> callbackParam,
        )
      >('SDL_SetiOSAnimationCallback');
  return sdlSetiOsAnimationCallbackLookupFunction(
    window,
    interval,
    callback,
    callbackParam,
  );
}

///
/// Use this function to enable or disable the SDL event pump on Apple iOS.
///
/// This function is only available on Apple iOS.
///
/// \param enabled true to enable the event pump, false to disable it.
///
/// \threadsafety This function should only be called on the main thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetiOSAnimationCallback
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_SetiOSEventPump(bool enabled)
/// ```
///
/// See also:
/// - [SDL_SetiOSEventPump - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetiOSEventPump)
///
/// {@category system}
void sdlSetiOsEventPump(bool enabled) {
  final sdlSetiOsEventPumpLookupFunction = _libSdl
      .lookupFunction<Void Function(Bool enabled), void Function(bool enabled)>(
        'SDL_SetiOSEventPump',
      );
  return sdlSetiOsEventPumpLookupFunction(enabled);
}

///
/// Get the Android Java Native Interface Environment of the current thread.
///
/// This is the JNIEnv one needs to access the Java virtual machine from native
/// code, and is needed for many Android APIs to be usable from C.
///
/// The prototype of the function in SDL's code actually declare a void* return
/// type, even if the implementation returns a pointer to a JNIEnv. The
/// rationale being that the SDL headers can avoid including jni.h.
///
/// \returns a pointer to Java native interface object (JNIEnv) to which the
/// current thread is attached, or NULL on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetAndroidActivity
///
/// ```c
/// extern SDL_DECLSPEC void * SDLCALL SDL_GetAndroidJNIEnv(void)
/// ```
///
/// See also:
/// - [SDL_GetAndroidJNIEnv - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAndroidJNIEnv)
///
/// {@category system}
Pointer<Void> sdlGetAndroidJniEnv() {
  final sdlGetAndroidJniEnvLookupFunction = _libSdl
      .lookupFunction<Pointer<Void> Function(), Pointer<Void> Function()>(
        'SDL_GetAndroidJNIEnv',
      );
  return sdlGetAndroidJniEnvLookupFunction();
}

///
/// Retrieve the Java instance of the Android activity class.
///
/// The prototype of the function in SDL's code actually declares a void*
/// return type, even if the implementation returns a jobject. The rationale
/// being that the SDL headers can avoid including jni.h.
///
/// The jobject returned by the function is a local reference and must be
/// released by the caller. See the PushLocalFrame() and PopLocalFrame() or
/// DeleteLocalRef() functions of the Java native interface:
///
/// https://docs.oracle.com/javase/1.5.0/docs/guide/jni/spec/functions.html
///
/// \returns the jobject representing the instance of the Activity class of the
/// Android application, or NULL on failure; call SDL_GetError() for
/// more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetAndroidJNIEnv
///
/// ```c
/// extern SDL_DECLSPEC void * SDLCALL SDL_GetAndroidActivity(void)
/// ```
///
/// See also:
/// - [SDL_GetAndroidActivity - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAndroidActivity)
///
/// {@category system}
Pointer<Void> sdlGetAndroidActivity() {
  final sdlGetAndroidActivityLookupFunction = _libSdl
      .lookupFunction<Pointer<Void> Function(), Pointer<Void> Function()>(
        'SDL_GetAndroidActivity',
      );
  return sdlGetAndroidActivityLookupFunction();
}

///
/// Query Android API level of the current device.
///
/// - API level 35: Android 15 (VANILLA_ICE_CREAM)
/// - API level 34: Android 14 (UPSIDE_DOWN_CAKE)
/// - API level 33: Android 13 (TIRAMISU)
/// - API level 32: Android 12L (S_V2)
/// - API level 31: Android 12 (S)
/// - API level 30: Android 11 (R)
/// - API level 29: Android 10 (Q)
/// - API level 28: Android 9 (P)
/// - API level 27: Android 8.1 (O_MR1)
/// - API level 26: Android 8.0 (O)
/// - API level 25: Android 7.1 (N_MR1)
/// - API level 24: Android 7.0 (N)
/// - API level 23: Android 6.0 (M)
/// - API level 22: Android 5.1 (LOLLIPOP_MR1)
/// - API level 21: Android 5.0 (LOLLIPOP, L)
/// - API level 20: Android 4.4W (KITKAT_WATCH)
/// - API level 19: Android 4.4 (KITKAT)
/// - API level 18: Android 4.3 (JELLY_BEAN_MR2)
/// - API level 17: Android 4.2 (JELLY_BEAN_MR1)
/// - API level 16: Android 4.1 (JELLY_BEAN)
/// - API level 15: Android 4.0.3 (ICE_CREAM_SANDWICH_MR1)
/// - API level 14: Android 4.0 (ICE_CREAM_SANDWICH)
/// - API level 13: Android 3.2 (HONEYCOMB_MR2)
/// - API level 12: Android 3.1 (HONEYCOMB_MR1)
/// - API level 11: Android 3.0 (HONEYCOMB)
/// - API level 10: Android 2.3.3 (GINGERBREAD_MR1)
///
/// \returns the Android API level.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC int SDLCALL SDL_GetAndroidSDKVersion(void)
/// ```
///
/// See also:
/// - [SDL_GetAndroidSDKVersion - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAndroidSDKVersion)
///
/// {@category system}
int sdlGetAndroidSdkVersion() {
  final sdlGetAndroidSdkVersionLookupFunction = _libSdl
      .lookupFunction<Int32 Function(), int Function()>(
        'SDL_GetAndroidSDKVersion',
      );
  return sdlGetAndroidSdkVersionLookupFunction();
}

///
/// Query if the application is running on a Chromebook.
///
/// \returns true if this is a Chromebook, false otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_IsChromebook(void)
/// ```
///
/// See also:
/// - [SDL_IsChromebook - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_IsChromebook)
///
/// {@category system}
bool sdlIsChromebook() {
  final sdlIsChromebookLookupFunction = _libSdl
      .lookupFunction<Bool Function(), bool Function()>('SDL_IsChromebook');
  return sdlIsChromebookLookupFunction();
}

///
/// Query if the application is running on a Samsung DeX docking station.
///
/// \returns true if this is a DeX docking station, false otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_IsDeXMode(void)
/// ```
///
/// See also:
/// - [SDL_IsDeXMode - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_IsDeXMode)
///
/// {@category system}
bool sdlIsDeXMode() {
  final sdlIsDeXModeLookupFunction = _libSdl
      .lookupFunction<Bool Function(), bool Function()>('SDL_IsDeXMode');
  return sdlIsDeXModeLookupFunction();
}

///
/// Query if the application is running on Google Play Games on PC
///
/// \returns true if this is Google Play Games on PC, false otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_IsGooglePlayOnPC(void)
/// ```
///
/// See also:
/// - [SDL_IsGooglePlayOnPC - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_IsGooglePlayOnPC)
///
/// {@category system}
bool sdlIsGooglePlayOnPc() {
  final sdlIsGooglePlayOnPcLookupFunction = _libSdl
      .lookupFunction<Bool Function(), bool Function()>('SDL_IsGooglePlayOnPC');
  return sdlIsGooglePlayOnPcLookupFunction();
}

///
/// Trigger the Android system back button behavior.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_SendAndroidBackButton(void)
/// ```
///
/// See also:
/// - [SDL_SendAndroidBackButton - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SendAndroidBackButton)
///
/// {@category system}
void sdlSendAndroidBackButton() {
  final sdlSendAndroidBackButtonLookupFunction = _libSdl
      .lookupFunction<Void Function(), void Function()>(
        'SDL_SendAndroidBackButton',
      );
  return sdlSendAndroidBackButtonLookupFunction();
}

///
/// Get the path used for internal storage for this Android application.
///
/// This path is unique to your application and cannot be written to by other
/// applications.
///
/// Your internal storage path is typically:
/// `/data/data/your.app.package/files`.
///
/// This is a C wrapper over `android.content.Context.getFilesDir()`:
///
/// https://developer.android.com/reference/android/content/Context#getFilesDir()
///
/// \returns the path used for internal storage or NULL on failure; call
/// SDL_GetError() for more information.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetAndroidExternalStoragePath
/// \sa SDL_GetAndroidCachePath
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetAndroidInternalStoragePath(void)
/// ```
///
/// See also:
/// - [SDL_GetAndroidInternalStoragePath - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAndroidInternalStoragePath)
///
/// {@category system}
String? sdlGetAndroidInternalStoragePath() {
  final sdlGetAndroidInternalStoragePathLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(),
        Pointer<ffi.Utf8> Function()
      >('SDL_GetAndroidInternalStoragePath');
  final result = sdlGetAndroidInternalStoragePathLookupFunction();
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Get the current state of external storage for this Android application.
///
/// The current state of external storage, a bitmask of these values:
/// `SDL_ANDROID_EXTERNAL_STORAGE_READ`, `SDL_ANDROID_EXTERNAL_STORAGE_WRITE`.
///
/// If external storage is currently unavailable, this will return 0.
///
/// \returns the current state of external storage, or 0 if external storage is
/// currently unavailable.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetAndroidExternalStoragePath
///
/// ```c
/// extern SDL_DECLSPEC Uint32 SDLCALL SDL_GetAndroidExternalStorageState(void)
/// ```
///
/// See also:
/// - [SDL_GetAndroidExternalStorageState - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAndroidExternalStorageState)
///
/// {@category system}
int sdlGetAndroidExternalStorageState() {
  final sdlGetAndroidExternalStorageStateLookupFunction = _libSdl
      .lookupFunction<Uint32 Function(), int Function()>(
        'SDL_GetAndroidExternalStorageState',
      );
  return sdlGetAndroidExternalStorageStateLookupFunction();
}

///
/// Get the path used for external storage for this Android application.
///
/// This path is unique to your application, but is public and can be written
/// to by other applications.
///
/// Your external storage path is typically:
/// `/storage/sdcard0/Android/data/your.app.package/files`.
///
/// This is a C wrapper over `android.content.Context.getExternalFilesDir()`:
///
/// https://developer.android.com/reference/android/content/Context#getExternalFilesDir()
///
/// \returns the path used for external storage for this application on success
/// or NULL on failure; call SDL_GetError() for more information.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetAndroidExternalStorageState
/// \sa SDL_GetAndroidInternalStoragePath
/// \sa SDL_GetAndroidCachePath
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetAndroidExternalStoragePath(void)
/// ```
///
/// See also:
/// - [SDL_GetAndroidExternalStoragePath - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAndroidExternalStoragePath)
///
/// {@category system}
String? sdlGetAndroidExternalStoragePath() {
  final sdlGetAndroidExternalStoragePathLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(),
        Pointer<ffi.Utf8> Function()
      >('SDL_GetAndroidExternalStoragePath');
  final result = sdlGetAndroidExternalStoragePathLookupFunction();
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Get the path used for caching data for this Android application.
///
/// This path is unique to your application, but is public and can be written
/// to by other applications.
///
/// Your cache path is typically: `/data/data/your.app.package/cache/`.
///
/// This is a C wrapper over `android.content.Context.getCacheDir()`:
///
/// https://developer.android.com/reference/android/content/Context#getCacheDir()
///
/// \returns the path used for caches for this application on success or NULL
/// on failure; call SDL_GetError() for more information.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetAndroidInternalStoragePath
/// \sa SDL_GetAndroidExternalStoragePath
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetAndroidCachePath(void)
/// ```
///
/// See also:
/// - [SDL_GetAndroidCachePath - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAndroidCachePath)
///
/// {@category system}
String? sdlGetAndroidCachePath() {
  final sdlGetAndroidCachePathLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(),
        Pointer<ffi.Utf8> Function()
      >('SDL_GetAndroidCachePath');
  final result = sdlGetAndroidCachePathLookupFunction();
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Request permissions at runtime, asynchronously.
///
/// You do not need to call this for built-in functionality of SDL; recording
/// from a microphone or reading images from a camera, using standard SDL APIs,
/// will manage permission requests for you.
///
/// This function never blocks. Instead, the app-supplied callback will be
/// called when a decision has been made. This callback may happen on a
/// different thread, and possibly much later, as it might wait on a user to
/// respond to a system dialog. If permission has already been granted for a
/// specific entitlement, the callback will still fire, probably on the current
/// thread and before this function returns.
///
/// If the request submission fails, this function returns false and the
/// callback will NOT be called, but this should only happen in catastrophic
/// conditions, like memory running out. Normally there will be a yes or no to
/// the request through the callback.
///
/// For the `permission` parameter, choose a value from here:
///
/// https://developer.android.com/reference/android/Manifest.permission
///
/// \param permission the permission to request.
/// \param cb the callback to trigger when the request has a response.
/// \param userdata an app-controlled pointer that is passed to the callback.
/// \returns true if the request was submitted, false if there was an error
/// submitting. The result of the request is only ever reported
/// through the callback, not this return value.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RequestAndroidPermission(const char *permission, SDL_RequestAndroidPermissionCallback cb, void *userdata)
/// ```
///
/// See also:
/// - [SDL_RequestAndroidPermission - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RequestAndroidPermission)
///
/// {@category system}
bool sdlRequestAndroidPermission(
  String? permission,
  Pointer<NativeFunction<SdlRequestAndroidPermissionCallback>> cb,
  Pointer<Void> userdata,
) {
  final sdlRequestAndroidPermissionLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<ffi.Utf8> permission,
          Pointer<NativeFunction<SdlRequestAndroidPermissionCallback>> cb,
          Pointer<Void> userdata,
        ),
        bool Function(
          Pointer<ffi.Utf8> permission,
          Pointer<NativeFunction<SdlRequestAndroidPermissionCallback>> cb,
          Pointer<Void> userdata,
        )
      >('SDL_RequestAndroidPermission');
  final permissionPointer = permission != null
      ? permission.toNativeUtf8()
      : nullptr;
  final result = sdlRequestAndroidPermissionLookupFunction(
    permissionPointer,
    cb,
    userdata,
  );
  ffi.calloc.free(permissionPointer);
  return result;
}

///
/// Shows an Android toast notification.
///
/// Toasts are a sort of lightweight notification that are unique to Android.
///
/// https://developer.android.com/guide/topics/ui/notifiers/toasts
///
/// Shows toast in UI thread.
///
/// For the `gravity` parameter, choose a value from here, or -1 if you don't
/// have a preference:
///
/// https://developer.android.com/reference/android/view/Gravity
///
/// \param message text message to be shown.
/// \param duration 0=short, 1=long.
/// \param gravity where the notification should appear on the screen.
/// \param xoffset set this parameter only when gravity >=0.
/// \param yoffset set this parameter only when gravity >=0.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_ShowAndroidToast(const char *message, int duration, int gravity, int xoffset, int yoffset)
/// ```
///
/// See also:
/// - [SDL_ShowAndroidToast - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ShowAndroidToast)
///
/// {@category system}
bool sdlShowAndroidToast(
  String? message,
  int duration,
  int gravity,
  int xoffset,
  int yoffset,
) {
  final sdlShowAndroidToastLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<ffi.Utf8> message,
          Int32 duration,
          Int32 gravity,
          Int32 xoffset,
          Int32 yoffset,
        ),
        bool Function(
          Pointer<ffi.Utf8> message,
          int duration,
          int gravity,
          int xoffset,
          int yoffset,
        )
      >('SDL_ShowAndroidToast');
  final messagePointer = message != null ? message.toNativeUtf8() : nullptr;
  final result = sdlShowAndroidToastLookupFunction(
    messagePointer,
    duration,
    gravity,
    xoffset,
    yoffset,
  );
  ffi.calloc.free(messagePointer);
  return result;
}

///
/// Send a user command to SDLActivity.
///
/// Override "boolean onUnhandledMessage(Message msg)" to handle the message.
///
/// \param command user command that must be greater or equal to 0x8000.
/// \param param user parameter.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SendAndroidMessage(Uint32 command, int param)
/// ```
///
/// See also:
/// - [SDL_SendAndroidMessage - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SendAndroidMessage)
///
/// {@category system}
bool sdlSendAndroidMessage(int command, int param) {
  final sdlSendAndroidMessageLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Uint32 command, Int32 param),
        bool Function(int command, int param)
      >('SDL_SendAndroidMessage');
  return sdlSendAndroidMessageLookupFunction(command, param);
}

///
/// Query OpenHarmony API level of the current device.
///
/// - API level 20: OpenHarmony 6.0.0
/// - API level 18: OpenHarmony 5.1.0
/// - API level 16: OpenHarmony 5.0.4
/// - API level 15: OpenHarmony 5.0.3
/// - API level 14: OpenHarmony 5.0.2
/// - API level 13: OpenHarmony 5.0.1
/// - API level 12: OpenHarmony 5.0.0
/// - API level 11: OpenHarmony 4.1.0
/// - API level 10: OpenHarmony 4.0.0
/// - API level 9: OpenHarmony 3.2.0
///
/// \returns the OpenHarmony API level.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// ```c
/// extern SDL_DECLSPEC int SDLCALL SDL_GetOpenHarmonySDKVersion(void)
/// ```
///
/// See also:
/// - [SDL_GetOpenHarmonySDKVersion - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetOpenHarmonySDKVersion)
///
/// {@category system}
int sdlGetOpenHarmonySdkVersion() {
  final sdlGetOpenHarmonySdkVersionLookupFunction = _libSdl
      .lookupFunction<Int32 Function(), int Function()>(
        'SDL_GetOpenHarmonySDKVersion',
      );
  return sdlGetOpenHarmonySdkVersionLookupFunction();
}

///
/// Get the path used for internal storage for this OpenHarmony application.
///
/// This path is unique to your application and cannot be written to by other
/// applications.
///
/// Your internal storage path is typically: `/data/storage/el2/base/files`.
///
/// \returns the path used for internal storage or NULL on failure; call
/// SDL_GetError() for more information.
///
/// \since This function is available since SDL 3.6.0.
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetOpenHarmonyInternalStoragePath(void)
/// ```
///
/// See also:
/// - [SDL_GetOpenHarmonyInternalStoragePath - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetOpenHarmonyInternalStoragePath)
///
/// {@category system}
String? sdlGetOpenHarmonyInternalStoragePath() {
  final sdlGetOpenHarmonyInternalStoragePathLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(),
        Pointer<ffi.Utf8> Function()
      >('SDL_GetOpenHarmonyInternalStoragePath');
  final result = sdlGetOpenHarmonyInternalStoragePathLookupFunction();
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Request permissions at runtime, asynchronously.
///
/// You do not need to call this for built-in functionality of SDL; recording
/// from a microphone or reading images from a camera, using standard SDL APIs,
/// will manage permission requests for you.
///
/// This function never blocks. Instead, the app-supplied callback will be
/// called when a decision has been made. This callback may happen on a
/// different thread, and possibly much later, as it might wait on a user to
/// respond to a system dialog. If permission has already been granted for a
/// specific entitlement, the callback will still fire, probably on the current
/// thread and before this function returns.
///
/// If the request submission fails, this function returns false and the
/// callback will NOT be called, but this should only happen in catastrophic
/// conditions, like memory running out. Normally there will be a yes or no to
/// the request through the callback.
///
/// For the `permission` parameter, choose a value from here:
///
/// https://developer.huawei.com/consumer/en/doc/harmonyos-guides/app-permissions
///
/// Strings should be in the form of "ohos.permission.PERMISSION_NAME".
///
/// \param permission the permission to request.
/// \param cb the callback to trigger when the request has a response.
/// \param userdata an app-controlled pointer that is passed to the callback.
/// \returns true if the request was submitted, false if there was an error
/// submitting. The result of the request is only ever reported
/// through the callback, not this return value.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RequestOpenHarmonyPermission(const char *permission, SDL_RequestOpenHarmonyPermissionCallback cb, void *userdata)
/// ```
///
/// See also:
/// - [SDL_RequestOpenHarmonyPermission - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RequestOpenHarmonyPermission)
///
/// {@category system}
bool sdlRequestOpenHarmonyPermission(
  String? permission,
  Pointer<NativeFunction<SdlRequestOpenHarmonyPermissionCallback>> cb,
  Pointer<Void> userdata,
) {
  final sdlRequestOpenHarmonyPermissionLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<ffi.Utf8> permission,
          Pointer<NativeFunction<SdlRequestOpenHarmonyPermissionCallback>> cb,
          Pointer<Void> userdata,
        ),
        bool Function(
          Pointer<ffi.Utf8> permission,
          Pointer<NativeFunction<SdlRequestOpenHarmonyPermissionCallback>> cb,
          Pointer<Void> userdata,
        )
      >('SDL_RequestOpenHarmonyPermission');
  final permissionPointer = permission != null
      ? permission.toNativeUtf8()
      : nullptr;
  final result = sdlRequestOpenHarmonyPermissionLookupFunction(
    permissionPointer,
    cb,
    userdata,
  );
  ffi.calloc.free(permissionPointer);
  return result;
}

///
/// Query if the current device is a phone.
///
/// If SDL can't determine this, it will return false.
///
/// \returns true if the device is a phone, false otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_IsTablet
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_IsPhone(void)
/// ```
///
/// See also:
/// - [SDL_IsPhone - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_IsPhone)
///
/// {@category system}
bool sdlIsPhone() {
  final sdlIsPhoneLookupFunction = _libSdl
      .lookupFunction<Bool Function(), bool Function()>('SDL_IsPhone');
  return sdlIsPhoneLookupFunction();
}

///
/// Query if the current device is a tablet.
///
/// If SDL can't determine this, it will return false.
///
/// \returns true if the device is a tablet, false otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_IsPhone
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_IsTablet(void)
/// ```
///
/// See also:
/// - [SDL_IsTablet - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_IsTablet)
///
/// {@category system}
bool sdlIsTablet() {
  final sdlIsTabletLookupFunction = _libSdl
      .lookupFunction<Bool Function(), bool Function()>('SDL_IsTablet');
  return sdlIsTabletLookupFunction();
}

///
/// Query if the current device is a TV.
///
/// If SDL can't determine this, it will return false.
///
/// \returns true if the device is a TV, false otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_IsTV(void)
/// ```
///
/// See also:
/// - [SDL_IsTV - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_IsTV)
///
/// {@category system}
bool sdlIsTv() {
  final sdlIsTvLookupFunction = _libSdl
      .lookupFunction<Bool Function(), bool Function()>('SDL_IsTV');
  return sdlIsTvLookupFunction();
}

///
/// Get the form factor of the current device.
///
/// This function guesses what the device may be, but may report inaccurate or
/// outright wrong results. For example, it may report a laptop as a desktop,
/// or a car device as a phone.
///
/// Depending on the usage, there may be different functions better suited for
/// each purpose. For example, activating touch controls can be done by
/// detecting the presence of a touchscreen rather than restricting to phones
/// and tablets.
///
/// \returns the best guess for the form factor of the current device.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_FormFactor
/// \sa SDL_GetDeviceFormFactorName
///
/// ```c
/// extern SDL_DECLSPEC SDL_FormFactor SDLCALL SDL_GetDeviceFormFactor(void)
/// ```
///
/// See also:
/// - [SDL_GetDeviceFormFactor - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetDeviceFormFactor)
///
/// {@category system}
int sdlGetDeviceFormFactor() {
  final sdlGetDeviceFormFactorLookupFunction = _libSdl
      .lookupFunction<Int32 Function(), int Function()>(
        'SDL_GetDeviceFormFactor',
      );
  return sdlGetDeviceFormFactorLookupFunction();
}

///
/// Get a short name for the current device.
///
/// The name will be in English.
///
/// \param form_factor the form factor to query.
/// \returns a human-readable name for the given form factor, or
/// "SDL_FORMFACTOR_UNKNOWN" if the form factor isn't recognized.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_FormFactor
/// \sa SDL_GetDeviceFormFactor
///
/// ```c
/// extern SDL_DECLSPEC const char* SDLCALL SDL_GetDeviceFormFactorName(SDL_FormFactor form_factor)
/// ```
///
/// See also:
/// - [SDL_GetDeviceFormFactorName - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetDeviceFormFactorName)
///
/// {@category system}
String? sdlGetDeviceFormFactorName(int formFactor) {
  final sdlGetDeviceFormFactorNameLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(Int32 formFactor),
        Pointer<ffi.Utf8> Function(int formFactor)
      >('SDL_GetDeviceFormFactorName');
  final result = sdlGetDeviceFormFactorNameLookupFunction(formFactor);
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Get the application sandbox environment, if any.
///
/// Note that a sandbox type of `SDL_SANDBOX_UNKNOWN_CONTAINER` does not
/// necessarily imply that the container acts a security boundry.
///
/// \returns the application sandbox environment or SDL_SANDBOX_NONE if the
/// application is not running in a sandbox environment.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_Sandbox SDLCALL SDL_GetSandbox(void)
/// ```
///
/// See also:
/// - [SDL_GetSandbox - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetSandbox)
///
/// {@category system}
int sdlGetSandbox() {
  final sdlGetSandboxLookupFunction = _libSdl
      .lookupFunction<Int32 Function(), int Function()>('SDL_GetSandbox');
  return sdlGetSandboxLookupFunction();
}

///
/// Let iOS apps with external event handling report
/// onApplicationWillTerminate.
///
/// This functions allows iOS apps that have their own event handling to hook
/// into SDL to generate SDL events. This maps directly to an iOS-specific
/// event, but since it doesn't do anything iOS-specific internally, it is
/// available on all platforms, in case it might be useful for some specific
/// paradigm. Most apps do not need to use this directly; SDL's internal event
/// code will handle all this for windows created by SDL_CreateWindow!
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_OnApplicationWillTerminate(void)
/// ```
///
/// See also:
/// - [SDL_OnApplicationWillTerminate - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_OnApplicationWillTerminate)
///
/// {@category system}
void sdlOnApplicationWillTerminate() {
  final sdlOnApplicationWillTerminateLookupFunction = _libSdl
      .lookupFunction<Void Function(), void Function()>(
        'SDL_OnApplicationWillTerminate',
      );
  return sdlOnApplicationWillTerminateLookupFunction();
}

///
/// Let iOS apps with external event handling report
/// onApplicationDidReceiveMemoryWarning.
///
/// This functions allows iOS apps that have their own event handling to hook
/// into SDL to generate SDL events. This maps directly to an iOS-specific
/// event, but since it doesn't do anything iOS-specific internally, it is
/// available on all platforms, in case it might be useful for some specific
/// paradigm. Most apps do not need to use this directly; SDL's internal event
/// code will handle all this for windows created by SDL_CreateWindow!
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_OnApplicationDidReceiveMemoryWarning(void)
/// ```
///
/// See also:
/// - [SDL_OnApplicationDidReceiveMemoryWarning - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_OnApplicationDidReceiveMemoryWarning)
///
/// {@category system}
void sdlOnApplicationDidReceiveMemoryWarning() {
  final sdlOnApplicationDidReceiveMemoryWarningLookupFunction = _libSdl
      .lookupFunction<Void Function(), void Function()>(
        'SDL_OnApplicationDidReceiveMemoryWarning',
      );
  return sdlOnApplicationDidReceiveMemoryWarningLookupFunction();
}

///
/// Let iOS apps with external event handling report
/// onApplicationWillResignActive.
///
/// This functions allows iOS apps that have their own event handling to hook
/// into SDL to generate SDL events. This maps directly to an iOS-specific
/// event, but since it doesn't do anything iOS-specific internally, it is
/// available on all platforms, in case it might be useful for some specific
/// paradigm. Most apps do not need to use this directly; SDL's internal event
/// code will handle all this for windows created by SDL_CreateWindow!
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_OnApplicationWillEnterBackground(void)
/// ```
///
/// See also:
/// - [SDL_OnApplicationWillEnterBackground - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_OnApplicationWillEnterBackground)
///
/// {@category system}
void sdlOnApplicationWillEnterBackground() {
  final sdlOnApplicationWillEnterBackgroundLookupFunction = _libSdl
      .lookupFunction<Void Function(), void Function()>(
        'SDL_OnApplicationWillEnterBackground',
      );
  return sdlOnApplicationWillEnterBackgroundLookupFunction();
}

///
/// Let iOS apps with external event handling report
/// onApplicationDidEnterBackground.
///
/// This functions allows iOS apps that have their own event handling to hook
/// into SDL to generate SDL events. This maps directly to an iOS-specific
/// event, but since it doesn't do anything iOS-specific internally, it is
/// available on all platforms, in case it might be useful for some specific
/// paradigm. Most apps do not need to use this directly; SDL's internal event
/// code will handle all this for windows created by SDL_CreateWindow!
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_OnApplicationDidEnterBackground(void)
/// ```
///
/// See also:
/// - [SDL_OnApplicationDidEnterBackground - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_OnApplicationDidEnterBackground)
///
/// {@category system}
void sdlOnApplicationDidEnterBackground() {
  final sdlOnApplicationDidEnterBackgroundLookupFunction = _libSdl
      .lookupFunction<Void Function(), void Function()>(
        'SDL_OnApplicationDidEnterBackground',
      );
  return sdlOnApplicationDidEnterBackgroundLookupFunction();
}

///
/// Let iOS apps with external event handling report
/// onApplicationWillEnterForeground.
///
/// This functions allows iOS apps that have their own event handling to hook
/// into SDL to generate SDL events. This maps directly to an iOS-specific
/// event, but since it doesn't do anything iOS-specific internally, it is
/// available on all platforms, in case it might be useful for some specific
/// paradigm. Most apps do not need to use this directly; SDL's internal event
/// code will handle all this for windows created by SDL_CreateWindow!
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_OnApplicationWillEnterForeground(void)
/// ```
///
/// See also:
/// - [SDL_OnApplicationWillEnterForeground - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_OnApplicationWillEnterForeground)
///
/// {@category system}
void sdlOnApplicationWillEnterForeground() {
  final sdlOnApplicationWillEnterForegroundLookupFunction = _libSdl
      .lookupFunction<Void Function(), void Function()>(
        'SDL_OnApplicationWillEnterForeground',
      );
  return sdlOnApplicationWillEnterForegroundLookupFunction();
}

///
/// Let iOS apps with external event handling report
/// onApplicationDidBecomeActive.
///
/// This functions allows iOS apps that have their own event handling to hook
/// into SDL to generate SDL events. This maps directly to an iOS-specific
/// event, but since it doesn't do anything iOS-specific internally, it is
/// available on all platforms, in case it might be useful for some specific
/// paradigm. Most apps do not need to use this directly; SDL's internal event
/// code will handle all this for windows created by SDL_CreateWindow!
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_OnApplicationDidEnterForeground(void)
/// ```
///
/// See also:
/// - [SDL_OnApplicationDidEnterForeground - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_OnApplicationDidEnterForeground)
///
/// {@category system}
void sdlOnApplicationDidEnterForeground() {
  final sdlOnApplicationDidEnterForegroundLookupFunction = _libSdl
      .lookupFunction<Void Function(), void Function()>(
        'SDL_OnApplicationDidEnterForeground',
      );
  return sdlOnApplicationDidEnterForegroundLookupFunction();
}

///
/// Let iOS apps with external event handling report
/// onApplicationDidChangeStatusBarOrientation.
///
/// This functions allows iOS apps that have their own event handling to hook
/// into SDL to generate SDL events. This maps directly to an iOS-specific
/// event, but since it doesn't do anything iOS-specific internally, it is
/// available on all platforms, in case it might be useful for some specific
/// paradigm. Most apps do not need to use this directly; SDL's internal event
/// code will handle all this for windows created by SDL_CreateWindow!
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_OnApplicationDidChangeStatusBarOrientation(void)
/// ```
///
/// See also:
/// - [SDL_OnApplicationDidChangeStatusBarOrientation - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_OnApplicationDidChangeStatusBarOrientation)
///
/// {@category system}
void sdlOnApplicationDidChangeStatusBarOrientation() {
  final sdlOnApplicationDidChangeStatusBarOrientationLookupFunction = _libSdl
      .lookupFunction<Void Function(), void Function()>(
        'SDL_OnApplicationDidChangeStatusBarOrientation',
      );
  return sdlOnApplicationDidChangeStatusBarOrientationLookupFunction();
}

///
/// Gets a reference to the global async task queue handle for GDK,
/// initializing if needed.
///
/// Once you are done with the task queue, you should call
/// XTaskQueueCloseHandle to reduce the reference count to avoid a resource
/// leak.
///
/// \param outTaskQueue a pointer to be filled in with task queue handle.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetGDKTaskQueue(XTaskQueueHandle *outTaskQueue)
/// ```
///
/// See also:
/// - [SDL_GetGDKTaskQueue - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGDKTaskQueue)
///
/// {@category system}
bool sdlGetGdkTaskQueue(Pointer<XTaskQueueHandle> outTaskQueue) {
  final sdlGetGdkTaskQueueLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<XTaskQueueHandle> outTaskQueue),
        bool Function(Pointer<XTaskQueueHandle> outTaskQueue)
      >('SDL_GetGDKTaskQueue');
  return sdlGetGdkTaskQueueLookupFunction(outTaskQueue);
}

///
/// Gets a reference to the default user handle for GDK.
///
/// This is effectively a synchronous version of XUserAddAsync, which always
/// prefers the default user and allows a sign-in UI.
///
/// \param outUserHandle a pointer to be filled in with the default user
/// handle.
/// \returns true if success or false on failure; call SDL_GetError() for more
/// information.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetGDKDefaultUser(XUserHandle *outUserHandle)
/// ```
///
/// See also:
/// - [SDL_GetGDKDefaultUser - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGDKDefaultUser)
///
/// {@category system}
bool sdlGetGdkDefaultUser(Pointer<XUserHandle> outUserHandle) {
  final sdlGetGdkDefaultUserLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<XUserHandle> outUserHandle),
        bool Function(Pointer<XUserHandle> outUserHandle)
      >('SDL_GetGDKDefaultUser');
  return sdlGetGdkDefaultUserLookupFunction(outUserHandle);
}

///
/// Detect whether the current platform is Ubuntu Touch.
///
/// \returns true if the platform is Ubuntu Touch; false otherwise.
///
/// \since This function is available since SDL 3.6.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_IsUbuntuTouch(void)
/// ```
///
/// See also:
/// - [SDL_IsUbuntuTouch - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_IsUbuntuTouch)
///
/// {@category system}
bool sdlIsUbuntuTouch() {
  final sdlIsUbuntuTouchLookupFunction = _libSdl
      .lookupFunction<Bool Function(), bool Function()>('SDL_IsUbuntuTouch');
  return sdlIsUbuntuTouchLookupFunction();
}
