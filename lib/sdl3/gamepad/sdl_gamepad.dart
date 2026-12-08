part of '../sdl_gamepad.dart';

extension SdlGamepadEx on SdlGamepad {
  ///
  /// Add support for gamepads that SDL is unaware of or change the binding of an
  /// existing gamepad.
  ///
  /// The mapping string has the format "GUID,name,mapping", where GUID is the
  /// string value from SDL_GUIDToString(), name is the human readable string for
  /// the device and mappings are gamepad mappings to joystick ones. Under
  /// Windows there is a reserved GUID of "xinput" that covers all XInput
  /// devices. The mapping format for joystick is:
  ///
  /// - `bX`: a joystick button, index X
  /// - `hX.Y`: hat X with value Y
  /// - `aX`: axis X of the joystick
  ///
  /// Buttons can be used as a gamepad axes and vice versa.
  ///
  /// If a device with this GUID is already plugged in, SDL will generate an
  /// SDL_EVENT_GAMEPAD_ADDED event.
  ///
  /// This string shows an example of a valid mapping for a gamepad:
  ///
  /// ```c
  /// "341a3608000000000000504944564944,Afterglow PS3 Controller,a:b1,b:b2,y:b3,x:b0,start:b9,guide:b12,back:b8,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftshoulder:b4,rightshoulder:b5,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b6,righttrigger:b7"
  /// ```
  ///
  /// \param mapping the mapping string.
  /// \returns 1 if a new mapping is added, 0 if an existing mapping is updated,
  /// -1 on failure; call SDL_GetError() for more information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_AddGamepadMappingsFromFile
  /// \sa SDL_AddGamepadMappingsFromIO
  /// \sa SDL_GetGamepadMapping
  /// \sa SDL_GetGamepadMappingForGUID
  /// \sa SDL_HINT_GAMECONTROLLERCONFIG
  /// \sa SDL_HINT_GAMECONTROLLERCONFIG_FILE
  /// \sa SDL_EVENT_GAMEPAD_ADDED
  ///
  /// ```c
  /// extern SDL_DECLSPEC int SDLCALL SDL_AddGamepadMapping(const char *mapping)
  /// ```
  ///
  /// See also:
  /// - [SDL_AddGamepadMapping - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_AddGamepadMapping)
  ///
  /// {@category gamepad}
  static int addMapping(String mappingString) =>
      sdlAddGamepadMapping(mappingString);

  ///
  /// Load a set of gamepad mappings from an SDL_IOStream.
  ///
  /// You can call this function several times, if needed, to load different
  /// database files.
  ///
  /// If a new mapping is loaded for an already known gamepad GUID, the later
  /// version will overwrite the one currently loaded.
  ///
  /// Any new mappings for already plugged in controllers will generate
  /// SDL_EVENT_GAMEPAD_ADDED events.
  ///
  /// Mappings not belonging to the current platform or with no platform field
  /// specified will be ignored (i.e. mappings for Linux will be ignored in
  /// Windows, etc).
  ///
  /// This function will load the text database entirely in memory before
  /// processing it, so take this into consideration if you are in a memory
  /// constrained environment.
  ///
  /// \param src the data stream for the mappings to be added.
  /// \param closeio if true, calls SDL_CloseIO() on `src` before returning, even
  /// in the case of an error.
  /// \returns the number of mappings added or -1 on failure; call SDL_GetError()
  /// for more information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_AddGamepadMapping
  /// \sa SDL_AddGamepadMappingsFromFile
  /// \sa SDL_GetGamepadMapping
  /// \sa SDL_GetGamepadMappingForGUID
  /// \sa SDL_HINT_GAMECONTROLLERCONFIG
  /// \sa SDL_HINT_GAMECONTROLLERCONFIG_FILE
  /// \sa SDL_EVENT_GAMEPAD_ADDED
  ///
  /// ```c
  /// extern SDL_DECLSPEC int SDLCALL SDL_AddGamepadMappingsFromIO(SDL_IOStream *src, bool closeio)
  /// ```
  ///
  /// See also:
  /// - [SDL_AddGamepadMappingsFromIO - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_AddGamepadMappingsFromIO)
  ///
  /// {@category gamepad}
  static int addMappingsFromIo(
    Pointer<SdlIoStream> src, {
    bool closeio = false,
  }) => sdlAddGamepadMappingsFromIo(src, closeio);

  ///
  /// Load a set of gamepad mappings from a file.
  ///
  /// You can call this function several times, if needed, to load different
  /// database files.
  ///
  /// If a new mapping is loaded for an already known gamepad GUID, the later
  /// version will overwrite the one currently loaded.
  ///
  /// Any new mappings for already plugged in controllers will generate
  /// SDL_EVENT_GAMEPAD_ADDED events.
  ///
  /// Mappings not belonging to the current platform or with no platform field
  /// specified will be ignored (i.e. mappings for Linux will be ignored in
  /// Windows, etc).
  ///
  /// \param file the mappings file to load.
  /// \returns the number of mappings added or -1 on failure; call SDL_GetError()
  /// for more information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_AddGamepadMapping
  /// \sa SDL_AddGamepadMappingsFromIO
  /// \sa SDL_GetGamepadMapping
  /// \sa SDL_GetGamepadMappingForGUID
  /// \sa SDL_HINT_GAMECONTROLLERCONFIG
  /// \sa SDL_HINT_GAMECONTROLLERCONFIG_FILE
  /// \sa SDL_EVENT_GAMEPAD_ADDED
  ///
  /// ```c
  /// extern SDL_DECLSPEC int SDLCALL SDL_AddGamepadMappingsFromFile(const char *file)
  /// ```
  ///
  /// See also:
  /// - [SDL_AddGamepadMappingsFromFile - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_AddGamepadMappingsFromFile)
  ///
  /// {@category gamepad}
  static int addMappingFromFile(String file) =>
      sdlAddGamepadMappingsFromFile(file);

  ///
  /// Reinitialize the SDL mapping database to its initial state.
  ///
  /// This will generate gamepad events as needed if device mappings change.
  ///
  /// \returns true on success or false on failure; call SDL_GetError() for more
  /// information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_ReloadGamepadMappings(void)
  /// ```
  ///
  /// See also:
  /// - [SDL_ReloadGamepadMappings - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ReloadGamepadMappings)
  ///
  /// {@category gamepad}
  static bool reloadMappings() => sdlReloadGamepadMappings();

  ///
  /// Get the current gamepad mappings.
  ///
  /// \param count a pointer filled in with the number of mappings returned, can
  /// be NULL.
  /// \returns an array of the mapping strings, NULL-terminated, or NULL on
  /// failure; call SDL_GetError() for more information. This is a
  /// single allocation that should be freed with SDL_free() when it is
  /// no longer needed.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC char ** SDLCALL SDL_GetGamepadMappings(int *count)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadMappings - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadMappings)
  ///
  /// {@category gamepad}
  static List<String> getMappings() => sdlxGetGamepadMappings();

