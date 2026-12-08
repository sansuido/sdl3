// THIS FILE IS GENERATED AUTOMATICALLY AND SHOULD NOT BE EDITED DIRECTLY.
part of '../sdl.dart';

// typedef SDL_AssertState (SDLCALL *SDL_AssertionHandler)( const SDL_AssertData *data, void *userdata)
typedef SdlAssertionHandlerDart = int Function(
  Pointer<SdlAssertData> data,
  Pointer<Void> userdata,
);
typedef SdlAssertionHandler = Int32 Function(
  Pointer<SdlAssertData> data,
  Pointer<Void> userdata,
);

// typedef void (*SDL_KernelMemoryBarrierFunc)()
typedef SdlKernelMemoryBarrierFuncDart = void Function();
typedef SdlKernelMemoryBarrierFunc = Void Function();

// typedef void (SDLCALL *SDL_AudioStreamDataCompleteCallback)(void *userdata, const void *buf, int buflen)
typedef SdlAudioStreamDataCompleteCallbackDart = void Function(
  Pointer<Void> userdata,
  Pointer<Void> buf,
  int buflen,
);
typedef SdlAudioStreamDataCompleteCallback = Void Function(
  Pointer<Void> userdata,
  Pointer<Void> buf,
  Int32 buflen,
);

// typedef void (SDLCALL *SDL_AudioStreamCallback)(void *userdata, SDL_AudioStream *stream, int additional_amount, int total_amount)
typedef SdlAudioStreamCallbackDart = void Function(
  Pointer<Void> userdata,
  Pointer<SdlAudioStream> stream,
  int additionalAmount,
  int totalAmount,
);
typedef SdlAudioStreamCallback = Void Function(
  Pointer<Void> userdata,
  Pointer<SdlAudioStream> stream,
  Int32 additionalAmount,
  Int32 totalAmount,
);

// typedef void (SDLCALL *SDL_AudioPostmixCallback)(void *userdata, const SDL_AudioSpec *spec, float *buffer, int buflen)
typedef SdlAudioPostmixCallbackDart = void Function(
  Pointer<Void> userdata,
  Pointer<SdlAudioSpec> spec,
  Pointer<Float> buffer,
  int buflen,
);
typedef SdlAudioPostmixCallback = Void Function(
  Pointer<Void> userdata,
  Pointer<SdlAudioSpec> spec,
  Pointer<Float> buffer,
  Int32 buflen,
);

// typedef const void *(SDLCALL *SDL_ClipboardDataCallback)(void *userdata, const char *mime_type, size_t *size)
typedef SdlClipboardDataCallbackDart = Pointer<Void> Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> mimeType,
  Pointer<Size> size,
);
typedef SdlClipboardDataCallback = Pointer<Void> Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> mimeType,
  Pointer<Size> size,
);

// typedef void (SDLCALL *SDL_ClipboardCleanupCallback)(void *userdata)
typedef SdlClipboardCleanupCallbackDart = void Function(Pointer<Void> userdata);
typedef SdlClipboardCleanupCallback = Void Function(Pointer<Void> userdata);

// typedef void (SDLCALL *SDL_DialogFileCallback)(void *userdata, const char * const *filelist, int filter)
typedef SdlDialogFileCallbackDart = void Function(
  Pointer<Void> userdata,
  Pointer<Pointer<Int8>> filelist,
  int filter,
);
typedef SdlDialogFileCallback = Void Function(
  Pointer<Void> userdata,
  Pointer<Pointer<Int8>> filelist,
  Int32 filter,
);

// typedef bool (SDLCALL *SDL_EventFilter)(void *userdata, SDL_Event *event)
typedef SdlEventFilterDart = bool Function(
  Pointer<Void> userdata,
  Pointer<SdlEvent> event,
);
typedef SdlEventFilter = Bool Function(
  Pointer<Void> userdata,
  Pointer<SdlEvent> event,
);

// typedef SDL_EnumerationResult (SDLCALL *SDL_EnumerateDirectoryCallback)(void *userdata, const char *dirname, const char *fname)
typedef SdlEnumerateDirectoryCallbackDart = int Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> dirname,
  Pointer<ffi.Utf8> fname,
);
typedef SdlEnumerateDirectoryCallback = Int32 Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> dirname,
  Pointer<ffi.Utf8> fname,
);

