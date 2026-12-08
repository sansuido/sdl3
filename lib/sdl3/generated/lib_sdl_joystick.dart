// THIS FILE IS GENERATED AUTOMATICALLY AND SHOULD NOT BE EDITED DIRECTLY.
part of '../sdl_joystick.dart';

///
/// Locking for atomic access to the joystick API.
///
/// The SDL joystick functions are thread-safe, however you can lock the
/// joysticks while processing to guarantee that the joystick list won't change
/// and joystick and gamepad events will not be delivered.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_LockJoysticks(void) SDL_ACQUIRE(SDL_joystick_lock)
/// ```
///
/// See also:
/// - [SDL_LockJoysticks - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_LockJoysticks)
///
/// {@category joystick}
void sdlLockJoysticks() {
  final sdlLockJoysticksLookupFunction = _libSdl
      .lookupFunction<Void Function(), void Function()>('SDL_LockJoysticks');
  return sdlLockJoysticksLookupFunction();
}

///
/// Locking for atomic access to the joystick API.
///
/// The SDL joystick functions are thread-safe, however you can lock the
/// joysticks while processing to guarantee that the joystick list won't change
/// and joystick and gamepad events will not be delivered.
///
/// \returns true if the joysticks were successfully locked, false otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_TryLockJoysticks(void) SDL_TRY_ACQUIRE(true, SDL_joystick_lock)
/// ```
///
/// See also:
/// - [SDL_TryLockJoysticks - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_TryLockJoysticks)
///
/// {@category joystick}
bool sdlTryLockJoysticks() {
  final sdlTryLockJoysticksLookupFunction = _libSdl
      .lookupFunction<Bool Function(), bool Function()>('SDL_TryLockJoysticks');
  return sdlTryLockJoysticksLookupFunction();
}

///
/// Unlocking for atomic access to the joystick API.
///
/// \threadsafety This should be called from the same thread that called
/// SDL_LockJoysticks().
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_UnlockJoysticks(void) SDL_RELEASE(SDL_joystick_lock)
/// ```
///
/// See also:
/// - [SDL_UnlockJoysticks - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_UnlockJoysticks)
///
/// {@category joystick}
void sdlUnlockJoysticks() {
  final sdlUnlockJoysticksLookupFunction = _libSdl
      .lookupFunction<Void Function(), void Function()>('SDL_UnlockJoysticks');
  return sdlUnlockJoysticksLookupFunction();
}

///
/// Return whether a joystick is currently connected.
///
/// \returns true if a joystick is connected, false otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoysticks
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_HasJoystick(void)
/// ```
///
/// See also:
/// - [SDL_HasJoystick - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_HasJoystick)
///
/// {@category joystick}
bool sdlHasJoystick() {
  final sdlHasJoystickLookupFunction = _libSdl
      .lookupFunction<Bool Function(), bool Function()>('SDL_HasJoystick');
  return sdlHasJoystickLookupFunction();
}

///
/// Get a list of currently connected joysticks.
///
/// \param count a pointer filled in with the number of joysticks returned, may
/// be NULL.
/// \returns a 0 terminated array of joystick instance IDs or NULL on failure;
/// call SDL_GetError() for more information. This should be freed
/// with SDL_free() when it is no longer needed.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_HasJoystick
/// \sa SDL_OpenJoystick
///
/// ```c
/// extern SDL_DECLSPEC SDL_JoystickID * SDLCALL SDL_GetJoysticks(int *count)
/// ```
///
/// See also:
/// - [SDL_GetJoysticks - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoysticks)
///
/// {@category joystick}
Pointer<Uint32> sdlGetJoysticks(Pointer<Int32> count) {
  final sdlGetJoysticksLookupFunction = _libSdl
      .lookupFunction<
        Pointer<Uint32> Function(Pointer<Int32> count),
        Pointer<Uint32> Function(Pointer<Int32> count)
      >('SDL_GetJoysticks');
  return sdlGetJoysticksLookupFunction(count);
}