  ///
  /// Get the gamepad mapping string for a given GUID.
  ///
  /// \param guid a structure containing the GUID for which a mapping is desired.
  /// \returns a mapping string or NULL on failure; call SDL_GetError() for more
  /// information. This should be freed with SDL_free() when it is no
  /// longer needed.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetJoystickGUIDForID
  /// \sa SDL_GetJoystickGUID
  ///
  /// ```c
  /// extern SDL_DECLSPEC char * SDLCALL SDL_GetGamepadMappingForGUID(SDL_GUID guid)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadMappingForGUID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadMappingForGUID)
  ///
  /// {@category gamepad}
  static String? getMappingForGuid(SdlGuid guid) =>
      sdlxGetGamepadMappingForGuid(guid);

  ///
  /// Set the current mapping of a joystick or gamepad.
  ///
  /// Details about mappings are discussed with SDL_AddGamepadMapping().
  ///
  /// \param instance_id the joystick instance ID.
  /// \param mapping the mapping to use for this device, or NULL to clear the
  /// mapping.
  /// \returns true on success or false on failure; call SDL_GetError() for more
  /// information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_AddGamepadMapping
  /// \sa SDL_GetGamepadMapping
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_SetGamepadMapping(SDL_JoystickID instance_id, const char *mapping)
  /// ```
  ///
  /// See also:
  /// - [SDL_SetGamepadMapping - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetGamepadMapping)
  ///
  /// {@category gamepad}
  static bool setMapping(int instanceId, String? mapping) =>
      sdlSetGamepadMapping(instanceId, mapping);