// typedef void(SDLCALL *SDL_HintCallback)(void *userdata, const char *name, const char *oldValue, const char *newValue)
typedef SdlHintCallbackDart = void Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> name,
  Pointer<ffi.Utf8> oldValue,
  Pointer<ffi.Utf8> newValue,
);
typedef SdlHintCallback = Void Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> name,
  Pointer<ffi.Utf8> oldValue,
  Pointer<ffi.Utf8> newValue,
);

// typedef SDL_AppResult (SDLCALL *SDL_AppInit_func)(void **appstate, int argc, char *argv[])
typedef SdlAppInitFuncDart = int Function(
  Pointer<Pointer<Void>> appstate,
  int argc,
  Pointer<Pointer<Int8>> argv,
);
typedef SdlAppInitFunc = Int32 Function(
  Pointer<Pointer<Void>> appstate,
  Int32 argc,
  Pointer<Pointer<Int8>> argv,
);

// typedef SDL_AppResult (SDLCALL *SDL_AppIterate_func)(void *appstate)
typedef SdlAppIterateFuncDart = int Function(Pointer<Void> appstate);
typedef SdlAppIterateFunc = Int32 Function(Pointer<Void> appstate);

// typedef SDL_AppResult (SDLCALL *SDL_AppEvent_func)(void *appstate, SDL_Event *event)
typedef SdlAppEventFuncDart = int Function(
  Pointer<Void> appstate,
  Pointer<SdlEvent> event,
);
typedef SdlAppEventFunc = Int32 Function(
  Pointer<Void> appstate,
  Pointer<SdlEvent> event,
);

// typedef void (SDLCALL *SDL_AppQuit_func)(void *appstate, SDL_AppResult result)
typedef SdlAppQuitFuncDart = void Function(Pointer<Void> appstate, int result);
typedef SdlAppQuitFunc = Void Function(Pointer<Void> appstate, Int32 result);

// typedef void (SDLCALL *SDL_MainThreadCallback)(void *userdata)
typedef SdlMainThreadCallbackDart = void Function(Pointer<Void> userdata);
typedef SdlMainThreadCallback = Void Function(Pointer<Void> userdata);

// typedef Sint64 (SDLCALL *SDL_IOStreamInterfaceSize)(void *userdata)
typedef SdlIoStreamInterfaceSizeDart = int Function(Pointer<Void> userdata);
typedef SdlIoStreamInterfaceSize = Int64 Function(Pointer<Void> userdata);

// typedef Sint64 (SDLCALL *SDL_IOStreamInterfaceSeek)(void *userdata, Sint64 offset, SDL_IOWhence whence)
typedef SdlIoStreamInterfaceSeekDart = int Function(
  Pointer<Void> userdata,
  int offset,
  int whence,
);
typedef SdlIoStreamInterfaceSeek = Int64 Function(
  Pointer<Void> userdata,
  Int64 offset,
  Int32 whence,
);

// typedef size_t (SDLCALL *SDL_IOStreamInterfaceRead)(void *userdata, void *ptr, size_t size, SDL_IOStatus *status)
typedef SdlIoStreamInterfaceReadDart = int Function(
  Pointer<Void> userdata,
  Pointer<Void> ptr,
  int size,
  Pointer<Int32> status,
);
typedef SdlIoStreamInterfaceRead = Size Function(
  Pointer<Void> userdata,
  Pointer<Void> ptr,
  Size size,
  Pointer<Int32> status,
);

// typedef size_t (SDLCALL *SDL_IOStreamInterfaceWrite)(void *userdata, const void *ptr, size_t size, SDL_IOStatus *status)
typedef SdlIoStreamInterfaceWriteDart = int Function(
  Pointer<Void> userdata,
  Pointer<Void> ptr,
  int size,
  Pointer<Int32> status,
);
typedef SdlIoStreamInterfaceWrite = Size Function(
  Pointer<Void> userdata,
  Pointer<Void> ptr,
  Size size,
  Pointer<Int32> status,
);

// typedef bool (SDLCALL *SDL_IOStreamInterfaceFlush)(void *userdata, SDL_IOStatus *status)
typedef SdlIoStreamInterfaceFlushDart = bool Function(
  Pointer<Void> userdata,
  Pointer<Int32> status,
);
typedef SdlIoStreamInterfaceFlush = Bool Function(
  Pointer<Void> userdata,
  Pointer<Int32> status,
);

// typedef bool (SDLCALL *SDL_IOStreamInterfaceClose)(void *userdata)
typedef SdlIoStreamInterfaceCloseDart = bool Function(Pointer<Void> userdata);
typedef SdlIoStreamInterfaceClose = Bool Function(Pointer<Void> userdata);