///
/// Get the implementation dependent name of a joystick.
///
/// This can be called before any joysticks are opened.
///
/// \param instance_id the joystick instance ID.
/// \returns the name of the selected joystick. If no name can be found, this
/// function returns NULL; call SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickName
/// \sa SDL_GetJoysticks
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetJoystickNameForID(SDL_JoystickID instance_id)
/// ```
///
/// See also:
/// - [SDL_GetJoystickNameForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickNameForID)
///
/// {@category joystick}
String? sdlGetJoystickNameForId(int instanceId) {
  final sdlGetJoystickNameForIdLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(Uint32 instanceId),
        Pointer<ffi.Utf8> Function(int instanceId)
      >('SDL_GetJoystickNameForID');
  final result = sdlGetJoystickNameForIdLookupFunction(instanceId);
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Get the implementation dependent path of a joystick.
///
/// This can be called before any joysticks are opened.
///
/// \param instance_id the joystick instance ID.
/// \returns the path of the selected joystick. If no path can be found, this
/// function returns NULL; call SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickPath
/// \sa SDL_GetJoysticks
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetJoystickPathForID(SDL_JoystickID instance_id)
/// ```
///
/// See also:
/// - [SDL_GetJoystickPathForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickPathForID)
///
/// {@category joystick}
String? sdlGetJoystickPathForId(int instanceId) {
  final sdlGetJoystickPathForIdLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(Uint32 instanceId),
        Pointer<ffi.Utf8> Function(int instanceId)
      >('SDL_GetJoystickPathForID');
  final result = sdlGetJoystickPathForIdLookupFunction(instanceId);
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Get the player index of a joystick.
///
/// This can be called before any joysticks are opened.
///
/// \param instance_id the joystick instance ID.
/// \returns the player index of a joystick, or -1 if it's not available.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickPlayerIndex
/// \sa SDL_GetJoysticks
///
/// ```c
/// extern SDL_DECLSPEC int SDLCALL SDL_GetJoystickPlayerIndexForID(SDL_JoystickID instance_id)
/// ```
///
/// See also:
/// - [SDL_GetJoystickPlayerIndexForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickPlayerIndexForID)
///
/// {@category joystick}
int sdlGetJoystickPlayerIndexForId(int instanceId) {
  final sdlGetJoystickPlayerIndexForIdLookupFunction = _libSdl
      .lookupFunction<
        Int32 Function(Uint32 instanceId),
        int Function(int instanceId)
      >('SDL_GetJoystickPlayerIndexForID');
  return sdlGetJoystickPlayerIndexForIdLookupFunction(instanceId);
}

///
/// Get the implementation-dependent GUID of a joystick.
///
/// This can be called before any joysticks are opened.
///
/// \param instance_id the joystick instance ID.
/// \returns the GUID of the selected joystick. If called with an invalid
/// instance_id, this function returns a zero GUID.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickGUID
/// \sa SDL_GUIDToString
///
/// ```c
/// extern SDL_DECLSPEC SDL_GUID SDLCALL SDL_GetJoystickGUIDForID(SDL_JoystickID instance_id)
/// ```
///
/// See also:
/// - [SDL_GetJoystickGUIDForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickGUIDForID)
///
/// {@category joystick}
SdlGuid sdlGetJoystickGuidForId(int instanceId) {
  final sdlGetJoystickGuidForIdLookupFunction = _libSdl
      .lookupFunction<
        SdlGuid Function(Uint32 instanceId),
        SdlGuid Function(int instanceId)
      >('SDL_GetJoystickGUIDForID');
  return sdlGetJoystickGuidForIdLookupFunction(instanceId);
}

///
/// Get the USB vendor ID of a joystick, if available.
///
/// This can be called before any joysticks are opened. If the vendor ID isn't
/// available this function returns 0.
///
/// \param instance_id the joystick instance ID.
/// \returns the USB vendor ID of the selected joystick. If called with an
/// invalid instance_id, this function returns 0.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickVendor
/// \sa SDL_GetJoysticks
///
/// ```c
/// extern SDL_DECLSPEC Uint16 SDLCALL SDL_GetJoystickVendorForID(SDL_JoystickID instance_id)
/// ```
///
/// See also:
/// - [SDL_GetJoystickVendorForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickVendorForID)
///
/// {@category joystick}
int sdlGetJoystickVendorForId(int instanceId) {
  final sdlGetJoystickVendorForIdLookupFunction = _libSdl
      .lookupFunction<
        Uint16 Function(Uint32 instanceId),
        int Function(int instanceId)
      >('SDL_GetJoystickVendorForID');
  return sdlGetJoystickVendorForIdLookupFunction(instanceId);
}

///
/// Get the USB product ID of a joystick, if available.
///
/// This can be called before any joysticks are opened. If the product ID isn't
/// available this function returns 0.
///
/// \param instance_id the joystick instance ID.
/// \returns the USB product ID of the selected joystick. If called with an
/// invalid instance_id, this function returns 0.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickProduct
/// \sa SDL_GetJoysticks
///
/// ```c
/// extern SDL_DECLSPEC Uint16 SDLCALL SDL_GetJoystickProductForID(SDL_JoystickID instance_id)
/// ```
///
/// See also:
/// - [SDL_GetJoystickProductForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickProductForID)
///
/// {@category joystick}
int sdlGetJoystickProductForId(int instanceId) {
  final sdlGetJoystickProductForIdLookupFunction = _libSdl
      .lookupFunction<
        Uint16 Function(Uint32 instanceId),
        int Function(int instanceId)
      >('SDL_GetJoystickProductForID');
  return sdlGetJoystickProductForIdLookupFunction(instanceId);
}

///
/// Get the product version of a joystick, if available.
///
/// This can be called before any joysticks are opened. If the product version
/// isn't available this function returns 0.
///
/// \param instance_id the joystick instance ID.
/// \returns the product version of the selected joystick. If called with an
/// invalid instance_id, this function returns 0.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickProductVersion
/// \sa SDL_GetJoysticks
///
/// ```c
/// extern SDL_DECLSPEC Uint16 SDLCALL SDL_GetJoystickProductVersionForID(SDL_JoystickID instance_id)
/// ```
///
/// See also:
/// - [SDL_GetJoystickProductVersionForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickProductVersionForID)
///
/// {@category joystick}
int sdlGetJoystickProductVersionForId(int instanceId) {
  final sdlGetJoystickProductVersionForIdLookupFunction = _libSdl
      .lookupFunction<
        Uint16 Function(Uint32 instanceId),
        int Function(int instanceId)
      >('SDL_GetJoystickProductVersionForID');
  return sdlGetJoystickProductVersionForIdLookupFunction(instanceId);
}

///
/// Get the type of a joystick, if available.
///
/// This can be called before any joysticks are opened.
///
/// \param instance_id the joystick instance ID.
/// \returns the SDL_JoystickType of the selected joystick. If called with an
/// invalid instance_id, this function returns
/// `SDL_JOYSTICK_TYPE_UNKNOWN`.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickType
/// \sa SDL_GetJoysticks
///
/// ```c
/// extern SDL_DECLSPEC SDL_JoystickType SDLCALL SDL_GetJoystickTypeForID(SDL_JoystickID instance_id)
/// ```
///
/// See also:
/// - [SDL_GetJoystickTypeForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickTypeForID)
///
/// {@category joystick}
int sdlGetJoystickTypeForId(int instanceId) {
  final sdlGetJoystickTypeForIdLookupFunction = _libSdl
      .lookupFunction<
        Int32 Function(Uint32 instanceId),
        int Function(int instanceId)
      >('SDL_GetJoystickTypeForID');
  return sdlGetJoystickTypeForIdLookupFunction(instanceId);
}

///
/// Open a joystick for use.
///
/// The joystick subsystem must be initialized before a joystick can be opened
/// for use.
///
/// \param instance_id the joystick instance ID.
/// \returns a joystick identifier or NULL on failure; call SDL_GetError() for
/// more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CloseJoystick
///
/// ```c
/// extern SDL_DECLSPEC SDL_Joystick * SDLCALL SDL_OpenJoystick(SDL_JoystickID instance_id)
/// ```
///
/// See also:
/// - [SDL_OpenJoystick - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_OpenJoystick)
///
/// {@category joystick}
Pointer<SdlJoystick> sdlOpenJoystick(int instanceId) {
  final sdlOpenJoystickLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlJoystick> Function(Uint32 instanceId),
        Pointer<SdlJoystick> Function(int instanceId)
      >('SDL_OpenJoystick');
  return sdlOpenJoystickLookupFunction(instanceId);
}

///
/// Get the SDL_Joystick associated with an instance ID, if it has been opened.
///
/// \param instance_id the instance ID to get the SDL_Joystick for.
/// \returns an SDL_Joystick on success or NULL on failure or if it hasn't been
/// opened yet; call SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_Joystick * SDLCALL SDL_GetJoystickFromID(SDL_JoystickID instance_id)
/// ```
///
/// See also:
/// - [SDL_GetJoystickFromID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickFromID)
///
/// {@category joystick}
Pointer<SdlJoystick> sdlGetJoystickFromId(int instanceId) {
  final sdlGetJoystickFromIdLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlJoystick> Function(Uint32 instanceId),
        Pointer<SdlJoystick> Function(int instanceId)
      >('SDL_GetJoystickFromID');
  return sdlGetJoystickFromIdLookupFunction(instanceId);
}

///
/// Get the SDL_Joystick associated with a player index.
///
/// \param player_index the player index to get the SDL_Joystick for.
/// \returns an SDL_Joystick on success or NULL on failure; call SDL_GetError()
/// for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickPlayerIndex
/// \sa SDL_SetJoystickPlayerIndex
///
/// ```c
/// extern SDL_DECLSPEC SDL_Joystick * SDLCALL SDL_GetJoystickFromPlayerIndex(int player_index)
/// ```
///
/// See also:
/// - [SDL_GetJoystickFromPlayerIndex - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickFromPlayerIndex)
///
/// {@category joystick}
Pointer<SdlJoystick> sdlGetJoystickFromPlayerIndex(int playerIndex) {
  final sdlGetJoystickFromPlayerIndexLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlJoystick> Function(Int32 playerIndex),
        Pointer<SdlJoystick> Function(int playerIndex)
      >('SDL_GetJoystickFromPlayerIndex');
  return sdlGetJoystickFromPlayerIndexLookupFunction(playerIndex);
}

///
/// Attach a new virtual joystick.
///
/// Apps can create virtual joysticks, that exist without hardware directly
/// backing them, and have program-supplied inputs. Once attached, a virtual
/// joystick looks like any other joystick that SDL can access. These can be
/// used to make other things look like joysticks, or provide pre-recorded
/// input, etc.
///
/// Once attached, the app can send joystick inputs to the new virtual joystick
/// using SDL_SetJoystickVirtualAxis(), etc.
///
/// When no longer needed, the virtual joystick can be removed by calling
/// SDL_DetachVirtualJoystick().
///
/// \param desc joystick description, initialized using SDL_INIT_INTERFACE().
/// \returns the joystick instance ID, or 0 on failure; call SDL_GetError() for
/// more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_DetachVirtualJoystick
/// \sa SDL_SetJoystickVirtualAxis
/// \sa SDL_SetJoystickVirtualButton
/// \sa SDL_SetJoystickVirtualBall
/// \sa SDL_SetJoystickVirtualHat
/// \sa SDL_SetJoystickVirtualTouchpad
/// \sa SDL_SetJoystickVirtualSensorData
///
/// ```c
/// extern SDL_DECLSPEC SDL_JoystickID SDLCALL SDL_AttachVirtualJoystick(const SDL_VirtualJoystickDesc *desc)
/// ```
///
/// See also:
/// - [SDL_AttachVirtualJoystick - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_AttachVirtualJoystick)
///
/// {@category joystick}
int sdlAttachVirtualJoystick(Pointer<SdlVirtualJoystickDesc> desc) {
  final sdlAttachVirtualJoystickLookupFunction = _libSdl
      .lookupFunction<
        Uint32 Function(Pointer<SdlVirtualJoystickDesc> desc),
        int Function(Pointer<SdlVirtualJoystickDesc> desc)
      >('SDL_AttachVirtualJoystick');
  return sdlAttachVirtualJoystickLookupFunction(desc);
}

///
/// Detach a virtual joystick.
///
/// \param instance_id the joystick instance ID, previously returned from
/// SDL_AttachVirtualJoystick().
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_AttachVirtualJoystick
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_DetachVirtualJoystick(SDL_JoystickID instance_id)
/// ```
///
/// See also:
/// - [SDL_DetachVirtualJoystick - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_DetachVirtualJoystick)
///
/// {@category joystick}
bool sdlDetachVirtualJoystick(int instanceId) {
  final sdlDetachVirtualJoystickLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Uint32 instanceId),
        bool Function(int instanceId)
      >('SDL_DetachVirtualJoystick');
  return sdlDetachVirtualJoystickLookupFunction(instanceId);
}

///
/// Query whether or not a joystick is virtual.
///
/// \param instance_id the joystick instance ID.
/// \returns true if the joystick is virtual, false otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_IsJoystickVirtual(SDL_JoystickID instance_id)
/// ```
///
/// See also:
/// - [SDL_IsJoystickVirtual - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_IsJoystickVirtual)
///
/// {@category joystick}
bool sdlIsJoystickVirtual(int instanceId) {
  final sdlIsJoystickVirtualLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Uint32 instanceId),
        bool Function(int instanceId)
      >('SDL_IsJoystickVirtual');
  return sdlIsJoystickVirtualLookupFunction(instanceId);
}