  ///
  /// Get a list of currently connected gamepads.
  ///
  /// \param count a pointer filled in with the number of gamepads returned, may
  /// be NULL.
  /// \returns a 0 terminated array of joystick instance IDs or NULL on failure;
  /// call SDL_GetError() for more information. This should be freed
  /// with SDL_free() when it is no longer needed.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_HasGamepad
  /// \sa SDL_OpenGamepad
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_JoystickID * SDLCALL SDL_GetGamepads(int *count)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepads - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepads)
  ///
  /// {@category gamepad}
  static List<int> gets() => sdlxGetGamepads();

  ///
  /// Check if the given joystick is supported by the gamepad interface.
  ///
  /// \param instance_id the joystick instance ID.
  /// \returns true if the given joystick is supported by the gamepad interface,
  /// false if it isn't or it's an invalid index.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetJoysticks
  /// \sa SDL_OpenGamepad
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_IsGamepad(SDL_JoystickID instance_id)
  /// ```
  ///
  /// See also:
  /// - [SDL_IsGamepad - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_IsGamepad)
  ///
  /// {@category gamepad}
  static bool isGamepad(int instanceId) => sdlIsGamepad(instanceId);

  ///
  /// Get the implementation dependent name of a gamepad.
  ///
  /// This can be called before any gamepads are opened.
  ///
  /// \param instance_id the joystick instance ID.
  /// \returns the name of the selected gamepad. If no name can be found, this
  /// function returns NULL; call SDL_GetError() for more information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadName
  /// \sa SDL_GetGamepads
  ///
  /// ```c
  /// extern SDL_DECLSPEC const char * SDLCALL SDL_GetGamepadNameForID(SDL_JoystickID instance_id)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadNameForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadNameForID)
  ///
  /// {@category gamepad}
  static String? getNameForId(int instanceId) =>
      sdlGetGamepadNameForId(instanceId);

  ///
  /// Get the implementation dependent path of a gamepad.
  ///
  /// This can be called before any gamepads are opened.
  ///
  /// \param instance_id the joystick instance ID.
  /// \returns the path of the selected gamepad. If no path can be found, this
  /// function returns NULL; call SDL_GetError() for more information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadPath
  /// \sa SDL_GetGamepads
  ///
  /// ```c
  /// extern SDL_DECLSPEC const char * SDLCALL SDL_GetGamepadPathForID(SDL_JoystickID instance_id)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadPathForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadPathForID)
  ///
  /// {@category gamepad}
  static String? getPathForId(int instanceId) =>
      sdlGetGamepadPathForId(instanceId);

  ///
  /// Get the player index of a gamepad.
  ///
  /// This can be called before any gamepads are opened.
  ///
  /// \param instance_id the joystick instance ID.
  /// \returns the player index of a gamepad, or -1 if it's not available.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadPlayerIndex
  /// \sa SDL_GetGamepads
  ///
  /// ```c
  /// extern SDL_DECLSPEC int SDLCALL SDL_GetGamepadPlayerIndexForID(SDL_JoystickID instance_id)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadPlayerIndexForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadPlayerIndexForID)
  ///
  /// {@category gamepad}
  static int getPlayerIndexForId(int instanceId) =>
      sdlGetGamepadPlayerIndexForId(instanceId);

  ///
  /// Get the implementation-dependent GUID of a gamepad.
  ///
  /// This can be called before any gamepads are opened.
  ///
  /// \param instance_id the joystick instance ID.
  /// \returns the GUID of the selected gamepad. If called on an invalid index,
  /// this function returns a zero GUID.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GUIDToString
  /// \sa SDL_GetGamepads
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_GUID SDLCALL SDL_GetGamepadGUIDForID(SDL_JoystickID instance_id)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadGUIDForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadGUIDForID)
  ///
  /// {@category gamepad}
  static SdlGuid getGuidForId(int instanceId) =>
      sdlGetGamepadGuidForId(instanceId);

  ///
  /// Get the USB vendor ID of a gamepad, if available.
  ///
  /// This can be called before any gamepads are opened. If the vendor ID isn't
  /// available this function returns 0.
  ///
  /// \param instance_id the joystick instance ID.
  /// \returns the USB vendor ID of the selected gamepad. If called on an invalid
  /// index, this function returns zero.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadVendor
  /// \sa SDL_GetGamepads
  ///
  /// ```c
  /// extern SDL_DECLSPEC Uint16 SDLCALL SDL_GetGamepadVendorForID(SDL_JoystickID instance_id)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadVendorForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadVendorForID)
  ///
  /// {@category gamepad}
  static int getVendorForId(int instanceId) =>
      sdlGetGamepadVendorForId(instanceId);

  ///
  /// Get the USB product ID of a gamepad, if available.
  ///
  /// This can be called before any gamepads are opened. If the product ID isn't
  /// available this function returns 0.
  ///
  /// \param instance_id the joystick instance ID.
  /// \returns the USB product ID of the selected gamepad. If called on an
  /// invalid index, this function returns zero.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadProduct
  /// \sa SDL_GetGamepads
  ///
  /// ```c
  /// extern SDL_DECLSPEC Uint16 SDLCALL SDL_GetGamepadProductForID(SDL_JoystickID instance_id)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadProductForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadProductForID)
  ///
  /// {@category gamepad}
  static int getProductForId(int instanceId) =>
      sdlGetGamepadProductForId(instanceId);

  ///
  /// Get the product version of a gamepad, if available.
  ///
  /// This can be called before any gamepads are opened. If the product version
  /// isn't available this function returns 0.
  ///
  /// \param instance_id the joystick instance ID.
  /// \returns the product version of the selected gamepad. If called on an
  /// invalid index, this function returns zero.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadProductVersion
  /// \sa SDL_GetGamepads
  ///
  /// ```c
  /// extern SDL_DECLSPEC Uint16 SDLCALL SDL_GetGamepadProductVersionForID(SDL_JoystickID instance_id)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadProductVersionForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadProductVersionForID)
  ///
  /// {@category gamepad}
  static int getProductVersionForId(int instanceId) =>
      sdlGetGamepadProductVersionForId(instanceId);

  ///
  /// Get the type of a gamepad.
  ///
  /// This can be called before any gamepads are opened.
  ///
  /// \param instance_id the joystick instance ID.
  /// \returns the gamepad type.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadType
  /// \sa SDL_GetGamepads
  /// \sa SDL_GetRealGamepadTypeForID
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_GamepadType SDLCALL SDL_GetGamepadTypeForID(SDL_JoystickID instance_id)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadTypeForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadTypeForID)
  ///
  /// {@category gamepad}
  static int getTypeForId(int instanceId) => sdlGetGamepadTypeForId(instanceId);

  ///
  /// Get the type of a gamepad, ignoring any mapping override.
  ///
  /// This can be called before any gamepads are opened.
  ///
  /// \param instance_id the joystick instance ID.
  /// \returns the gamepad type.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadTypeForID
  /// \sa SDL_GetGamepads
  /// \sa SDL_GetRealGamepadType
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_GamepadType SDLCALL SDL_GetRealGamepadTypeForID(SDL_JoystickID instance_id)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetRealGamepadTypeForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRealGamepadTypeForID)
  ///
  /// {@category gamepad}
  static int getRealTypeForId(int instanceId) =>
      sdlGetRealGamepadTypeForId(instanceId);

  ///
  /// Get the mapping of a gamepad.
  ///
  /// This can be called before any gamepads are opened.
  ///
  /// \param instance_id the joystick instance ID.
  /// \returns the mapping string. Returns NULL if no mapping is available. This
  /// should be freed with SDL_free() when it is no longer needed.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepads
  /// \sa SDL_GetGamepadMapping
  ///
  /// ```c
  /// extern SDL_DECLSPEC char * SDLCALL SDL_GetGamepadMappingForID(SDL_JoystickID instance_id)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadMappingForID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadMappingForID)
  ///
  /// {@category gamepad}
  static String? getMappingForId(int instanceId) =>
      sdlxGetGamepadMappingForId(instanceId);

  ///
  /// Open a gamepad for use.
  ///
  /// \param instance_id the joystick instance ID.
  /// \returns a gamepad identifier or NULL if an error occurred; call
  /// SDL_GetError() for more information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_CloseGamepad
  /// \sa SDL_IsGamepad
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_Gamepad * SDLCALL SDL_OpenGamepad(SDL_JoystickID instance_id)
  /// ```
  ///
  /// See also:
  /// - [SDL_OpenGamepad - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_OpenGamepad)
  ///
  /// {@category gamepad}
  static Pointer<SdlGamepad> open(int instanceId) => sdlOpenGamepad(instanceId);

  ///
  /// Get the SDL_Gamepad associated with a joystick instance ID, if it has been
  /// opened.
  ///
  /// \param instance_id the joystick instance ID of the gamepad.
  /// \returns an SDL_Gamepad on success or NULL on failure or if it hasn't been
  /// opened yet; call SDL_GetError() for more information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_Gamepad * SDLCALL SDL_GetGamepadFromID(SDL_JoystickID instance_id)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadFromID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadFromID)
  ///
  /// {@category gamepad}
  static Pointer<SdlGamepad> getFromId(int instanceId) =>
      sdlGetGamepadFromId(instanceId);

  ///
  /// Get the SDL_Gamepad associated with a player index.
  ///
  /// \param player_index the player index, which different from the instance ID.
  /// \returns the SDL_Gamepad associated with a player index.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadPlayerIndex
  /// \sa SDL_SetGamepadPlayerIndex
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_Gamepad * SDLCALL SDL_GetGamepadFromPlayerIndex(int player_index)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadFromPlayerIndex - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadFromPlayerIndex)
  ///
  /// {@category gamepad}
  static Pointer<SdlGamepad> getFromPlayerIndex(int playerIndex) =>
      sdlGetGamepadFromPlayerIndex(playerIndex);

  ///
  /// Set the state of gamepad event processing.
  ///
  /// If gamepad events are disabled, you must call SDL_UpdateGamepads() yourself
  /// and check the state of the gamepad when you want gamepad information.
  ///
  /// \param enabled whether to process gamepad events or not.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GamepadEventsEnabled
  /// \sa SDL_UpdateGamepads
  ///
  /// ```c
  /// extern SDL_DECLSPEC void SDLCALL SDL_SetGamepadEventsEnabled(bool enabled)
  /// ```
  ///
  /// See also:
  /// - [SDL_SetGamepadEventsEnabled - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetGamepadEventsEnabled)
  ///
  /// {@category gamepad}
  static void setEventsEnabled(bool enabled) =>
      sdlSetGamepadEventsEnabled(enabled);

  ///
  /// Query the state of gamepad event processing.
  ///
  /// If gamepad events are disabled, you must call SDL_UpdateGamepads() yourself
  /// and check the state of the gamepad when you want gamepad information.
  ///
  /// \returns true if gamepad events are being processed, false otherwise.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_SetGamepadEventsEnabled
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_GamepadEventsEnabled(void)
  /// ```
  ///
  /// See also:
  /// - [SDL_GamepadEventsEnabled - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GamepadEventsEnabled)
  ///
  /// {@category gamepad}
  static bool eventsEnabled() => sdlGamepadEventsEnabled();

  ///
  /// Manually pump gamepad updates if not using the loop.
  ///
  /// This function is called automatically by the event loop if events are
  /// enabled. Under such circumstances, it will not be necessary to call this
  /// function.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC void SDLCALL SDL_UpdateGamepads(void)
  /// ```
  ///
  /// See also:
  /// - [SDL_UpdateGamepads - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_UpdateGamepads)
  ///
  /// {@category gamepad}
  static void updates() => sdlUpdateGamepads();

  ///
  /// Convert a string into SDL_GamepadType enum.
  ///
  /// This function is called internally to translate SDL_Gamepad mapping strings
  /// for the underlying joystick device into the consistent SDL_Gamepad mapping.
  /// You do not normally need to call this function unless you are parsing
  /// SDL_Gamepad mappings in your own code.
  ///
  /// \param str string representing a SDL_GamepadType type.
  /// \returns the SDL_GamepadType enum corresponding to the input string, or
  /// `SDL_GAMEPAD_TYPE_UNKNOWN` if no match was found.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadStringForType
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_GamepadType SDLCALL SDL_GetGamepadTypeFromString(const char *str)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadTypeFromString - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadTypeFromString)
  ///
  /// {@category gamepad}
  static int getTypeFromString(String str) => sdlGetGamepadTypeFromString(str);

  ///
  /// Convert from an SDL_GamepadType enum to a string.
  ///
  /// \param type an enum value for a given SDL_GamepadType.
  /// \returns a string for the given type, or NULL if an invalid type is
  /// specified. The string returned is of the format used by
  /// SDL_Gamepad mapping strings.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadTypeFromString
  ///
  /// ```c
  /// extern SDL_DECLSPEC const char * SDLCALL SDL_GetGamepadStringForType(SDL_GamepadType type)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadStringForType - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadStringForType)
  ///
  /// {@category gamepad}
  static String? getStringForType(int type) => sdlGetGamepadStringForType(type);

  ///
  /// Convert a string into SDL_GamepadAxis enum.
  ///
  /// This function is called internally to translate SDL_Gamepad mapping strings
  /// for the underlying joystick device into the consistent SDL_Gamepad mapping.
  /// You do not normally need to call this function unless you are parsing
  /// SDL_Gamepad mappings in your own code.
  ///
  /// Note specially that "righttrigger" and "lefttrigger" map to
  /// `SDL_GAMEPAD_AXIS_RIGHT_TRIGGER` and `SDL_GAMEPAD_AXIS_LEFT_TRIGGER`,
  /// respectively.
  ///
  /// \param str string representing a SDL_Gamepad axis.
  /// \returns the SDL_GamepadAxis enum corresponding to the input string, or
  /// `SDL_GAMEPAD_AXIS_INVALID` if no match was found.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadStringForAxis
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_GamepadAxis SDLCALL SDL_GetGamepadAxisFromString(const char *str)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadAxisFromString - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadAxisFromString)
  ///
  /// {@category gamepad}
  static int getAxisFromString(String? str) => sdlGetGamepadAxisFromString(str);

  ///
  /// Convert from an SDL_GamepadAxis enum to a string.
  ///
  /// \param axis an enum value for a given SDL_GamepadAxis.
  /// \returns a string for the given axis, or NULL if an invalid axis is
  /// specified. The string returned is of the format used by
  /// SDL_Gamepad mapping strings.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadAxisFromString
  ///
  /// ```c
  /// extern SDL_DECLSPEC const char * SDLCALL SDL_GetGamepadStringForAxis(SDL_GamepadAxis axis)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadStringForAxis - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadStringForAxis)
  ///
  /// {@category gamepad}
  static String? getStringForAxis(int axis) => sdlGetGamepadStringForAxis(axis);

  ///
  /// Convert a string into an SDL_GamepadButton enum.
  ///
  /// This function is called internally to translate SDL_Gamepad mapping strings
  /// for the underlying joystick device into the consistent SDL_Gamepad mapping.
  /// You do not normally need to call this function unless you are parsing
  /// SDL_Gamepad mappings in your own code.
  ///
  /// \param str string representing a SDL_Gamepad button.
  /// \returns the SDL_GamepadButton enum corresponding to the input string, or
  /// `SDL_GAMEPAD_BUTTON_INVALID` if no match was found.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadStringForButton
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_GamepadButton SDLCALL SDL_GetGamepadButtonFromString(const char *str)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadButtonFromString - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadButtonFromString)
  ///
  /// {@category gamepad}
  static int getButtonFromString(String str) =>
      sdlGetGamepadButtonFromString(str);

  ///
  /// Convert from an SDL_GamepadButton enum to a string.
  ///
  /// \param button an enum value for a given SDL_GamepadButton.
  /// \returns a string for the given button, or NULL if an invalid button is
  /// specified. The string returned is of the format used by
  /// SDL_Gamepad mapping strings.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadButtonFromString
  ///
  /// ```c
  /// extern SDL_DECLSPEC const char * SDLCALL SDL_GetGamepadStringForButton(SDL_GamepadButton button)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadStringForButton - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadStringForButton)
  ///
  /// {@category gamepad}
  static String? getStringForButton(int button) =>
      sdlGetGamepadStringForButton(button);

  ///
  /// Get the label of a button on a gamepad.
  ///
  /// \param type the type of gamepad to check.
  /// \param button a button index (one of the SDL_GamepadButton values).
  /// \returns the SDL_GamepadButtonLabel enum corresponding to the button label.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadButtonLabel
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_GamepadButtonLabel SDLCALL SDL_GetGamepadButtonLabelForType(SDL_GamepadType type, SDL_GamepadButton button)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadButtonLabelForType - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadButtonLabelForType)
  ///
  /// {@category gamepad}
  static int getButtonLabelForType(int type, int button) =>
      sdlGetGamepadButtonLabelForType(type, button);
}