// typedef void (SDLCALL *SDL_VirtualJoystickDescUpdate)(void *userdata)
typedef SdlVirtualJoystickDescUpdateDart = void Function(
  Pointer<Void> userdata,
);
typedef SdlVirtualJoystickDescUpdate = Void Function(Pointer<Void> userdata);

// typedef void (SDLCALL *SDL_VirtualJoystickDescSetPlayerIndex)(void *userdata, int player_index)
typedef SdlVirtualJoystickDescSetPlayerIndexDart = void Function(
  Pointer<Void> userdata,
  int playerIndex,
);
typedef SdlVirtualJoystickDescSetPlayerIndex = Void Function(
  Pointer<Void> userdata,
  Int32 playerIndex,
);

// typedef bool (SDLCALL *SDL_VirtualJoystickDescRumble)(void *userdata, Uint16 low_frequency_rumble, Uint16 high_frequency_rumble)
typedef SdlVirtualJoystickDescRumbleDart = bool Function(
  Pointer<Void> userdata,
  int lowFrequencyRumble,
  int highFrequencyRumble,
);
typedef SdlVirtualJoystickDescRumble = Bool Function(
  Pointer<Void> userdata,
  Uint16 lowFrequencyRumble,
  Uint16 highFrequencyRumble,
);

// typedef bool (SDLCALL *SDL_VirtualJoystickDescRumbleTriggers)(void *userdata, Uint16 left_rumble, Uint16 right_rumble)
typedef SdlVirtualJoystickDescRumbleTriggersDart = bool Function(
  Pointer<Void> userdata,
  int leftRumble,
  int rightRumble,
);
typedef SdlVirtualJoystickDescRumbleTriggers = Bool Function(
  Pointer<Void> userdata,
  Uint16 leftRumble,
  Uint16 rightRumble,
);

// typedef bool (SDLCALL *SDL_VirtualJoystickDescSetLed)(void *userdata, Uint8 red, Uint8 green, Uint8 blue)
typedef SdlVirtualJoystickDescSetLedDart = bool Function(
  Pointer<Void> userdata,
  int red,
  int green,
  int blue,
);
typedef SdlVirtualJoystickDescSetLed = Bool Function(
  Pointer<Void> userdata,
  Uint8 red,
  Uint8 green,
  Uint8 blue,
);

// typedef bool (SDLCALL *SDL_VirtualJoystickDescSendEffect)(void *userdata, const void *data, int size)
typedef SdlVirtualJoystickDescSendEffectDart = bool Function(
  Pointer<Void> userdata,
  Pointer<Void> data,
  int size,
);
typedef SdlVirtualJoystickDescSendEffect = Bool Function(
  Pointer<Void> userdata,
  Pointer<Void> data,
  Int32 size,
);

// typedef bool (SDLCALL *SDL_VirtualJoystickDescSetSensorsEnabled)(void *userdata, bool enabled)
typedef SdlVirtualJoystickDescSetSensorsEnabledDart = bool Function(
  Pointer<Void> userdata,
  bool enabled,
);
typedef SdlVirtualJoystickDescSetSensorsEnabled = Bool Function(
  Pointer<Void> userdata,
  Bool enabled,
);

// typedef void (SDLCALL *SDL_VirtualJoystickDescCleanup)(void *userdata)
typedef SdlVirtualJoystickDescCleanupDart = void Function(
  Pointer<Void> userdata,
);
typedef SdlVirtualJoystickDescCleanup = Void Function(Pointer<Void> userdata);

// typedef void (SDLCALL *SDL_LogOutputFunction)(void *userdata, int category, SDL_LogPriority priority, const char *message)
typedef SdlLogOutputFunctionDart = void Function(
  Pointer<Void> userdata,
  int category,
  int priority,
  Pointer<ffi.Utf8> message,
);
typedef SdlLogOutputFunction = Void Function(
  Pointer<Void> userdata,
  Int32 category,
  Int32 priority,
  Pointer<ffi.Utf8> message,
);

// typedef int (SDLCALL *SDL_main_func)(int argc, char *argv[])
typedef SdlMainFuncDart = int Function(int argc, Pointer<Pointer<Int8>> argv);
typedef SdlMainFunc = Int32 Function(Int32 argc, Pointer<Pointer<Int8>> argv);