///
/// Set the state of an axis on an opened virtual joystick.
///
/// Please note that values set here will not be applied until the next call to
/// SDL_UpdateJoysticks, which can either be called directly, or can be called
/// indirectly through various other SDL APIs, including, but not limited to
/// the following: SDL_PollEvent, SDL_PumpEvents, SDL_WaitEventTimeout,
/// SDL_WaitEvent.
///
/// Note that when sending trigger axes, you should scale the value to the full
/// range of Sint16. For example, a trigger at rest would have the value of
/// `SDL_JOYSTICK_AXIS_MIN`.
///
/// \param joystick the virtual joystick on which to set state.
/// \param axis the index of the axis on the virtual joystick to update.
/// \param value the new value for the specified axis.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetJoystickVirtualButton
/// \sa SDL_SetJoystickVirtualBall
/// \sa SDL_SetJoystickVirtualHat
/// \sa SDL_SetJoystickVirtualTouchpad
/// \sa SDL_SetJoystickVirtualSensorData
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetJoystickVirtualAxis(SDL_Joystick *joystick, int axis, Sint16 value)
/// ```
///
/// See also:
/// - [SDL_SetJoystickVirtualAxis - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetJoystickVirtualAxis)
///
/// {@category joystick}
bool sdlSetJoystickVirtualAxis(
  Pointer<SdlJoystick> joystick,
  int axis,
  int value,
) {
  final sdlSetJoystickVirtualAxisLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlJoystick> joystick, Int32 axis, Int16 value),
        bool Function(Pointer<SdlJoystick> joystick, int axis, int value)
      >('SDL_SetJoystickVirtualAxis');
  return sdlSetJoystickVirtualAxisLookupFunction(joystick, axis, value);
}

///
/// Generate ball motion on an opened virtual joystick.
///
/// Please note that values set here will not be applied until the next call to
/// SDL_UpdateJoysticks, which can either be called directly, or can be called
/// indirectly through various other SDL APIs, including, but not limited to
/// the following: SDL_PollEvent, SDL_PumpEvents, SDL_WaitEventTimeout,
/// SDL_WaitEvent.
///
/// \param joystick the virtual joystick on which to set state.
/// \param ball the index of the ball on the virtual joystick to update.
/// \param xrel the relative motion on the X axis.
/// \param yrel the relative motion on the Y axis.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetJoystickVirtualAxis
/// \sa SDL_SetJoystickVirtualButton
/// \sa SDL_SetJoystickVirtualHat
/// \sa SDL_SetJoystickVirtualTouchpad
/// \sa SDL_SetJoystickVirtualSensorData
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetJoystickVirtualBall(SDL_Joystick *joystick, int ball, Sint16 xrel, Sint16 yrel)
/// ```
///
/// See also:
/// - [SDL_SetJoystickVirtualBall - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetJoystickVirtualBall)
///
/// {@category joystick}
bool sdlSetJoystickVirtualBall(
  Pointer<SdlJoystick> joystick,
  int ball,
  int xrel,
  int yrel,
) {
  final sdlSetJoystickVirtualBallLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlJoystick> joystick,
          Int32 ball,
          Int16 xrel,
          Int16 yrel,
        ),
        bool Function(
          Pointer<SdlJoystick> joystick,
          int ball,
          int xrel,
          int yrel,
        )
      >('SDL_SetJoystickVirtualBall');
  return sdlSetJoystickVirtualBallLookupFunction(joystick, ball, xrel, yrel);
}

///
/// Set the state of a button on an opened virtual joystick.
///
/// Please note that values set here will not be applied until the next call to
/// SDL_UpdateJoysticks, which can either be called directly, or can be called
/// indirectly through various other SDL APIs, including, but not limited to
/// the following: SDL_PollEvent, SDL_PumpEvents, SDL_WaitEventTimeout,
/// SDL_WaitEvent.
///
/// \param joystick the virtual joystick on which to set state.
/// \param button the index of the button on the virtual joystick to update.
/// \param down true if the button is pressed, false otherwise.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetJoystickVirtualAxis
/// \sa SDL_SetJoystickVirtualBall
/// \sa SDL_SetJoystickVirtualHat
/// \sa SDL_SetJoystickVirtualTouchpad
/// \sa SDL_SetJoystickVirtualSensorData
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetJoystickVirtualButton(SDL_Joystick *joystick, int button, bool down)
/// ```
///
/// See also:
/// - [SDL_SetJoystickVirtualButton - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetJoystickVirtualButton)
///
/// {@category joystick}
bool sdlSetJoystickVirtualButton(
  Pointer<SdlJoystick> joystick,
  int button,
  bool down,
) {
  final sdlSetJoystickVirtualButtonLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlJoystick> joystick, Int32 button, Bool down),
        bool Function(Pointer<SdlJoystick> joystick, int button, bool down)
      >('SDL_SetJoystickVirtualButton');
  return sdlSetJoystickVirtualButtonLookupFunction(joystick, button, down);
}

///
/// Set the state of a hat on an opened virtual joystick.
///
/// Please note that values set here will not be applied until the next call to
/// SDL_UpdateJoysticks, which can either be called directly, or can be called
/// indirectly through various other SDL APIs, including, but not limited to
/// the following: SDL_PollEvent, SDL_PumpEvents, SDL_WaitEventTimeout,
/// SDL_WaitEvent.
///
/// \param joystick the virtual joystick on which to set state.
/// \param hat the index of the hat on the virtual joystick to update.
/// \param value the new value for the specified hat.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetJoystickVirtualAxis
/// \sa SDL_SetJoystickVirtualButton
/// \sa SDL_SetJoystickVirtualBall
/// \sa SDL_SetJoystickVirtualTouchpad
/// \sa SDL_SetJoystickVirtualSensorData
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetJoystickVirtualHat(SDL_Joystick *joystick, int hat, Uint8 value)
/// ```
///
/// See also:
/// - [SDL_SetJoystickVirtualHat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetJoystickVirtualHat)
///
/// {@category joystick}
bool sdlSetJoystickVirtualHat(
  Pointer<SdlJoystick> joystick,
  int hat,
  int value,
) {
  final sdlSetJoystickVirtualHatLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlJoystick> joystick, Int32 hat, Uint8 value),
        bool Function(Pointer<SdlJoystick> joystick, int hat, int value)
      >('SDL_SetJoystickVirtualHat');
  return sdlSetJoystickVirtualHatLookupFunction(joystick, hat, value);
}

///
/// Set touchpad finger state on an opened virtual joystick.
///
/// Please note that values set here will not be applied until the next call to
/// SDL_UpdateJoysticks, which can either be called directly, or can be called
/// indirectly through various other SDL APIs, including, but not limited to
/// the following: SDL_PollEvent, SDL_PumpEvents, SDL_WaitEventTimeout,
/// SDL_WaitEvent.
///
/// \param joystick the virtual joystick on which to set state.
/// \param touchpad the index of the touchpad on the virtual joystick to
/// update.
/// \param finger the index of the finger on the touchpad to set.
/// \param down true if the finger is pressed, false if the finger is released.
/// \param x the x coordinate of the finger on the touchpad, normalized 0 to 1,
/// with the origin in the upper left.
/// \param y the y coordinate of the finger on the touchpad, normalized 0 to 1,
/// with the origin in the upper left.
/// \param pressure the pressure of the finger.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetJoystickVirtualAxis
/// \sa SDL_SetJoystickVirtualButton
/// \sa SDL_SetJoystickVirtualBall
/// \sa SDL_SetJoystickVirtualHat
/// \sa SDL_SetJoystickVirtualSensorData
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetJoystickVirtualTouchpad(SDL_Joystick *joystick, int touchpad, int finger, bool down, float x, float y, float pressure)
/// ```
///
/// See also:
/// - [SDL_SetJoystickVirtualTouchpad - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetJoystickVirtualTouchpad)
///
/// {@category joystick}
bool sdlSetJoystickVirtualTouchpad(
  Pointer<SdlJoystick> joystick,
  int touchpad,
  int finger,
  bool down,
  double x,
  double y,
  double pressure,
) {
  final sdlSetJoystickVirtualTouchpadLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlJoystick> joystick,
          Int32 touchpad,
          Int32 finger,
          Bool down,
          Float x,
          Float y,
          Float pressure,
        ),
        bool Function(
          Pointer<SdlJoystick> joystick,
          int touchpad,
          int finger,
          bool down,
          double x,
          double y,
          double pressure,
        )
      >('SDL_SetJoystickVirtualTouchpad');
  return sdlSetJoystickVirtualTouchpadLookupFunction(
    joystick,
    touchpad,
    finger,
    down,
    x,
    y,
    pressure,
  );
}