extension SdlGamepadPointerEx on Pointer<SdlGamepad> {
  // lib_sdl_gamepad.dart

  ///
  /// Get the current mapping of a gamepad.
  ///
  /// Details about mappings are discussed with SDL_AddGamepadMapping().
  ///
  /// \param gamepad the gamepad you want to get the current mapping for.
  /// \returns a string that has the gamepad's mapping or NULL if no mapping is
  /// available; call SDL_GetError() for more information. This should
  /// be freed with SDL_free() when it is no longer needed.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_AddGamepadMapping
  /// \sa SDL_GetGamepadMappingForID
  /// \sa SDL_GetGamepadMappingForGUID
  /// \sa SDL_SetGamepadMapping
  ///
  /// ```c
  /// extern SDL_DECLSPEC char * SDLCALL SDL_GetGamepadMapping(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadMapping - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadMapping)
  ///
  /// {@category gamepad}
  String? getMapping() => sdlxGetGamepadMapping(this);

  ///
  /// Get the properties associated with an opened gamepad.
  ///
  /// These properties are shared with the underlying joystick object.
  ///
  /// The following read-only properties are provided by SDL:
  ///
  /// - `SDL_PROP_GAMEPAD_CONTAINER_ID_STRING`: a string identifying the
  /// container for this gamepad, if available. This can be compared with
  /// SDL_PROP_AUDIO_DEVICE_CONTAINER_ID_STRING to find associated audio
  /// devices. (since SDL 3.6.0)
  /// - `SDL_PROP_GAMEPAD_CAP_MONO_LED_BOOLEAN`: true if this gamepad has an LED
  /// that has adjustable brightness
  /// - `SDL_PROP_GAMEPAD_CAP_RGB_LED_BOOLEAN`: true if this gamepad has an LED
  /// that has adjustable color
  /// - `SDL_PROP_GAMEPAD_CAP_PLAYER_LED_BOOLEAN`: true if this gamepad has a
  /// player LED
  /// - `SDL_PROP_GAMEPAD_CAP_RUMBLE_BOOLEAN`: true if this gamepad has
  /// left/right rumble
  /// - `SDL_PROP_GAMEPAD_CAP_TRIGGER_RUMBLE_BOOLEAN`: true if this gamepad has
  /// simple trigger rumble
  /// - `SDL_PROP_GAMEPAD_SYSTEM_GUIDE_BUTTON_BOOLEAN`: true if the system can
  /// use the guide button on this gamepad, for example to open the Xbox Game
  /// Bar on Windows or launch Apple Games on macOS. While the system uses it,
  /// SDL doesn't report guide button presses. (since SDL 3.6.0)
  ///
  /// \param gamepad a gamepad identifier previously returned by
  /// SDL_OpenGamepad().
  /// \returns a valid property ID on success or 0 on failure; call
  /// SDL_GetError() for more information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_PropertiesID SDLCALL SDL_GetGamepadProperties(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadProperties - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadProperties)
  ///
  /// {@category gamepad}
  int getProperties() => sdlGetGamepadProperties(this);