// typedef void (SDLCALL *SDL_MouseMotionTransformCallback)( void *userdata, Uint64 timestamp, SDL_Window *window, SDL_MouseID mouseID, float *x, float *y )
typedef SdlMouseMotionTransformCallbackDart = void Function(
  Pointer<Void> userdata,
  int timestamp,
  Pointer<SdlWindow> window,
  int mouseId,
  Pointer<Float> x,
  Pointer<Float> y,
);
typedef SdlMouseMotionTransformCallback = Void Function(
  Pointer<Void> userdata,
  Uint64 timestamp,
  Pointer<SdlWindow> window,
  Uint32 mouseId,
  Pointer<Float> x,
  Pointer<Float> y,
);

// typedef void (SDLCALL *SDL_CleanupPropertyCallback)(void *userdata, void *value)
typedef SdlCleanupPropertyCallbackDart = void Function(
  Pointer<Void> userdata,
  Pointer<Void> value,
);
typedef SdlCleanupPropertyCallback = Void Function(
  Pointer<Void> userdata,
  Pointer<Void> value,
);

// typedef void (SDLCALL *SDL_EnumeratePropertiesCallback)(void *userdata, SDL_PropertiesID props, const char *name)
typedef SdlEnumeratePropertiesCallbackDart = void Function(
  Pointer<Void> userdata,
  int props,
  Pointer<ffi.Utf8> name,
);
typedef SdlEnumeratePropertiesCallback = Void Function(
  Pointer<Void> userdata,
  Uint32 props,
  Pointer<ffi.Utf8> name,
);

// typedef void *(SDLCALL *SDL_malloc_func)(size_t size)
typedef SdlMallocFuncDart = Pointer<Void> Function(int size);
typedef SdlMallocFunc = Pointer<Void> Function(Size size);

// typedef void *(SDLCALL *SDL_calloc_func)(size_t nmemb, size_t size)
typedef SdlCallocFuncDart = Pointer<Void> Function(int nmemb, int size);
typedef SdlCallocFunc = Pointer<Void> Function(Size nmemb, Size size);

// typedef void *(SDLCALL *SDL_realloc_func)(void *mem, size_t size)
typedef SdlReallocFuncDart = Pointer<Void> Function(
  Pointer<Void> mem,
  int size,
);
typedef SdlReallocFunc = Pointer<Void> Function(Pointer<Void> mem, Size size);

// typedef void (SDLCALL *SDL_free_func)(void *mem)
typedef SdlFreeFuncDart = void Function(Pointer<Void> mem);
typedef SdlFreeFunc = Void Function(Pointer<Void> mem);

// typedef int (SDLCALL *SDL_CompareCallback)(const void *a, const void *b)
typedef SdlCompareCallbackDart = int Function(Pointer<Void> a, Pointer<Void> b);
typedef SdlCompareCallback = Int32 Function(Pointer<Void> a, Pointer<Void> b);

// typedef int (SDLCALL *SDL_CompareCallback_r)(void *userdata, const void *a, const void *b)
typedef SdlCompareCallbackRDart = int Function(
  Pointer<Void> userdata,
  Pointer<Void> a,
  Pointer<Void> b,
);
typedef SdlCompareCallbackR = Int32 Function(
  Pointer<Void> userdata,
  Pointer<Void> a,
  Pointer<Void> b,
);

// typedef void (*SDL_FunctionPointer)(void)
typedef SdlFunctionPointerDart = void Function();
typedef SdlFunctionPointer = Void Function();

// typedef bool (SDLCALL *SDL_StorageInterfaceClose)(void *userdata)
typedef SdlStorageInterfaceCloseDart = bool Function(Pointer<Void> userdata);
typedef SdlStorageInterfaceClose = Bool Function(Pointer<Void> userdata);

// typedef bool (SDLCALL *SDL_StorageInterfaceReady)(void *userdata)
typedef SdlStorageInterfaceReadyDart = bool Function(Pointer<Void> userdata);
typedef SdlStorageInterfaceReady = Bool Function(Pointer<Void> userdata);

// typedef bool (SDLCALL *SDL_StorageInterfaceEnumerate)(void *userdata, const char *path, SDL_EnumerateDirectoryCallback callback, void *callback_userdata)
typedef SdlStorageInterfaceEnumerateDart = bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> path,
  Pointer<NativeFunction<SdlEnumerateDirectoryCallback>> callback,
  Pointer<Void> callbackUserdata,
);
typedef SdlStorageInterfaceEnumerate = Bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> path,
  Pointer<NativeFunction<SdlEnumerateDirectoryCallback>> callback,
  Pointer<Void> callbackUserdata,
);