///
/// Send a sensor update for an opened virtual joystick.
///
/// Please note that values set here will not be applied until the next call to
/// SDL_UpdateJoysticks, which can either be called directly, or can be called
/// indirectly through various other SDL APIs, including, but not limited to
/// the following: SDL_PollEvent, SDL_PumpEvents, SDL_WaitEventTimeout,
/// SDL_WaitEvent.
///
/// \param joystick the virtual joystick on which to set state.
/// \param type the type of the sensor on the virtual joystick to update.
/// \param sensor_timestamp a 64-bit timestamp in nanoseconds associated with
/// the sensor reading.
/// \param data the data associated with the sensor reading.
/// \param num_values the number of values pointed to by `data`.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetJoystickVirtualAxis
/// \sa SDL_SetJoystickVirtualButton
/// \sa SDL_SetJoystickVirtualBall
/// \sa SDL_SetJoystickVirtualHat
/// \sa SDL_SetJoystickVirtualTouchpad
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SendJoystickVirtualSensorData(SDL_Joystick *joystick, SDL_SensorType type, Uint64 sensor_timestamp, const float *data, int num_values)
/// ```
///
/// See also:
/// - [SDL_SendJoystickVirtualSensorData - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SendJoystickVirtualSensorData)
///
/// {@category joystick}
bool sdlSendJoystickVirtualSensorData(
  Pointer<SdlJoystick> joystick,
  int type,
  int sensorTimestamp,
  Pointer<Float> data,
  int numValues,
) {
  final sdlSendJoystickVirtualSensorDataLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlJoystick> joystick,
          Int32 type,
          Uint64 sensorTimestamp,
          Pointer<Float> data,
          Int32 numValues,
        ),
        bool Function(
          Pointer<SdlJoystick> joystick,
          int type,
          int sensorTimestamp,
          Pointer<Float> data,
          int numValues,
        )
      >('SDL_SendJoystickVirtualSensorData');
  return sdlSendJoystickVirtualSensorDataLookupFunction(
    joystick,
    type,
    sensorTimestamp,
    data,
    numValues,
  );
}

///
/// Get the properties associated with a joystick.
///
/// The following read-only properties are provided by SDL:
///
/// - `SDL_PROP_JOYSTICK_CONTAINER_ID_STRING`: a string identifying the
/// container for this joystick, if available. (since SDL 3.6.0)
/// - `SDL_PROP_JOYSTICK_CAP_MONO_LED_BOOLEAN`: true if this joystick has an
/// LED that has adjustable brightness
/// - `SDL_PROP_JOYSTICK_CAP_RGB_LED_BOOLEAN`: true if this joystick has an LED
/// that has adjustable color
/// - `SDL_PROP_JOYSTICK_CAP_PLAYER_LED_BOOLEAN`: true if this joystick has a
/// player LED
/// - `SDL_PROP_JOYSTICK_CAP_RUMBLE_BOOLEAN`: true if this joystick has
/// left/right rumble
/// - `SDL_PROP_JOYSTICK_CAP_TRIGGER_RUMBLE_BOOLEAN`: true if this joystick has
/// simple trigger rumble
/// - `SDL_PROP_JOYSTICK_SYSTEM_GUIDE_BUTTON_BOOLEAN`: true if the system can
/// use the guide button on this joystick, for example to open the Xbox Game
/// Bar on Windows or launch Apple Games on macOS. While the system uses it,
/// SDL doesn't report guide button presses. (since SDL 3.6.0)
///
/// \param joystick the SDL_Joystick obtained from SDL_OpenJoystick().
/// \returns a valid property ID on success or 0 on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_PropertiesID SDLCALL SDL_GetJoystickProperties(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetJoystickProperties - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickProperties)
///
/// {@category joystick}
int sdlGetJoystickProperties(Pointer<SdlJoystick> joystick) {
  final sdlGetJoystickPropertiesLookupFunction = _libSdl
      .lookupFunction<
        Uint32 Function(Pointer<SdlJoystick> joystick),
        int Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetJoystickProperties');
  return sdlGetJoystickPropertiesLookupFunction(joystick);
}