  ///
  /// Get the instance ID of an opened gamepad.
  ///
  /// \param gamepad a gamepad identifier previously returned by
  /// SDL_OpenGamepad().
  /// \returns the instance ID of the specified gamepad on success or 0 on
  /// failure; call SDL_GetError() for more information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_JoystickID SDLCALL SDL_GetGamepadID(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadID - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadID)
  ///
  /// {@category gamepad}
  int getId() => sdlGetGamepadId(this);

  ///
  /// Get the implementation-dependent name for an opened gamepad.
  ///
  /// \param gamepad a gamepad identifier previously returned by
  /// SDL_OpenGamepad().
  /// \returns the implementation dependent name for the gamepad, or NULL if
  /// there is no name or the identifier passed is invalid.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadNameForID
  ///
  /// ```c
  /// extern SDL_DECLSPEC const char * SDLCALL SDL_GetGamepadName(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadName - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadName)
  ///
  /// {@category gamepad}
  String? getName() => sdlGetGamepadName(this);

  ///
  /// Get the implementation-dependent path for an opened gamepad.
  ///
  /// \param gamepad a gamepad identifier previously returned by
  /// SDL_OpenGamepad().
  /// \returns the implementation dependent path for the gamepad, or NULL if
  /// there is no path or the identifier passed is invalid.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadPathForID
  ///
  /// ```c
  /// extern SDL_DECLSPEC const char * SDLCALL SDL_GetGamepadPath(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadPath - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadPath)
  ///
  /// {@category gamepad}
  String? getPath() => sdlGetGamepadPath(this);

  ///
  /// Get the type of an opened gamepad.
  ///
  /// \param gamepad the gamepad object to query.
  /// \returns the gamepad type, or SDL_GAMEPAD_TYPE_UNKNOWN if it's not
  /// available.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadTypeForID
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_GamepadType SDLCALL SDL_GetGamepadType(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadType - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadType)
  ///
  /// {@category gamepad}
  int getType() => sdlGetGamepadType(this);

  ///
  /// Get the type of an opened gamepad, ignoring any mapping override.
  ///
  /// \param gamepad the gamepad object to query.
  /// \returns the gamepad type, or SDL_GAMEPAD_TYPE_UNKNOWN if it's not
  /// available.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetRealGamepadTypeForID
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_GamepadType SDLCALL SDL_GetRealGamepadType(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetRealGamepadType - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetRealGamepadType)
  ///
  /// {@category gamepad}
  int getRealType() => sdlGetRealGamepadType(this);

  ///
  /// Get the player index of an opened gamepad.
  ///
  /// For XInput gamepads this returns the XInput user index.
  ///
  /// \param gamepad the gamepad object to query.
  /// \returns the player index for gamepad, or -1 if it's not available.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_SetGamepadPlayerIndex
  ///
  /// ```c
  /// extern SDL_DECLSPEC int SDLCALL SDL_GetGamepadPlayerIndex(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadPlayerIndex - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadPlayerIndex)
  ///
  /// {@category gamepad}
  int getPlayerIndex() => sdlGetGamepadPlayerIndex(this);

  ///
  /// Set the player index of an opened gamepad.
  ///
  /// \param gamepad the gamepad object to adjust.
  /// \param player_index player index to assign to this gamepad, or -1 to clear
  /// the player index and turn off player LEDs.
  /// \returns true on success or false on failure; call SDL_GetError() for more
  /// information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadPlayerIndex
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_SetGamepadPlayerIndex(SDL_Gamepad *gamepad, int player_index)
  /// ```
  ///
  /// See also:
  /// - [SDL_SetGamepadPlayerIndex - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetGamepadPlayerIndex)
  ///
  /// {@category gamepad}
  bool setPlayerIndex(int playerIndex) =>
      sdlSetGamepadPlayerIndex(this, playerIndex);

  ///
  /// Get the USB vendor ID of an opened gamepad, if available.
  ///
  /// If the vendor ID isn't available this function returns 0.
  ///
  /// \param gamepad the gamepad object to query.
  /// \returns the USB vendor ID, or zero if unavailable.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadVendorForID
  ///
  /// ```c
  /// extern SDL_DECLSPEC Uint16 SDLCALL SDL_GetGamepadVendor(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadVendor - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadVendor)
  ///
  /// {@category gamepad}
  int getVendor() => sdlGetGamepadVendor(this);

  ///
  /// Get the USB product ID of an opened gamepad, if available.
  ///
  /// If the product ID isn't available this function returns 0.
  ///
  /// \param gamepad the gamepad object to query.
  /// \returns the USB product ID, or zero if unavailable.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadProductForID
  ///
  /// ```c
  /// extern SDL_DECLSPEC Uint16 SDLCALL SDL_GetGamepadProduct(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadProduct - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadProduct)
  ///
  /// {@category gamepad}
  int getProduct() => sdlGetGamepadProduct(this);

  ///
  /// Get the product version of an opened gamepad, if available.
  ///
  /// If the product version isn't available this function returns 0.
  ///
  /// \param gamepad the gamepad object to query.
  /// \returns the USB product version, or zero if unavailable.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadProductVersionForID
  ///
  /// ```c
  /// extern SDL_DECLSPEC Uint16 SDLCALL SDL_GetGamepadProductVersion(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadProductVersion - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadProductVersion)
  ///
  /// {@category gamepad}
  int getProductVersion() => sdlGetGamepadProductVersion(this);

  ///
  /// Get the firmware version of an opened gamepad, if available.
  ///
  /// If the firmware version isn't available this function returns 0.
  ///
  /// \param gamepad the gamepad object to query.
  /// \returns the gamepad firmware version, or zero if unavailable.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC Uint16 SDLCALL SDL_GetGamepadFirmwareVersion(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadFirmwareVersion - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadFirmwareVersion)
  ///
  /// {@category gamepad}
  int getFirmwareVersion() => sdlGetGamepadFirmwareVersion(this);