// typedef bool (SDLCALL *SDL_StorageInterfaceInfo)(void *userdata, const char *path, SDL_PathInfo *SDL_StorageInterfaceInfo)
typedef SdlStorageInterfaceInfoDart = bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> path,
  Pointer<SdlPathInfo> sdlStorageInterfaceInfo,
);
typedef SdlStorageInterfaceInfo = Bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> path,
  Pointer<SdlPathInfo> sdlStorageInterfaceInfo,
);

// typedef bool (SDLCALL *SDL_StorageInterfaceReadFile)(void *userdata, const char *path, void *destination, Uint64 length)
typedef SdlStorageInterfaceReadFileDart = bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> path,
  Pointer<Void> destination,
  int length,
);
typedef SdlStorageInterfaceReadFile = Bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> path,
  Pointer<Void> destination,
  Uint64 length,
);

// typedef bool (SDLCALL *SDL_StorageInterfaceWriteFile)(void *userdata, const char *path, const void *source, Uint64 length)
typedef SdlStorageInterfaceWriteFileDart = bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> path,
  Pointer<Void> source,
  int length,
);
typedef SdlStorageInterfaceWriteFile = Bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> path,
  Pointer<Void> source,
  Uint64 length,
);

// typedef bool (SDLCALL *SDL_StorageInterfaceMkdir)(void *userdata, const char *path)
typedef SdlStorageInterfaceMkdirDart = bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> path,
);
typedef SdlStorageInterfaceMkdir = Bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> path,
);

// typedef bool (SDLCALL *SDL_StorageInterfaceRemove)(void *userdata, const char *path)
typedef SdlStorageInterfaceRemoveDart = bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> path,
);
typedef SdlStorageInterfaceRemove = Bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> path,
);

// typedef bool (SDLCALL *SDL_StorageInterfaceRename)(void *userdata, const char *oldpath, const char *newpath)
typedef SdlStorageInterfaceRenameDart = bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> oldpath,
  Pointer<ffi.Utf8> newpath,
);
typedef SdlStorageInterfaceRename = Bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> oldpath,
  Pointer<ffi.Utf8> newpath,
);

// typedef bool (SDLCALL *SDL_StorageInterfaceCopy)(void *userdata, const char *oldpath, const char *newpath)
typedef SdlStorageInterfaceCopyDart = bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> oldpath,
  Pointer<ffi.Utf8> newpath,
);
typedef SdlStorageInterfaceCopy = Bool Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> oldpath,
  Pointer<ffi.Utf8> newpath,
);

// typedef Uint64 (SDLCALL *SDL_StorageInterfaceSpaceRemaining)(void *userdata)
typedef SdlStorageInterfaceSpaceRemainingDart = int Function(
  Pointer<Void> userdata,
);
typedef SdlStorageInterfaceSpaceRemaining = Uint64 Function(
  Pointer<Void> userdata,
);

// typedef bool (SDLCALL *SDL_WindowsMessageHook)(void *userdata, MSG *msg)
typedef SdlWindowsMessageHookDart = bool Function(
  Pointer<Void> userdata,
  Pointer<Msg> msg,
);
typedef SdlWindowsMessageHook = Bool Function(
  Pointer<Void> userdata,
  Pointer<Msg> msg,
);

// typedef bool (SDLCALL *SDL_X11EventHook)(void *userdata, XEvent *xevent)
typedef SdlX11EventHookDart = bool Function(
  Pointer<Void> userdata,
  Pointer<XEvent> xevent,
);
typedef SdlX11EventHook = Bool Function(
  Pointer<Void> userdata,
  Pointer<XEvent> xevent,
);

// typedef void (SDLCALL *SDL_iOSAnimationCallback)(void *userdata)
typedef SdlIOsAnimationCallbackDart = void Function(Pointer<Void> userdata);
typedef SdlIOsAnimationCallback = Void Function(Pointer<Void> userdata);

// typedef void (SDLCALL *SDL_RequestAndroidPermissionCallback)(void *userdata, const char *permission, bool granted)
typedef SdlRequestAndroidPermissionCallbackDart = void Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> permission,
  bool granted,
);
typedef SdlRequestAndroidPermissionCallback = Void Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> permission,
  Bool granted,
);