///
/// Get the implementation dependent name of a joystick.
///
/// \param joystick the SDL_Joystick obtained from SDL_OpenJoystick().
/// \returns the name of the selected joystick. If no name can be found, this
/// function returns NULL; call SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickNameForID
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetJoystickName(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetJoystickName - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickName)
///
/// {@category joystick}
String? sdlGetJoystickName(Pointer<SdlJoystick> joystick) {
  final sdlGetJoystickNameLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(Pointer<SdlJoystick> joystick),
        Pointer<ffi.Utf8> Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetJoystickName');
  final result = sdlGetJoystickNameLookupFunction(joystick);
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Get the implementation dependent path of a joystick.
///
/// \param joystick the SDL_Joystick obtained from SDL_OpenJoystick().
/// \returns the path of the selected joystick. If no path can be found, this
/// function returns NULL; call SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickPathForID
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetJoystickPath(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetJoystickPath - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickPath)
///
/// {@category joystick}
String? sdlGetJoystickPath(Pointer<SdlJoystick> joystick) {
  final sdlGetJoystickPathLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(Pointer<SdlJoystick> joystick),
        Pointer<ffi.Utf8> Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetJoystickPath');
  final result = sdlGetJoystickPathLookupFunction(joystick);
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Get the player index of an opened joystick.
///
/// For XInput controllers this returns the XInput user index. Many joysticks
/// will not be able to supply this information.
///
/// \param joystick the SDL_Joystick obtained from SDL_OpenJoystick().
/// \returns the player index, or -1 if it's not available.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetJoystickPlayerIndex
///
/// ```c
/// extern SDL_DECLSPEC int SDLCALL SDL_GetJoystickPlayerIndex(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetJoystickPlayerIndex - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickPlayerIndex)
///
/// {@category joystick}
int sdlGetJoystickPlayerIndex(Pointer<SdlJoystick> joystick) {
  final sdlGetJoystickPlayerIndexLookupFunction = _libSdl
      .lookupFunction<
        Int32 Function(Pointer<SdlJoystick> joystick),
        int Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetJoystickPlayerIndex');
  return sdlGetJoystickPlayerIndexLookupFunction(joystick);
}

///
/// Set the player index of an opened joystick.
///
/// \param joystick the SDL_Joystick obtained from SDL_OpenJoystick().
/// \param player_index player index to assign to this joystick, or -1 to clear
/// the player index and turn off player LEDs.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickPlayerIndex
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetJoystickPlayerIndex(SDL_Joystick *joystick, int player_index)
/// ```
///
/// See also:
/// - [SDL_SetJoystickPlayerIndex - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetJoystickPlayerIndex)
///
/// {@category joystick}
bool sdlSetJoystickPlayerIndex(Pointer<SdlJoystick> joystick, int playerIndex) {
  final sdlSetJoystickPlayerIndexLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlJoystick> joystick, Int32 playerIndex),
        bool Function(Pointer<SdlJoystick> joystick, int playerIndex)
      >('SDL_SetJoystickPlayerIndex');
  return sdlSetJoystickPlayerIndexLookupFunction(joystick, playerIndex);
}

///
/// Get the implementation-dependent GUID for the joystick.
///
/// This function requires an open joystick.
///
/// \param joystick the SDL_Joystick obtained from SDL_OpenJoystick().
/// \returns the GUID of the given joystick. If called on an invalid index,
/// this function returns a zero GUID; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickGUIDForID
/// \sa SDL_GUIDToString
///
/// ```c
/// extern SDL_DECLSPEC SDL_GUID SDLCALL SDL_GetJoystickGUID(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetJoystickGUID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickGUID)
///
/// {@category joystick}
SdlGuid sdlGetJoystickGuid(Pointer<SdlJoystick> joystick) {
  final sdlGetJoystickGuidLookupFunction = _libSdl
      .lookupFunction<
        SdlGuid Function(Pointer<SdlJoystick> joystick),
        SdlGuid Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetJoystickGUID');
  return sdlGetJoystickGuidLookupFunction(joystick);
}

///
/// Get the USB vendor ID of an opened joystick, if available.
///
/// If the vendor ID isn't available this function returns 0.
///
/// \param joystick the SDL_Joystick obtained from SDL_OpenJoystick().
/// \returns the USB vendor ID of the selected joystick, or 0 if unavailable.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickVendorForID
///
/// ```c
/// extern SDL_DECLSPEC Uint16 SDLCALL SDL_GetJoystickVendor(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetJoystickVendor - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickVendor)
///
/// {@category joystick}
int sdlGetJoystickVendor(Pointer<SdlJoystick> joystick) {
  final sdlGetJoystickVendorLookupFunction = _libSdl
      .lookupFunction<
        Uint16 Function(Pointer<SdlJoystick> joystick),
        int Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetJoystickVendor');
  return sdlGetJoystickVendorLookupFunction(joystick);
}

///
/// Get the USB product ID of an opened joystick, if available.
///
/// If the product ID isn't available this function returns 0.
///
/// \param joystick the SDL_Joystick obtained from SDL_OpenJoystick().
/// \returns the USB product ID of the selected joystick, or 0 if unavailable.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickProductForID
///
/// ```c
/// extern SDL_DECLSPEC Uint16 SDLCALL SDL_GetJoystickProduct(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetJoystickProduct - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickProduct)
///
/// {@category joystick}
int sdlGetJoystickProduct(Pointer<SdlJoystick> joystick) {
  final sdlGetJoystickProductLookupFunction = _libSdl
      .lookupFunction<
        Uint16 Function(Pointer<SdlJoystick> joystick),
        int Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetJoystickProduct');
  return sdlGetJoystickProductLookupFunction(joystick);
}

///
/// Get the product version of an opened joystick, if available.
///
/// If the product version isn't available this function returns 0.
///
/// \param joystick the SDL_Joystick obtained from SDL_OpenJoystick().
/// \returns the product version of the selected joystick, or 0 if unavailable.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickProductVersionForID
///
/// ```c
/// extern SDL_DECLSPEC Uint16 SDLCALL SDL_GetJoystickProductVersion(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetJoystickProductVersion - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickProductVersion)
///
/// {@category joystick}
int sdlGetJoystickProductVersion(Pointer<SdlJoystick> joystick) {
  final sdlGetJoystickProductVersionLookupFunction = _libSdl
      .lookupFunction<
        Uint16 Function(Pointer<SdlJoystick> joystick),
        int Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetJoystickProductVersion');
  return sdlGetJoystickProductVersionLookupFunction(joystick);
}

///
/// Get the firmware version of an opened joystick, if available.
///
/// If the firmware version isn't available this function returns 0.
///
/// \param joystick the SDL_Joystick obtained from SDL_OpenJoystick().
/// \returns the firmware version of the selected joystick, or 0 if
/// unavailable.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC Uint16 SDLCALL SDL_GetJoystickFirmwareVersion(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetJoystickFirmwareVersion - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickFirmwareVersion)
///
/// {@category joystick}
int sdlGetJoystickFirmwareVersion(Pointer<SdlJoystick> joystick) {
  final sdlGetJoystickFirmwareVersionLookupFunction = _libSdl
      .lookupFunction<
        Uint16 Function(Pointer<SdlJoystick> joystick),
        int Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetJoystickFirmwareVersion');
  return sdlGetJoystickFirmwareVersionLookupFunction(joystick);
}

///
/// Get the serial number of an opened joystick, if available.
///
/// Returns the serial number of the joystick, or NULL if it is not available.
///
/// \param joystick the SDL_Joystick obtained from SDL_OpenJoystick().
/// \returns the serial number of the selected joystick, or NULL if
/// unavailable.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetJoystickSerial(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetJoystickSerial - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickSerial)
///
/// {@category joystick}
String? sdlGetJoystickSerial(Pointer<SdlJoystick> joystick) {
  final sdlGetJoystickSerialLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(Pointer<SdlJoystick> joystick),
        Pointer<ffi.Utf8> Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetJoystickSerial');
  final result = sdlGetJoystickSerialLookupFunction(joystick);
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Get the type of an opened joystick.
///
/// \param joystick the SDL_Joystick obtained from SDL_OpenJoystick().
/// \returns the SDL_JoystickType of the selected joystick.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickTypeForID
///
/// ```c
/// extern SDL_DECLSPEC SDL_JoystickType SDLCALL SDL_GetJoystickType(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetJoystickType - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickType)
///
/// {@category joystick}
int sdlGetJoystickType(Pointer<SdlJoystick> joystick) {
  final sdlGetJoystickTypeLookupFunction = _libSdl
      .lookupFunction<
        Int32 Function(Pointer<SdlJoystick> joystick),
        int Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetJoystickType');
  return sdlGetJoystickTypeLookupFunction(joystick);
}

///
/// Get the device information encoded in a SDL_GUID structure.
///
/// \param guid the SDL_GUID you wish to get info about.
/// \param vendor a pointer filled in with the device VID, or 0 if not
/// available.
/// \param product a pointer filled in with the device PID, or 0 if not
/// available.
/// \param version a pointer filled in with the device version, or 0 if not
/// available.
/// \param crc16 a pointer filled in with a CRC used to distinguish different
/// products with the same VID/PID, or 0 if not available.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickGUIDForID
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_GetJoystickGUIDInfo(SDL_GUID guid, Uint16 *vendor, Uint16 *product, Uint16 *version, Uint16 *crc16)
/// ```
///
/// See also:
/// - [SDL_GetJoystickGUIDInfo - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickGUIDInfo)
///
/// {@category joystick}
void sdlGetJoystickGuidInfo(
  SdlGuid guid,
  Pointer<Uint16> vendor,
  Pointer<Uint16> product,
  Pointer<Uint16> version,
  Pointer<Uint16> crc16,
) {
  final sdlGetJoystickGuidInfoLookupFunction = _libSdl
      .lookupFunction<
        Void Function(
          SdlGuid guid,
          Pointer<Uint16> vendor,
          Pointer<Uint16> product,
          Pointer<Uint16> version,
          Pointer<Uint16> crc16,
        ),
        void Function(
          SdlGuid guid,
          Pointer<Uint16> vendor,
          Pointer<Uint16> product,
          Pointer<Uint16> version,
          Pointer<Uint16> crc16,
        )
      >('SDL_GetJoystickGUIDInfo');
  return sdlGetJoystickGuidInfoLookupFunction(
    guid,
    vendor,
    product,
    version,
    crc16,
  );
}

///
/// Get the status of a specified joystick.
///
/// \param joystick the joystick to query.
/// \returns true if the joystick has been opened, false if it has not; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_JoystickConnected(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_JoystickConnected - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_JoystickConnected)
///
/// {@category joystick}
bool sdlJoystickConnected(Pointer<SdlJoystick> joystick) {
  final sdlJoystickConnectedLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlJoystick> joystick),
        bool Function(Pointer<SdlJoystick> joystick)
      >('SDL_JoystickConnected');
  return sdlJoystickConnectedLookupFunction(joystick);
}

///
/// Get the instance ID of an opened joystick.
///
/// \param joystick an SDL_Joystick structure containing joystick information.
/// \returns the instance ID of the specified joystick on success or 0 on
/// failure; call SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_JoystickID SDLCALL SDL_GetJoystickID(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetJoystickID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickID)
///
/// {@category joystick}
int sdlGetJoystickId(Pointer<SdlJoystick> joystick) {
  final sdlGetJoystickIdLookupFunction = _libSdl
      .lookupFunction<
        Uint32 Function(Pointer<SdlJoystick> joystick),
        int Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetJoystickID');
  return sdlGetJoystickIdLookupFunction(joystick);
}

///
/// Get the number of general axis controls on a joystick.
///
/// Often, the directional pad on a game controller will either look like 4
/// separate buttons or a POV hat, and not axes, but all of this is up to the
/// device and platform.
///
/// \param joystick an SDL_Joystick structure containing joystick information.
/// \returns the number of axis controls/number of axes on success or -1 on
/// failure; call SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickAxis
/// \sa SDL_GetNumJoystickBalls
/// \sa SDL_GetNumJoystickButtons
/// \sa SDL_GetNumJoystickHats
///
/// ```c
/// extern SDL_DECLSPEC int SDLCALL SDL_GetNumJoystickAxes(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetNumJoystickAxes - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetNumJoystickAxes)
///
/// {@category joystick}
int sdlGetNumJoystickAxes(Pointer<SdlJoystick> joystick) {
  final sdlGetNumJoystickAxesLookupFunction = _libSdl
      .lookupFunction<
        Int32 Function(Pointer<SdlJoystick> joystick),
        int Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetNumJoystickAxes');
  return sdlGetNumJoystickAxesLookupFunction(joystick);
}

///
/// Get the number of trackballs on a joystick.
///
/// Joystick trackballs have only relative motion events associated with them
/// and their state cannot be polled.
///
/// Most joysticks do not have trackballs.
///
/// \param joystick an SDL_Joystick structure containing joystick information.
/// \returns the number of trackballs on success or -1 on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickBall
/// \sa SDL_GetNumJoystickAxes
/// \sa SDL_GetNumJoystickButtons
/// \sa SDL_GetNumJoystickHats
///
/// ```c
/// extern SDL_DECLSPEC int SDLCALL SDL_GetNumJoystickBalls(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetNumJoystickBalls - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetNumJoystickBalls)
///
/// {@category joystick}
int sdlGetNumJoystickBalls(Pointer<SdlJoystick> joystick) {
  final sdlGetNumJoystickBallsLookupFunction = _libSdl
      .lookupFunction<
        Int32 Function(Pointer<SdlJoystick> joystick),
        int Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetNumJoystickBalls');
  return sdlGetNumJoystickBallsLookupFunction(joystick);
}

///
/// Get the number of POV hats on a joystick.
///
/// \param joystick an SDL_Joystick structure containing joystick information.
/// \returns the number of POV hats on success or -1 on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickHat
/// \sa SDL_GetNumJoystickAxes
/// \sa SDL_GetNumJoystickBalls
/// \sa SDL_GetNumJoystickButtons
///
/// ```c
/// extern SDL_DECLSPEC int SDLCALL SDL_GetNumJoystickHats(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetNumJoystickHats - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetNumJoystickHats)
///
/// {@category joystick}
int sdlGetNumJoystickHats(Pointer<SdlJoystick> joystick) {
  final sdlGetNumJoystickHatsLookupFunction = _libSdl
      .lookupFunction<
        Int32 Function(Pointer<SdlJoystick> joystick),
        int Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetNumJoystickHats');
  return sdlGetNumJoystickHatsLookupFunction(joystick);
}

///
/// Get the number of buttons on a joystick.
///
/// \param joystick an SDL_Joystick structure containing joystick information.
/// \returns the number of buttons on success or -1 on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetJoystickButton
/// \sa SDL_GetNumJoystickAxes
/// \sa SDL_GetNumJoystickBalls
/// \sa SDL_GetNumJoystickHats
///
/// ```c
/// extern SDL_DECLSPEC int SDLCALL SDL_GetNumJoystickButtons(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetNumJoystickButtons - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetNumJoystickButtons)
///
/// {@category joystick}
int sdlGetNumJoystickButtons(Pointer<SdlJoystick> joystick) {
  final sdlGetNumJoystickButtonsLookupFunction = _libSdl
      .lookupFunction<
        Int32 Function(Pointer<SdlJoystick> joystick),
        int Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetNumJoystickButtons');
  return sdlGetNumJoystickButtonsLookupFunction(joystick);
}

///
/// Set the state of joystick event processing.
///
/// If joystick events are disabled, you must call SDL_UpdateJoysticks()
/// yourself and check the state of the joystick when you want joystick
/// information.
///
/// \param enabled whether to process joystick events or not.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_JoystickEventsEnabled
/// \sa SDL_UpdateJoysticks
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_SetJoystickEventsEnabled(bool enabled)
/// ```
///
/// See also:
/// - [SDL_SetJoystickEventsEnabled - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetJoystickEventsEnabled)
///
/// {@category joystick}
void sdlSetJoystickEventsEnabled(bool enabled) {
  final sdlSetJoystickEventsEnabledLookupFunction = _libSdl
      .lookupFunction<Void Function(Bool enabled), void Function(bool enabled)>(
        'SDL_SetJoystickEventsEnabled',
      );
  return sdlSetJoystickEventsEnabledLookupFunction(enabled);
}

///
/// Query the state of joystick event processing.
///
/// If joystick events are disabled, you must call SDL_UpdateJoysticks()
/// yourself and check the state of the joystick when you want joystick
/// information.
///
/// \returns true if joystick events are being processed, false otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetJoystickEventsEnabled
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_JoystickEventsEnabled(void)
/// ```
///
/// See also:
/// - [SDL_JoystickEventsEnabled - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_JoystickEventsEnabled)
///
/// {@category joystick}
bool sdlJoystickEventsEnabled() {
  final sdlJoystickEventsEnabledLookupFunction = _libSdl
      .lookupFunction<Bool Function(), bool Function()>(
        'SDL_JoystickEventsEnabled',
      );
  return sdlJoystickEventsEnabledLookupFunction();
}

///
/// Update the current state of the open joysticks.
///
/// This is called automatically by the event loop if any joystick events are
/// enabled and SDL_HINT_AUTO_UPDATE_JOYSTICKS hasn't been set to "0".
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_UpdateJoysticks(void)
/// ```
///
/// See also:
/// - [SDL_UpdateJoysticks - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_UpdateJoysticks)
///
/// {@category joystick}
void sdlUpdateJoysticks() {
  final sdlUpdateJoysticksLookupFunction = _libSdl
      .lookupFunction<Void Function(), void Function()>('SDL_UpdateJoysticks');
  return sdlUpdateJoysticksLookupFunction();
}

///
/// Get the current state of an axis control on a joystick.
///
/// SDL makes no promises about what part of the joystick any given axis refers
/// to. Your game should have some sort of configuration UI to let users
/// specify what each axis should be bound to. Alternately, SDL's higher-level
/// Game Controller API makes a great effort to apply order to this lower-level
/// interface, so you know that a specific axis is the "left thumb stick," etc.
///
/// The value returned by SDL_GetJoystickAxis() is a signed integer (-32768 to
/// 32767) representing the current position of the axis. It may be necessary
/// to impose certain tolerances on these values to account for jitter.
///
/// \param joystick an SDL_Joystick structure containing joystick information.
/// \param axis the axis to query; the axis indices start at index 0.
/// \returns a 16-bit signed integer representing the current position of the
/// axis or 0 on failure; call SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetNumJoystickAxes
///
/// ```c
/// extern SDL_DECLSPEC Sint16 SDLCALL SDL_GetJoystickAxis(SDL_Joystick *joystick, int axis)
/// ```
///
/// See also:
/// - [SDL_GetJoystickAxis - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickAxis)
///
/// {@category joystick}
int sdlGetJoystickAxis(Pointer<SdlJoystick> joystick, int axis) {
  final sdlGetJoystickAxisLookupFunction = _libSdl
      .lookupFunction<
        Int16 Function(Pointer<SdlJoystick> joystick, Int32 axis),
        int Function(Pointer<SdlJoystick> joystick, int axis)
      >('SDL_GetJoystickAxis');
  return sdlGetJoystickAxisLookupFunction(joystick, axis);
}

///
/// Get the initial state of an axis control on a joystick.
///
/// The state is a value ranging from -32768 to 32767.
///
/// The axis indices start at index 0.
///
/// \param joystick an SDL_Joystick structure containing joystick information.
/// \param axis the axis to query; the axis indices start at index 0.
/// \param state upon return, the initial value is supplied here.
/// \returns true if this axis has any initial value, or false if not.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetJoystickAxisInitialState(SDL_Joystick *joystick, int axis, Sint16 *state)
/// ```
///
/// See also:
/// - [SDL_GetJoystickAxisInitialState - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickAxisInitialState)
///
/// {@category joystick}
bool sdlGetJoystickAxisInitialState(
  Pointer<SdlJoystick> joystick,
  int axis,
  Pointer<Int16> state,
) {
  final sdlGetJoystickAxisInitialStateLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlJoystick> joystick,
          Int32 axis,
          Pointer<Int16> state,
        ),
        bool Function(
          Pointer<SdlJoystick> joystick,
          int axis,
          Pointer<Int16> state,
        )
      >('SDL_GetJoystickAxisInitialState');
  return sdlGetJoystickAxisInitialStateLookupFunction(joystick, axis, state);
}