  ///
  /// Get the serial number of an opened gamepad, if available.
  ///
  /// Returns the serial number of the gamepad, or NULL if it is not available.
  ///
  /// \param gamepad the gamepad object to query.
  /// \returns the serial number, or NULL if unavailable.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC const char * SDLCALL SDL_GetGamepadSerial(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadSerial - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadSerial)
  ///
  /// {@category gamepad}
  String? getSerial() => sdlGetGamepadSerial(this);

  ///
  /// Get the Steam Input handle of an opened gamepad, if available.
  ///
  /// Returns an InputHandle_t for the gamepad that can be used with Steam Input
  /// API: https://partner.steamgames.com/doc/api/ISteamInput
  ///
  /// \param gamepad the gamepad object to query.
  /// \returns the gamepad handle, or 0 if unavailable.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC Uint64 SDLCALL SDL_GetGamepadSteamHandle(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadSteamHandle - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadSteamHandle)
  ///
  /// {@category gamepad}
  int getSteamHandle() => sdlGetGamepadSteamHandle(this);

  ///
  /// Get the connection state of a gamepad.
  ///
  /// \param gamepad the gamepad object to query.
  /// \returns the connection state on success or
  /// `SDL_JOYSTICK_CONNECTION_INVALID` on failure; call SDL_GetError()
  /// for more information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_JoystickConnectionState SDLCALL SDL_GetGamepadConnectionState(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadConnectionState - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadConnectionState)
  ///
  /// {@category gamepad}
  int getConnectionState() => sdlGetGamepadConnectionState(this);

  ///
  /// Get the battery state of a gamepad.
  ///
  /// You should never take a battery status as absolute truth. Batteries
  /// (especially failing batteries) are delicate hardware, and the values
  /// reported here are best estimates based on what that hardware reports. It's
  /// not uncommon for older batteries to lose stored power much faster than it
  /// reports, or completely drain when reporting it has 20 percent left, etc.
  ///
  /// \param gamepad the gamepad object to query.
  /// \param percent a pointer filled in with the percentage of battery life
  /// left, between 0 and 100, or NULL to ignore. This will be
  /// filled in with -1 we can't determine a value or there is no
  /// battery.
  /// \returns the current battery state.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_PowerState SDLCALL SDL_GetGamepadPowerInfo(SDL_Gamepad *gamepad, int *percent)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadPowerInfo - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadPowerInfo)
  ///
  /// {@category gamepad}
  ({int percent, int state}) getPowerInfo() => sdlxGetGamepadPowerInfo(this);

  ///
  /// Check if a gamepad has been opened and is currently connected.
  ///
  /// \param gamepad a gamepad identifier previously returned by
  /// SDL_OpenGamepad().
  /// \returns true if the gamepad has been opened and is currently connected, or
  /// false if not.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_GamepadConnected(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GamepadConnected - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GamepadConnected)
  ///
  /// {@category gamepad}
  bool connected() => sdlGamepadConnected(this);

  ///
  /// Get the underlying joystick from a gamepad.
  ///
  /// This function will give you a SDL_Joystick object, which allows you to use
  /// the SDL_Joystick functions with a SDL_Gamepad object. This would be useful
  /// for getting a joystick's position at any given time, even if it hasn't
  /// moved (moving it would produce an event, which would have the axis' value).
  ///
  /// The pointer returned is owned by the SDL_Gamepad. You should not call
  /// SDL_CloseJoystick() on it, for example, since doing so will likely cause
  /// SDL to crash.
  ///
  /// \param gamepad the gamepad object that you want to get a joystick from.
  /// \returns an SDL_Joystick object, or NULL on failure; call SDL_GetError()
  /// for more information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_Joystick * SDLCALL SDL_GetGamepadJoystick(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadJoystick - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadJoystick)
  ///
  /// {@category gamepad}
  Pointer<SdlJoystick> getJoystick() => sdlGetGamepadJoystick(this);

  ///
  /// Get the SDL joystick layer bindings for a gamepad.
  ///
  /// \param gamepad a gamepad.
  /// \param count a pointer filled in with the number of bindings returned.
  /// \returns a NULL terminated array of pointers to bindings or NULL on
  /// failure; call SDL_GetError() for more information. This is a
  /// single allocation that should be freed with SDL_free() when it is
  /// no longer needed.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_GamepadBinding ** SDLCALL SDL_GetGamepadBindings(SDL_Gamepad *gamepad, int *count)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadBindings - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadBindings)
  ///
  /// {@category gamepad}
  List<SdlxGamepadBinding> getBindings() => sdlxGetGamepadBindings(this);

  ///
  /// Query whether a gamepad has a given axis.
  ///
  /// This merely reports whether the gamepad's mapping defined this axis, as
  /// that is all the information SDL has about the physical device.
  ///
  /// \param gamepad a gamepad.
  /// \param axis an axis enum value (an SDL_GamepadAxis value).
  /// \returns true if the gamepad has this axis, false otherwise.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GamepadHasButton
  /// \sa SDL_GetGamepadAxis
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_GamepadHasAxis(SDL_Gamepad *gamepad, SDL_GamepadAxis axis)
  /// ```
  ///
  /// See also:
  /// - [SDL_GamepadHasAxis - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GamepadHasAxis)
  ///
  /// {@category gamepad}
  bool hasAxis(int axis) => sdlGamepadHasAxis(this, axis);

  ///
  /// Get the current state of an axis control on a gamepad.
  ///
  /// The axis indices start at index 0.
  ///
  /// For thumbsticks, the state is a value ranging from -32768 (up/left) to
  /// 32767 (down/right).
  ///
  /// Triggers range from 0 when released to 32767 when fully pressed, and never
  /// return a negative value. Note that this differs from the value reported by
  /// the lower-level SDL_GetJoystickAxis(), which normally uses the full range.
  ///
  /// Note that for invalid gamepads or axes, this will return 0. Zero is also a
  /// valid value in normal operation; usually it means a centered axis.
  ///
  /// \param gamepad a gamepad.
  /// \param axis an axis index (one of the SDL_GamepadAxis values).
  /// \returns axis state.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GamepadHasAxis
  /// \sa SDL_GetGamepadButton
  ///
  /// ```c
  /// extern SDL_DECLSPEC Sint16 SDLCALL SDL_GetGamepadAxis(SDL_Gamepad *gamepad, SDL_GamepadAxis axis)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadAxis - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadAxis)
  ///
  /// {@category gamepad}
  int getAxis(int axis) => sdlGetGamepadAxis(this, axis);

  ///
  /// Query whether a gamepad has a given button.
  ///
  /// This merely reports whether the gamepad's mapping defined this button, as
  /// that is all the information SDL has about the physical device.
  ///
  /// \param gamepad a gamepad.
  /// \param button a button enum value (an SDL_GamepadButton value).
  /// \returns true if the gamepad has this button, false otherwise.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GamepadHasAxis
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_GamepadHasButton(SDL_Gamepad *gamepad, SDL_GamepadButton button)
  /// ```
  ///
  /// See also:
  /// - [SDL_GamepadHasButton - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GamepadHasButton)
  ///
  /// {@category gamepad}
  bool hasButton(int button) => sdlGamepadHasButton(this, button);