// typedef void (SDLCALL *SDL_RequestOpenHarmonyPermissionCallback)(void *userdata, const char *permission, bool granted)
typedef SdlRequestOpenHarmonyPermissionCallbackDart = void Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> permission,
  bool granted,
);
typedef SdlRequestOpenHarmonyPermissionCallback = Void Function(
  Pointer<Void> userdata,
  Pointer<ffi.Utf8> permission,
  Bool granted,
);

// typedef int (SDLCALL *SDL_ThreadFunction) (void *data)
typedef SdlThreadFunctionDart = int Function(Pointer<Void> data);
typedef SdlThreadFunction = Int32 Function(Pointer<Void> data);

// typedef void (SDLCALL *SDL_TLSDestructorCallback)(void *value)
typedef SdlTlsDestructorCallbackDart = void Function(Pointer<Void> value);
typedef SdlTlsDestructorCallback = Void Function(Pointer<Void> value);

// typedef Uint32 (SDLCALL *SDL_TimerCallback)(void *userdata, SDL_TimerID timerID, Uint32 interval)
typedef SdlTimerCallbackDart = int Function(
  Pointer<Void> userdata,
  int timerId,
  int interval,
);
typedef SdlTimerCallback = Uint32 Function(
  Pointer<Void> userdata,
  Uint32 timerId,
  Uint32 interval,
);

// typedef Uint64 (SDLCALL *SDL_NSTimerCallback)(void *userdata, SDL_TimerID timerID, Uint64 interval)
typedef SdlNsTimerCallbackDart = int Function(
  Pointer<Void> userdata,
  int timerId,
  int interval,
);
typedef SdlNsTimerCallback = Uint64 Function(
  Pointer<Void> userdata,
  Uint32 timerId,
  Uint64 interval,
);

// typedef void (SDLCALL *SDL_TrayCallback)(void *userdata, SDL_TrayEntry *entry)
typedef SdlTrayCallbackDart = void Function(
  Pointer<Void> userdata,
  Pointer<SdlTrayEntry> entry,
);
typedef SdlTrayCallback = Void Function(
  Pointer<Void> userdata,
  Pointer<SdlTrayEntry> entry,
);

// typedef void (SDLCALL *SDL_TrayMenuOpenCallback)(void *userdata, SDL_TrayMenu *menu, bool open)
typedef SdlTrayMenuOpenCallbackDart = void Function(
  Pointer<Void> userdata,
  Pointer<SdlTrayMenu> menu,
  bool open,
);
typedef SdlTrayMenuOpenCallback = Void Function(
  Pointer<Void> userdata,
  Pointer<SdlTrayMenu> menu,
  Bool open,
);

// typedef void (SDLCALL *SDL_TrayActivateCallback)(void *userdata, SDL_Tray *tray, const SDL_FPoint *position)
typedef SdlTrayActivateCallbackDart = void Function(
  Pointer<Void> userdata,
  Pointer<SdlTray> tray,
  Pointer<SdlFPoint> position,
);
typedef SdlTrayActivateCallback = Void Function(
  Pointer<Void> userdata,
  Pointer<SdlTray> tray,
  Pointer<SdlFPoint> position,
);

// typedef SDL_EGLAttrib *(SDLCALL *SDL_EGLAttribArrayCallback)(void *userdata)
typedef SdlEglAttribArrayCallbackDart = Pointer<IntPtr> Function(
  Pointer<Void> userdata,
);
typedef SdlEglAttribArrayCallback = Pointer<IntPtr> Function(
  Pointer<Void> userdata,
);

// typedef SDL_EGLint *(SDLCALL *SDL_EGLIntArrayCallback)(void *userdata, SDL_EGLDisplay display, SDL_EGLConfig config)
typedef SdlEglIntArrayCallbackDart = Pointer<Int32> Function(
  Pointer<Void> userdata,
  Pointer<Void> display,
  Pointer<Void> config,
);
typedef SdlEglIntArrayCallback = Pointer<Int32> Function(
  Pointer<Void> userdata,
  Pointer<Void> display,
  Pointer<Void> config,
);

// typedef SDL_HitTestResult (SDLCALL *SDL_HitTest)(SDL_Window *win, const SDL_Point *area, void *data)
typedef SdlHitTestDart = int Function(
  Pointer<SdlWindow> win,
  Pointer<SdlPoint> area,
  Pointer<Void> data,
);
typedef SdlHitTest = Int32 Function(
  Pointer<SdlWindow> win,
  Pointer<SdlPoint> area,
  Pointer<Void> data,
);