///
/// Get the ball axis change since the last poll.
///
/// Trackballs can only return relative motion since the last call to
/// SDL_GetJoystickBall(), these motion deltas are placed into `dx` and `dy`.
///
/// Most joysticks do not have trackballs.
///
/// \param joystick the SDL_Joystick to query.
/// \param ball the ball index to query; ball indices start at index 0.
/// \param dx stores the difference in the x axis position since the last poll.
/// \param dy stores the difference in the y axis position since the last poll.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetNumJoystickBalls
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetJoystickBall(SDL_Joystick *joystick, int ball, int *dx, int *dy)
/// ```
///
/// See also:
/// - [SDL_GetJoystickBall - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickBall)
///
/// {@category joystick}
bool sdlGetJoystickBall(
  Pointer<SdlJoystick> joystick,
  int ball,
  Pointer<Int32> dx,
  Pointer<Int32> dy,
) {
  final sdlGetJoystickBallLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlJoystick> joystick,
          Int32 ball,
          Pointer<Int32> dx,
          Pointer<Int32> dy,
        ),
        bool Function(
          Pointer<SdlJoystick> joystick,
          int ball,
          Pointer<Int32> dx,
          Pointer<Int32> dy,
        )
      >('SDL_GetJoystickBall');
  return sdlGetJoystickBallLookupFunction(joystick, ball, dx, dy);
}