  ///
  /// Get the current state of a button on a gamepad.
  ///
  /// \param gamepad a gamepad.
  /// \param button a button index (one of the SDL_GamepadButton values).
  /// \returns true if the button is pressed, false otherwise.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GamepadHasButton
  /// \sa SDL_GetGamepadAxis
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_GetGamepadButton(SDL_Gamepad *gamepad, SDL_GamepadButton button)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadButton - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadButton)
  ///
  /// {@category gamepad}
  bool getButton(int button) => sdlGetGamepadButton(this, button);

  ///
  /// Get the label of a button on a gamepad.
  ///
  /// \param gamepad a gamepad.
  /// \param button a button index (one of the SDL_GamepadButton values).
  /// \returns the SDL_GamepadButtonLabel enum corresponding to the button label.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadButtonLabelForType
  ///
  /// ```c
  /// extern SDL_DECLSPEC SDL_GamepadButtonLabel SDLCALL SDL_GetGamepadButtonLabel(SDL_Gamepad *gamepad, SDL_GamepadButton button)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadButtonLabel - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadButtonLabel)
  ///
  /// {@category gamepad}
  int getButtonLabel(int button) => sdlGetGamepadButtonLabel(this, button);

  ///
  /// Get the number of touchpads on a gamepad.
  ///
  /// \param gamepad a gamepad.
  /// \returns number of touchpads.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetNumGamepadTouchpadFingers
  ///
  /// ```c
  /// extern SDL_DECLSPEC int SDLCALL SDL_GetNumGamepadTouchpads(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetNumGamepadTouchpads - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetNumGamepadTouchpads)
  ///
  /// {@category gamepad}
  int getNumTouchpads() => sdlGetNumGamepadTouchpads(this);

  ///
  /// Get the number of supported simultaneous fingers on a touchpad on a game
  /// gamepad.
  ///
  /// \param gamepad a gamepad.
  /// \param touchpad a touchpad.
  /// \returns number of supported simultaneous fingers.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadTouchpadFinger
  /// \sa SDL_GetNumGamepadTouchpads
  ///
  /// ```c
  /// extern SDL_DECLSPEC int SDLCALL SDL_GetNumGamepadTouchpadFingers(SDL_Gamepad *gamepad, int touchpad)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetNumGamepadTouchpadFingers - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetNumGamepadTouchpadFingers)
  ///
  /// {@category gamepad}
  int getNumTouchpadFingers(int touchpad) =>
      sdlGetNumGamepadTouchpadFingers(this, touchpad);

  ///
  /// Get the current state of a finger on a touchpad on a gamepad.
  ///
  /// \param gamepad a gamepad.
  /// \param touchpad a touchpad.
  /// \param finger a finger.
  /// \param down a pointer filled with true if the finger is down, false
  /// otherwise, may be NULL.
  /// \param x a pointer filled with the x position, normalized 0 to 1, with the
  /// origin in the upper left, may be NULL.
  /// \param y a pointer filled with the y position, normalized 0 to 1, with the
  /// origin in the upper left, may be NULL.
  /// \param pressure a pointer filled with pressure value, may be NULL.
  /// \returns true on success or false on failure; call SDL_GetError() for more
  /// information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetNumGamepadTouchpadFingers
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_GetGamepadTouchpadFinger(SDL_Gamepad *gamepad, int touchpad, int finger, bool *down, float *x, float *y, float *pressure)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadTouchpadFinger - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadTouchpadFinger)
  ///
  /// {@category gamepad}
  ({bool down, double x, double y, double pressure})? getTouchpadFinger(
    int touchpad,
    int finger,
  ) => sdlxGetGamepadTouchpadFinger(this, touchpad, finger);

  ///
  /// Return whether a gamepad has a particular sensor.
  ///
  /// Sensors are disabled by default and SDL_SetGamepadSensorEnabled() is used
  /// to enable them.
  ///
  /// \param gamepad the gamepad to query.
  /// \param type the type of sensor to query.
  /// \returns true if the sensor exists, false otherwise.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadSensorData
  /// \sa SDL_GetGamepadSensorDataRate
  /// \sa SDL_SetGamepadSensorEnabled
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_GamepadHasSensor(SDL_Gamepad *gamepad, SDL_SensorType type)
  /// ```
  ///
  /// See also:
  /// - [SDL_GamepadHasSensor - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GamepadHasSensor)
  ///
  /// {@category gamepad}
  bool hasSensor(int type) => sdlGamepadHasSensor(this, type);

  ///
  /// Set whether data reporting for a gamepad sensor is enabled.
  ///
  /// Sensors are disabled by default and this function is used to enable them.
  ///
  /// \param gamepad the gamepad to update.
  /// \param type the type of sensor to enable/disable.
  /// \param enabled whether data reporting should be enabled.
  /// \returns true on success or false on failure; call SDL_GetError() for more
  /// information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GamepadHasSensor
  /// \sa SDL_GamepadSensorEnabled
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_SetGamepadSensorEnabled(SDL_Gamepad *gamepad, SDL_SensorType type, bool enabled)
  /// ```
  ///
  /// See also:
  /// - [SDL_SetGamepadSensorEnabled - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetGamepadSensorEnabled)
  ///
  /// {@category gamepad}
  bool setSensorEnabled(int type, bool enabled) =>
      sdlSetGamepadSensorEnabled(this, type, enabled);

  ///
  /// Query whether sensor data reporting is enabled for a gamepad.
  ///
  /// \param gamepad the gamepad to query.
  /// \param type the type of sensor to query.
  /// \returns true if the sensor is enabled, false otherwise.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_SetGamepadSensorEnabled
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_GamepadSensorEnabled(SDL_Gamepad *gamepad, SDL_SensorType type)
  /// ```
  ///
  /// See also:
  /// - [SDL_GamepadSensorEnabled - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GamepadSensorEnabled)
  ///
  /// {@category gamepad}
  bool sensorEnabled(int type) => sdlGamepadSensorEnabled(this, type);

  ///
  /// Get the data rate (number of events per second) of a gamepad sensor.
  ///
  /// \param gamepad the gamepad to query.
  /// \param type the type of sensor to query.
  /// \returns the data rate, or 0.0f if the data rate is not available.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC float SDLCALL SDL_GetGamepadSensorDataRate(SDL_Gamepad *gamepad, SDL_SensorType type)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadSensorDataRate - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadSensorDataRate)
  ///
  /// {@category gamepad}
  double getSensorDataRate(int type) => sdlGetGamepadSensorDataRate(this, type);

  ///
  /// Get the current state of a gamepad sensor.
  ///
  /// The number of values and interpretation of the data is sensor dependent.
  /// See the remarks in SDL_SensorType for details for each type of sensor.
  ///
  /// \param gamepad the gamepad to query.
  /// \param type the type of sensor to query.
  /// \param data a pointer filled with the current sensor state.
  /// \param num_values the number of values to write to data.
  /// \returns true on success or false on failure; call SDL_GetError() for more
  /// information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_GetGamepadSensorData(SDL_Gamepad *gamepad, SDL_SensorType type, float *data, int num_values)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadSensorData - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadSensorData)
  ///
  /// {@category gamepad}
  bool getSensorData(int type, SdlxSensorData data, {int numValues = 3}) =>
      sdlxGetGamepadSensorData(this, type, data, numValues: numValues);

  ///
  /// Start a rumble effect on a gamepad.
  ///
  /// Each call to this function cancels any previous rumble effect, and calling
  /// it with 0 intensity stops any rumbling.
  ///
  /// This function requires you to process SDL events or call
  /// SDL_UpdateJoysticks() to update rumble state.
  ///
  /// \param gamepad the gamepad to vibrate.
  /// \param low_frequency_rumble the intensity of the low frequency (left)
  /// rumble motor, from 0 to 0xFFFF.
  /// \param high_frequency_rumble the intensity of the high frequency (right)
  /// rumble motor, from 0 to 0xFFFF.
  /// \param duration_ms the duration of the rumble effect, in milliseconds.
  /// \returns true on success or false on failure; call SDL_GetError() for more
  /// information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_RumbleGamepad(SDL_Gamepad *gamepad, Uint16 low_frequency_rumble, Uint16 high_frequency_rumble, Uint32 duration_ms)
  /// ```
  ///
  /// See also:
  /// - [SDL_RumbleGamepad - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RumbleGamepad)
  ///
  /// {@category gamepad}
  bool rumble(
    int lowFrequencyRumble,
    int highFrequencyRumble,
    int durationMs,
  ) => sdlRumbleGamepad(
    this,
    lowFrequencyRumble,
    highFrequencyRumble,
    durationMs,
  );

  ///
  /// Start a rumble effect in the gamepad's triggers.
  ///
  /// Each call to this function cancels any previous trigger rumble effect, and
  /// calling it with 0 intensity stops any rumbling.
  ///
  /// Note that this is rumbling of the _triggers_ and not the gamepad as a
  /// whole. This is currently only supported on Xbox One gamepads. If you want
  /// the (more common) whole-gamepad rumble, use SDL_RumbleGamepad() instead.
  ///
  /// This function requires you to process SDL events or call
  /// SDL_UpdateJoysticks() to update rumble state.
  ///
  /// \param gamepad the gamepad to vibrate.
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
  /// \sa SDL_RumbleGamepad
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_RumbleGamepadTriggers(SDL_Gamepad *gamepad, Uint16 left_rumble, Uint16 right_rumble, Uint32 duration_ms)
  /// ```
  ///
  /// See also:
  /// - [SDL_RumbleGamepadTriggers - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_RumbleGamepadTriggers)
  ///
  /// {@category gamepad}
  bool rumbleTriggers(int leftRumble, int rightRumble, int durationMs) =>
      sdlRumbleGamepadTriggers(this, leftRumble, rightRumble, durationMs);

  ///
  /// Update a gamepad's LED color.
  ///
  /// An example of a joystick LED is the light on the back of a PlayStation 4's
  /// DualShock 4 controller.
  ///
  /// For gamepads with a single color LED, the maximum of the RGB values will be
  /// used as the LED brightness.
  ///
  /// \param gamepad the gamepad to update.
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
  /// extern SDL_DECLSPEC bool SDLCALL SDL_SetGamepadLED(SDL_Gamepad *gamepad, Uint8 red, Uint8 green, Uint8 blue)
  /// ```
  ///
  /// See also:
  /// - [SDL_SetGamepadLED - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetGamepadLED)
  ///
  /// {@category gamepad}
  bool setLed(int red, int green, int blue) =>
      sdlSetGamepadLed(this, red, green, blue);

  ///
  /// Send a gamepad specific effect packet.
  ///
  /// \param gamepad the gamepad to affect.
  /// \param data the data to send to the gamepad.
  /// \param size the size of the data to send to the gamepad.
  /// \returns true on success or false on failure; call SDL_GetError() for more
  /// information.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// ```c
  /// extern SDL_DECLSPEC bool SDLCALL SDL_SendGamepadEffect(SDL_Gamepad *gamepad, const void *data, int size)
  /// ```
  ///
  /// See also:
  /// - [SDL_SendGamepadEffect - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SendGamepadEffect)
  ///
  /// {@category gamepad}
  bool sendEffect(Pointer<Void> data, int size) =>
      sdlSendGamepadEffect(this, data, size);

  ///
  /// Close a gamepad previously opened with SDL_OpenGamepad().
  ///
  /// \param gamepad a gamepad identifier previously returned by
  /// SDL_OpenGamepad().
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_OpenGamepad
  ///
  /// ```c
  /// extern SDL_DECLSPEC void SDLCALL SDL_CloseGamepad(SDL_Gamepad *gamepad)
  /// ```
  ///
  /// See also:
  /// - [SDL_CloseGamepad - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CloseGamepad)
  ///
  /// {@category gamepad}
  void close() {
    sdlCloseGamepad(this);
  }

  ///
  /// Return the sfSymbolsName for a given button on a gamepad on Apple
  /// platforms.
  ///
  /// \param gamepad the gamepad to query.
  /// \param button a button on the gamepad.
  /// \returns the sfSymbolsName or NULL if the name can't be found.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadAppleSFSymbolsNameForAxis
  ///
  /// ```c
  /// extern SDL_DECLSPEC const char * SDLCALL SDL_GetGamepadAppleSFSymbolsNameForButton(SDL_Gamepad *gamepad, SDL_GamepadButton button)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadAppleSFSymbolsNameForButton - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadAppleSFSymbolsNameForButton)
  ///
  /// {@category gamepad}
  String? getAppleSfSymbolsNameForButton(int button) =>
      sdlGetGamepadAppleSfSymbolsNameForButton(this, button);

  ///
  /// Return the sfSymbolsName for a given axis on a gamepad on Apple platforms.
  ///
  /// \param gamepad the gamepad to query.
  /// \param axis an axis on the gamepad.
  /// \returns the sfSymbolsName or NULL if the name can't be found.
  ///
  /// \threadsafety It is safe to call this function from any thread.
  ///
  /// \since This function is available since SDL 3.2.0.
  ///
  /// \sa SDL_GetGamepadAppleSFSymbolsNameForButton
  ///
  /// ```c
  /// extern SDL_DECLSPEC const char * SDLCALL SDL_GetGamepadAppleSFSymbolsNameForAxis(SDL_Gamepad *gamepad, SDL_GamepadAxis axis)
  /// ```
  ///
  /// See also:
  /// - [SDL_GetGamepadAppleSFSymbolsNameForAxis - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetGamepadAppleSFSymbolsNameForAxis)
  ///
  /// {@category gamepad}
  String? getAppleSfSymbolsNameForAxis(int axis) =>
      sdlGetGamepadAppleSfSymbolsNameForAxis(this, axis);
}