///
/// Get the current state of a POV hat on a joystick.
///
/// The returned value will be one of the `SDL_HAT_*` values.
///
/// \param joystick an SDL_Joystick structure containing joystick information.
/// \param hat the hat index to get the state from; indices start at index 0.
/// \returns the current hat position.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetNumJoystickHats
///
/// ```c
/// extern SDL_DECLSPEC Uint8 SDLCALL SDL_GetJoystickHat(SDL_Joystick *joystick, int hat)
/// ```
///
/// See also:
/// - [SDL_GetJoystickHat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickHat)
///
/// {@category joystick}
int sdlGetJoystickHat(Pointer<SdlJoystick> joystick, int hat) {
  final sdlGetJoystickHatLookupFunction = _libSdl
      .lookupFunction<
        Uint8 Function(Pointer<SdlJoystick> joystick, Int32 hat),
        int Function(Pointer<SdlJoystick> joystick, int hat)
      >('SDL_GetJoystickHat');
  return sdlGetJoystickHatLookupFunction(joystick, hat);
}

///
/// Get the current state of a button on a joystick.
///
/// \param joystick an SDL_Joystick structure containing joystick information.
/// \param button the button index to get the state from; indices start at
/// index 0.
/// \returns true if the button is pressed, false otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetNumJoystickButtons
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetJoystickButton(SDL_Joystick *joystick, int button)
/// ```
///
/// See also:
/// - [SDL_GetJoystickButton - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickButton)
///
/// {@category joystick}
bool sdlGetJoystickButton(Pointer<SdlJoystick> joystick, int button) {
  final sdlGetJoystickButtonLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlJoystick> joystick, Int32 button),
        bool Function(Pointer<SdlJoystick> joystick, int button)
      >('SDL_GetJoystickButton');
  return sdlGetJoystickButtonLookupFunction(joystick, button);
}

///
/// Return whether a joystick has a particular sensor.
///
/// Sensors are disabled by default and SDL_SetJoystickSensorEnabled() is used
/// to enable them.
///
/// \param joystick the joystick to query.
/// \param type the type of sensor to query.
/// \returns true if the sensor exists, false otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_GetJoystickSensorData
/// \sa SDL_GetJoystickSensorDataRate
/// \sa SDL_SetJoystickSensorEnabled
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_JoystickHasSensor(SDL_Joystick *joystick, SDL_SensorType type)
/// ```
///
/// See also:
/// - [SDL_JoystickHasSensor - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_JoystickHasSensor)
///
/// {@category joystick}
bool sdlJoystickHasSensor(Pointer<SdlJoystick> joystick, int type) {
  final sdlJoystickHasSensorLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlJoystick> joystick, Int32 type),
        bool Function(Pointer<SdlJoystick> joystick, int type)
      >('SDL_JoystickHasSensor');
  return sdlJoystickHasSensorLookupFunction(joystick, type);
}

///
/// Set whether data reporting for a joystick sensor is enabled.
///
/// Sensors are disabled by default and this function is used to enable them.
///
/// \param joystick the joystick to update.
/// \param type the type of sensor to enable/disable.
/// \param enabled whether data reporting should be enabled.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_JoystickHasSensor
/// \sa SDL_JoystickSensorEnabled
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetJoystickSensorEnabled(SDL_Joystick *joystick, SDL_SensorType type, bool enabled)
/// ```
///
/// See also:
/// - [SDL_SetJoystickSensorEnabled - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetJoystickSensorEnabled)
///
/// {@category joystick}
bool sdlSetJoystickSensorEnabled(
  Pointer<SdlJoystick> joystick,
  int type,
  bool enabled,
) {
  final sdlSetJoystickSensorEnabledLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlJoystick> joystick, Int32 type, Bool enabled),
        bool Function(Pointer<SdlJoystick> joystick, int type, bool enabled)
      >('SDL_SetJoystickSensorEnabled');
  return sdlSetJoystickSensorEnabledLookupFunction(joystick, type, enabled);
}

///
/// Query whether sensor data reporting is enabled for a joystick.
///
/// \param joystick the joystick to query.
/// \param type the type of sensor to query.
/// \returns true if the sensor is enabled, false otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// \sa SDL_SetJoystickSensorEnabled
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_JoystickSensorEnabled(SDL_Joystick *joystick, SDL_SensorType type)
/// ```
///
/// See also:
/// - [SDL_JoystickSensorEnabled - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_JoystickSensorEnabled)
///
/// {@category joystick}
bool sdlJoystickSensorEnabled(Pointer<SdlJoystick> joystick, int type) {
  final sdlJoystickSensorEnabledLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlJoystick> joystick, Int32 type),
        bool Function(Pointer<SdlJoystick> joystick, int type)
      >('SDL_JoystickSensorEnabled');
  return sdlJoystickSensorEnabledLookupFunction(joystick, type);
}

///
/// Get the data rate (number of events per second) of a joystick sensor.
///
/// \param joystick the joystick to query.
/// \param type the type of sensor to query.
/// \returns the data rate, or 0.0f if the data rate is not available.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// ```c
/// extern SDL_DECLSPEC float SDLCALL SDL_GetJoystickSensorDataRate(SDL_Joystick *joystick, SDL_SensorType type)
/// ```
///
/// See also:
/// - [SDL_GetJoystickSensorDataRate - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickSensorDataRate)
///
/// {@category joystick}
double sdlGetJoystickSensorDataRate(Pointer<SdlJoystick> joystick, int type) {
  final sdlGetJoystickSensorDataRateLookupFunction = _libSdl
      .lookupFunction<
        Float Function(Pointer<SdlJoystick> joystick, Int32 type),
        double Function(Pointer<SdlJoystick> joystick, int type)
      >('SDL_GetJoystickSensorDataRate');
  return sdlGetJoystickSensorDataRateLookupFunction(joystick, type);
}

///
/// Get the current state of a joystick sensor.
///
/// The number of values and interpretation of the data is sensor dependent.
/// See the remarks in SDL_SensorType for details for each type of sensor.
///
/// \param joystick the joystick to query.
/// \param type the type of sensor to query.
/// \param data a pointer filled with the current sensor state.
/// \param num_values the number of values to write to data.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetJoystickSensorData(SDL_Joystick *joystick, SDL_SensorType type, float *data, int num_values)
/// ```
///
/// See also:
/// - [SDL_GetJoystickSensorData - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickSensorData)
///
/// {@category joystick}
bool sdlGetJoystickSensorData(
  Pointer<SdlJoystick> joystick,
  int type,
  Pointer<Float> data,
  int numValues,
) {
  final sdlGetJoystickSensorDataLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlJoystick> joystick,
          Int32 type,
          Pointer<Float> data,
          Int32 numValues,
        ),
        bool Function(
          Pointer<SdlJoystick> joystick,
          int type,
          Pointer<Float> data,
          int numValues,
        )
      >('SDL_GetJoystickSensorData');
  return sdlGetJoystickSensorDataLookupFunction(
    joystick,
    type,
    data,
    numValues,
  );
}

///
/// Start a rumble effect.
///
/// Each call to this function cancels any previous rumble effect, and calling
/// it with 0 intensity stops any rumbling.
///
/// This function requires you to process SDL events or call
/// SDL_UpdateJoysticks() to update rumble state.
///
/// \param joystick the joystick to vibrate.
/// \param low_frequency_rumble the intensity of the low frequency (left)
/// rumble motor, from 0 to 0xFFFF.
/// \param high_frequency_rumble the intensity of the high frequency (right)
/// rumble motor, from 0 to 0xFFFF.
/// \param duration_ms the duration of the rumble effect, in milliseconds.
/// \returns true, or false if rumble isn't supported on this joystick.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RumbleJoystick(SDL_Joystick *joystick, Uint16 low_frequency_rumble, Uint16 high_frequency_rumble, Uint32 duration_ms)
/// ```
///
/// See also:
/// - [SDL_RumbleJoystick - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RumbleJoystick)
///
/// {@category joystick}
bool sdlRumbleJoystick(
  Pointer<SdlJoystick> joystick,
  int lowFrequencyRumble,
  int highFrequencyRumble,
  int durationMs,
) {
  final sdlRumbleJoystickLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlJoystick> joystick,
          Uint16 lowFrequencyRumble,
          Uint16 highFrequencyRumble,
          Uint32 durationMs,
        ),
        bool Function(
          Pointer<SdlJoystick> joystick,
          int lowFrequencyRumble,
          int highFrequencyRumble,
          int durationMs,
        )
      >('SDL_RumbleJoystick');
  return sdlRumbleJoystickLookupFunction(
    joystick,
    lowFrequencyRumble,
    highFrequencyRumble,
    durationMs,
  );
}

///
/// Start a rumble effect in the joystick's triggers.
///
/// Each call to this function cancels any previous trigger rumble effect, and
/// calling it with 0 intensity stops any rumbling.
///
/// Note that this is rumbling of the _triggers_ and not the game controller as
/// a whole. This is currently only supported on Xbox One controllers. If you
/// want the (more common) whole-controller rumble, use SDL_RumbleJoystick()
/// instead.
///
/// This function requires you to process SDL events or call
/// SDL_UpdateJoysticks() to update rumble state.
///
/// \param joystick the joystick to vibrate.
/// \param left_rumble the intensity of the left trigger rumble motor, from 0
/// to 0xFFFF.
/// \param right_rumble the intensity of the right trigger rumble motor, from 0
/// to 0xFFFF.
/// \param duration_ms the duration of the rumble effect, in milliseconds.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_RumbleJoystick
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_RumbleJoystickTriggers(SDL_Joystick *joystick, Uint16 left_rumble, Uint16 right_rumble, Uint32 duration_ms)
/// ```
///
/// See also:
/// - [SDL_RumbleJoystickTriggers - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RumbleJoystickTriggers)
///
/// {@category joystick}
bool sdlRumbleJoystickTriggers(
  Pointer<SdlJoystick> joystick,
  int leftRumble,
  int rightRumble,
  int durationMs,
) {
  final sdlRumbleJoystickTriggersLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlJoystick> joystick,
          Uint16 leftRumble,
          Uint16 rightRumble,
          Uint32 durationMs,
        ),
        bool Function(
          Pointer<SdlJoystick> joystick,
          int leftRumble,
          int rightRumble,
          int durationMs,
        )
      >('SDL_RumbleJoystickTriggers');
  return sdlRumbleJoystickTriggersLookupFunction(
    joystick,
    leftRumble,
    rightRumble,
    durationMs,
  );
}

///
/// Update a joystick's LED color.
///
/// An example of a joystick LED is the light on the back of a PlayStation 4's
/// DualShock 4 controller.
///
/// For joysticks with a single color LED, the maximum of the RGB values will
/// be used as the LED brightness.
///
/// \param joystick the joystick to update.
/// \param red the intensity of the red LED.
/// \param green the intensity of the green LED.
/// \param blue the intensity of the blue LED.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetJoystickLED(SDL_Joystick *joystick, Uint8 red, Uint8 green, Uint8 blue)
/// ```
///
/// See also:
/// - [SDL_SetJoystickLED - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetJoystickLED)
///
/// {@category joystick}
bool sdlSetJoystickLed(
  Pointer<SdlJoystick> joystick,
  int red,
  int green,
  int blue,
) {
  final sdlSetJoystickLedLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlJoystick> joystick,
          Uint8 red,
          Uint8 green,
          Uint8 blue,
        ),
        bool Function(
          Pointer<SdlJoystick> joystick,
          int red,
          int green,
          int blue,
        )
      >('SDL_SetJoystickLED');
  return sdlSetJoystickLedLookupFunction(joystick, red, green, blue);
}

///
/// Send a joystick specific effect packet.
///
/// \param joystick the joystick to affect.
/// \param data the data to send to the joystick.
/// \param size the size of the data to send to the joystick.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SendJoystickEffect(SDL_Joystick *joystick, const void *data, int size)
/// ```
///
/// See also:
/// - [SDL_SendJoystickEffect - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SendJoystickEffect)
///
/// {@category joystick}
bool sdlSendJoystickEffect(
  Pointer<SdlJoystick> joystick,
  Pointer<Void> data,
  int size,
) {
  final sdlSendJoystickEffectLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlJoystick> joystick,
          Pointer<Void> data,
          Int32 size,
        ),
        bool Function(
          Pointer<SdlJoystick> joystick,
          Pointer<Void> data,
          int size,
        )
      >('SDL_SendJoystickEffect');
  return sdlSendJoystickEffectLookupFunction(joystick, data, size);
}

///
/// Close a joystick previously opened with SDL_OpenJoystick().
///
/// \param joystick the joystick device to close.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_OpenJoystick
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_CloseJoystick(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_CloseJoystick - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CloseJoystick)
///
/// {@category joystick}
void sdlCloseJoystick(Pointer<SdlJoystick> joystick) {
  final sdlCloseJoystickLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlJoystick> joystick),
        void Function(Pointer<SdlJoystick> joystick)
      >('SDL_CloseJoystick');
  return sdlCloseJoystickLookupFunction(joystick);
}

///
/// Get the connection state of a joystick.
///
/// \param joystick the joystick to query.
/// \returns the connection state on success or
/// `SDL_JOYSTICK_CONNECTION_INVALID` on failure; call SDL_GetError()
/// for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_JoystickConnectionState SDLCALL SDL_GetJoystickConnectionState(SDL_Joystick *joystick)
/// ```
///
/// See also:
/// - [SDL_GetJoystickConnectionState - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickConnectionState)
///
/// {@category joystick}
int sdlGetJoystickConnectionState(Pointer<SdlJoystick> joystick) {
  final sdlGetJoystickConnectionStateLookupFunction = _libSdl
      .lookupFunction<
        Int32 Function(Pointer<SdlJoystick> joystick),
        int Function(Pointer<SdlJoystick> joystick)
      >('SDL_GetJoystickConnectionState');
  return sdlGetJoystickConnectionStateLookupFunction(joystick);
}

///
/// Get the battery state of a joystick.
///
/// You should never take a battery status as absolute truth. Batteries
/// (especially failing batteries) are delicate hardware, and the values
/// reported here are best estimates based on what that hardware reports. It's
/// not uncommon for older batteries to lose stored power much faster than it
/// reports, or completely drain when reporting it has 20 percent left, etc.
///
/// \param joystick the joystick to query.
/// \param percent a pointer filled in with the percentage of battery life
/// left, between 0 and 100, or NULL to ignore. This will be
/// filled in with -1 we can't determine a value or there is no
/// battery.
/// \returns the current battery state or `SDL_POWERSTATE_ERROR` on failure;
/// call SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_PowerState SDLCALL SDL_GetJoystickPowerInfo(SDL_Joystick *joystick, int *percent)
/// ```
///
/// See also:
/// - [SDL_GetJoystickPowerInfo - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetJoystickPowerInfo)
///
/// {@category joystick}
int sdlGetJoystickPowerInfo(
  Pointer<SdlJoystick> joystick,
  Pointer<Int32> percent,
) {
  final sdlGetJoystickPowerInfoLookupFunction = _libSdl
      .lookupFunction<
        Int32 Function(Pointer<SdlJoystick> joystick, Pointer<Int32> percent),
        int Function(Pointer<SdlJoystick> joystick, Pointer<Int32> percent)
      >('SDL_GetJoystickPowerInfo');
  return sdlGetJoystickPowerInfoLookupFunction(joystick, percent);
}
