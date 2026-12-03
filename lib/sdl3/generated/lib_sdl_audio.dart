// THIS FILE IS GENERATED AUTOMATICALLY AND SHOULD NOT BE EDITED DIRECTLY.
part of '../sdl_audio.dart';

///
/// Use this function to get the number of built-in audio drivers.
///
/// This function returns a hardcoded number. This never returns a negative
/// value; if there are no drivers compiled into this build of SDL, this
/// function returns zero. The presence of a driver in this list does not mean
/// it will function, it just means SDL is capable of interacting with that
/// interface. For example, a build of SDL might have esound support, but if
/// there's no esound server available, SDL's esound driver would fail if used.
///
/// By default, SDL tries all drivers, in its preferred order, until one is
/// found to be usable.
///
/// \returns the number of built-in audio drivers.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetAudioDriver
///
/// ```c
/// extern SDL_DECLSPEC int SDLCALL SDL_GetNumAudioDrivers(void)
/// ```
///
/// See also:
/// - [SDL_GetNumAudioDrivers - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetNumAudioDrivers)
///
/// {@category audio}
int sdlGetNumAudioDrivers() {
  final sdlGetNumAudioDriversLookupFunction = _libSdl
      .lookupFunction<Int32 Function(), int Function()>(
        'SDL_GetNumAudioDrivers',
      );
  return sdlGetNumAudioDriversLookupFunction();
}

///
/// Use this function to get the name of a built in audio driver.
///
/// The list of audio drivers is given in the order that they are normally
/// initialized by default; the drivers that seem more reasonable to choose
/// first (as far as the SDL developers believe) are earlier in the list.
///
/// The names of drivers are all simple, low-ASCII identifiers, like "alsa",
/// "coreaudio" or "wasapi". These never have Unicode characters, and are not
/// meant to be proper names.
///
/// \param index the index of the audio driver; the value ranges from 0 to
/// SDL_GetNumAudioDrivers() - 1.
/// \returns the name of the audio driver at the requested index, or NULL if an
/// invalid index was specified.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetNumAudioDrivers
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetAudioDriver(int index)
/// ```
///
/// See also:
/// - [SDL_GetAudioDriver - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioDriver)
///
/// {@category audio}
String? sdlGetAudioDriver(int index) {
  final sdlGetAudioDriverLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(Int32 index),
        Pointer<ffi.Utf8> Function(int index)
      >('SDL_GetAudioDriver');
  final result = sdlGetAudioDriverLookupFunction(index);
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Get the name of the current audio driver.
///
/// The names of drivers are all simple, low-ASCII identifiers, like "alsa",
/// "coreaudio" or "wasapi". These never have Unicode characters, and are not
/// meant to be proper names.
///
/// \returns the name of the current audio driver or NULL if no driver has been
/// initialized.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetCurrentAudioDriver(void)
/// ```
///
/// See also:
/// - [SDL_GetCurrentAudioDriver - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetCurrentAudioDriver)
///
/// {@category audio}
String? sdlGetCurrentAudioDriver() {
  final sdlGetCurrentAudioDriverLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(),
        Pointer<ffi.Utf8> Function()
      >('SDL_GetCurrentAudioDriver');
  final result = sdlGetCurrentAudioDriverLookupFunction();
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Get a list of currently-connected audio playback devices.
///
/// This returns of list of available devices that play sound, perhaps to
/// speakers or headphones ("playback" devices). If you want devices that
/// record audio, like a microphone ("recording" devices), use
/// SDL_GetAudioRecordingDevices() instead.
///
/// This only returns a list of physical devices; it will not have any device
/// IDs returned by SDL_OpenAudioDevice().
///
/// If this function returns NULL, to signify an error, `*count` will be set to
/// zero.
///
/// \param count a pointer filled in with the number of devices returned, may
/// be NULL.
/// \returns a 0 terminated array of device instance IDs or NULL on error; call
/// SDL_GetError() for more information. This should be freed with
/// SDL_free() when it is no longer needed.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_OpenAudioDevice
/// \sa SDL_GetAudioRecordingDevices
///
/// ```c
/// extern SDL_DECLSPEC SDL_AudioDeviceID * SDLCALL SDL_GetAudioPlaybackDevices(int *count)
/// ```
///
/// See also:
/// - [SDL_GetAudioPlaybackDevices - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioPlaybackDevices)
///
/// {@category audio}
Pointer<Uint32> sdlGetAudioPlaybackDevices(Pointer<Int32> count) {
  final sdlGetAudioPlaybackDevicesLookupFunction = _libSdl
      .lookupFunction<
        Pointer<Uint32> Function(Pointer<Int32> count),
        Pointer<Uint32> Function(Pointer<Int32> count)
      >('SDL_GetAudioPlaybackDevices');
  return sdlGetAudioPlaybackDevicesLookupFunction(count);
}

///
/// Get a list of currently-connected audio recording devices.
///
/// This returns of list of available devices that record audio, like a
/// microphone ("recording" devices). If you want devices that play sound,
/// perhaps to speakers or headphones ("playback" devices), use
/// SDL_GetAudioPlaybackDevices() instead.
///
/// This only returns a list of physical devices; it will not have any device
/// IDs returned by SDL_OpenAudioDevice().
///
/// If this function returns NULL, to signify an error, `*count` will be set to
/// zero.
///
/// \param count a pointer filled in with the number of devices returned, may
/// be NULL.
/// \returns a 0 terminated array of device instance IDs, or NULL on failure;
/// call SDL_GetError() for more information. This should be freed
/// with SDL_free() when it is no longer needed.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_OpenAudioDevice
/// \sa SDL_GetAudioPlaybackDevices
///
/// ```c
/// extern SDL_DECLSPEC SDL_AudioDeviceID * SDLCALL SDL_GetAudioRecordingDevices(int *count)
/// ```
///
/// See also:
/// - [SDL_GetAudioRecordingDevices - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioRecordingDevices)
///
/// {@category audio}
Pointer<Uint32> sdlGetAudioRecordingDevices(Pointer<Int32> count) {
  final sdlGetAudioRecordingDevicesLookupFunction = _libSdl
      .lookupFunction<
        Pointer<Uint32> Function(Pointer<Int32> count),
        Pointer<Uint32> Function(Pointer<Int32> count)
      >('SDL_GetAudioRecordingDevices');
  return sdlGetAudioRecordingDevicesLookupFunction(count);
}

///
/// Get the human-readable name of a specific audio device.
///
/// **WARNING**: this function will work with SDL_AUDIO_DEVICE_DEFAULT_PLAYBACK
/// and SDL_AUDIO_DEVICE_DEFAULT_RECORDING, returning the current default
/// physical devices' names. However, as the default device may change at any
/// time, it is likely better to show a generic name to the user, like "System
/// default audio device" or perhaps "default [currently %s]". Do not store
/// this name to disk to reidentify the device in a later run of the program,
/// as the default might change in general, and the string will be the name of
/// a specific device and not the abstract system default.
///
/// \param devid the instance ID of the device to query.
/// \returns the name of the audio device, or NULL on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetAudioPlaybackDevices
/// \sa SDL_GetAudioRecordingDevices
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetAudioDeviceName(SDL_AudioDeviceID devid)
/// ```
///
/// See also:
/// - [SDL_GetAudioDeviceName - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioDeviceName)
///
/// {@category audio}
String? sdlGetAudioDeviceName(int devid) {
  final sdlGetAudioDeviceNameLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(Uint32 devid),
        Pointer<ffi.Utf8> Function(int devid)
      >('SDL_GetAudioDeviceName');
  final result = sdlGetAudioDeviceNameLookupFunction(devid);
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Get the current audio format of a specific audio device.
///
/// For an opened device, this will report the format the device is currently
/// using. If the device isn't yet opened, this will report the device's
/// preferred format (or a reasonable default if this can't be determined).
///
/// You may also specify SDL_AUDIO_DEVICE_DEFAULT_PLAYBACK or
/// SDL_AUDIO_DEVICE_DEFAULT_RECORDING here, which is useful for getting a
/// reasonable recommendation before opening the system-recommended default
/// device.
///
/// You can also use this to request the current device buffer size. This is
/// specified in sample frames and represents the amount of data SDL will feed
/// to the physical hardware in each chunk. This can be converted to
/// milliseconds of audio with the following equation:
///
/// `ms = (int) ((((Sint64) frames) * 1000) / spec.freq);`
///
/// Buffer size is only important if you need low-level control over the audio
/// playback timing. Most apps do not need this.
///
/// \param devid the instance ID of the device to query.
/// \param spec on return, will be filled with device details.
/// \param sample_frames pointer to store device buffer size, in sample frames.
/// Can be NULL.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetAudioDeviceFormat(SDL_AudioDeviceID devid, SDL_AudioSpec *spec, int *sample_frames)
/// ```
///
/// See also:
/// - [SDL_GetAudioDeviceFormat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioDeviceFormat)
///
/// {@category audio}
bool sdlGetAudioDeviceFormat(
  int devid,
  Pointer<SdlAudioSpec> spec,
  Pointer<Int32> sampleFrames,
) {
  final sdlGetAudioDeviceFormatLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Uint32 devid,
          Pointer<SdlAudioSpec> spec,
          Pointer<Int32> sampleFrames,
        ),
        bool Function(
          int devid,
          Pointer<SdlAudioSpec> spec,
          Pointer<Int32> sampleFrames,
        )
      >('SDL_GetAudioDeviceFormat');
  return sdlGetAudioDeviceFormatLookupFunction(devid, spec, sampleFrames);
}

///
/// Get the current channel map of an audio device.
///
/// Channel maps are optional; most things do not need them, instead passing
/// data in the [order that SDL expects](CategoryAudio#channel-layouts).
///
/// Audio devices usually have no remapping applied. This is represented by
/// returning NULL, and does not signify an error.
///
/// \param devid the instance ID of the device to query.
/// \param count On output, set to number of channels in the map. Can be NULL.
/// \returns an array of the current channel mapping, with as many elements as
/// the current output spec's channels, or NULL if default. This
/// should be freed with SDL_free() when it is no longer needed.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetAudioStreamInputChannelMap
///
/// ```c
/// extern SDL_DECLSPEC int * SDLCALL SDL_GetAudioDeviceChannelMap(SDL_AudioDeviceID devid, int *count)
/// ```
///
/// See also:
/// - [SDL_GetAudioDeviceChannelMap - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioDeviceChannelMap)
///
/// {@category audio}
Pointer<Int32> sdlGetAudioDeviceChannelMap(int devid, Pointer<Int32> count) {
  final sdlGetAudioDeviceChannelMapLookupFunction = _libSdl
      .lookupFunction<
        Pointer<Int32> Function(Uint32 devid, Pointer<Int32> count),
        Pointer<Int32> Function(int devid, Pointer<Int32> count)
      >('SDL_GetAudioDeviceChannelMap');
  return sdlGetAudioDeviceChannelMapLookupFunction(devid, count);
}

///
/// Get the properties associated with an audio device.
///
/// This can be used with both logical and physical devices. Note that while
/// apps can hang any data they want here, physical device IDs are global; it
/// would be better to assign data to one's own logical device so it doesn't
/// interfere with other parts of the program that might be using the same
/// physical device ID.
///
/// Properties provided by SDL for physical devices will also be made available
/// on their associated logical devices, unless otherwise noted.
///
/// The application can hang any data it wants here, but the following
/// properties are understood by SDL:
///
/// - `SDL_PROP_AUDIO_DEVICE_CONTAINER_ID_STRING`: a string identifying the
/// container for this audio device, if available. This can be compared with
/// SDL_PROP_GAMEPAD_CONTAINER_ID_STRING to find associated controllers.
/// - `SDL_PROP_AUDIO_DEVICE_UNIQUE_ID_STRING`: This identifier can be used to
/// locate a specific device. In optimal conditions, this identifier will not
/// change between runs of an app, hardware disconnection, and system
/// reboots. However, depending on the hardware, operating system, and other
/// circumstances, a device's identifier may change, so if the app cannot
/// find a device with a previously queried identifier, the user should be
/// prompted to choose a new device (possibly the same device, now with a new
/// identifier). Device identifier strings have no specific format, the
/// format may change in the future without warning, and are likely different
/// between different operating systems on the same hardware. If the system
/// cannot reasonably provide a unique identifier, this property will not be
/// set. Note that property is useful for finding specific hardware again on
/// a later run of the app, but often times it's better to just open the
/// default device (SDL_AUDIO_DEVICE_DEFAULT_PLAYBACK or
/// SDL_AUDIO_DEVICE_DEFAULT_RECORDING), and let the user set this up
/// globally on their platform.
///
/// \param devid the audio device instance id to query.
/// \returns a valid property ID on success or 0 on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.6.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_PropertiesID SDLCALL SDL_GetAudioDeviceProperties(SDL_AudioDeviceID devid)
/// ```
///
/// See also:
/// - [SDL_GetAudioDeviceProperties - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioDeviceProperties)
///
/// {@category audio}
int sdlGetAudioDeviceProperties(int devid) {
  final sdlGetAudioDevicePropertiesLookupFunction = _libSdl
      .lookupFunction<Uint32 Function(Uint32 devid), int Function(int devid)>(
        'SDL_GetAudioDeviceProperties',
      );
  return sdlGetAudioDevicePropertiesLookupFunction(devid);
}

///
/// Open a specific audio device.
///
/// You can open both playback and recording devices through this function.
/// Playback devices will take data from bound audio streams, mix it, and send
/// it to the hardware. Recording devices will feed any bound audio streams
/// with a copy of any incoming data.
///
/// An opened audio device starts out with no audio streams bound. To start
/// audio playing, bind a stream and supply audio data to it. Unlike SDL2,
/// there is no audio callback; you only bind audio streams and make sure they
/// have data flowing into them (however, you can simulate SDL2's semantics
/// fairly closely by using SDL_OpenAudioDeviceStream instead of this
/// function).
///
/// If you don't care about opening a specific device, pass a `devid` of either
/// `SDL_AUDIO_DEVICE_DEFAULT_PLAYBACK` or
/// `SDL_AUDIO_DEVICE_DEFAULT_RECORDING`. In this case, SDL will try to pick
/// the most reasonable default, and may also switch between physical devices
/// seamlessly later, if the most reasonable default changes during the
/// lifetime of this opened device (user changed the default in the OS's system
/// preferences, the default got unplugged so the system jumped to a new
/// default, the user plugged in headphones on a mobile device, etc). Unless
/// you have a good reason to choose a specific device, this is probably what
/// you want.
///
/// You may request a specific format for the audio device, but there is no
/// promise the device will honor that request for several reasons. As such,
/// it's only meant to be a hint as to what data your app will provide. Audio
/// streams will accept data in whatever format you specify and manage
/// conversion for you as appropriate. SDL_GetAudioDeviceFormat can tell you
/// the preferred format for the device before opening and the actual format
/// the device is using after opening.
///
/// It's legal to open the same device ID more than once; each successful open
/// will generate a new logical SDL_AudioDeviceID that is managed separately
/// from others on the same physical device. This allows libraries to open a
/// device separately from the main app and bind its own streams without
/// conflicting.
///
/// It is also legal to open a device ID returned by a previous call to this
/// function; doing so just creates another logical device on the same physical
/// device. This may be useful for making logical groupings of audio streams.
///
/// This function returns the opened device ID on success. This is a new,
/// unique SDL_AudioDeviceID that represents a logical device.
///
/// Some backends might offer arbitrary devices (for example, a networked audio
/// protocol that can connect to an arbitrary server). For these, as a change
/// from SDL2, you should open a default device ID and use an SDL hint to
/// specify the target if you care, or otherwise let the backend figure out a
/// reasonable default. Most backends don't offer anything like this, and often
/// this would be an end user setting an environment variable for their custom
/// need, and not something an application should specifically manage.
///
/// When done with an audio device, possibly at the end of the app's life, one
/// should call SDL_CloseAudioDevice() on the returned device id.
///
/// \param devid the device instance id to open, or
/// SDL_AUDIO_DEVICE_DEFAULT_PLAYBACK or
/// SDL_AUDIO_DEVICE_DEFAULT_RECORDING for the most reasonable
/// default device.
/// \param spec the requested device configuration. Can be NULL to use
/// reasonable defaults.
/// \returns the device ID on success or 0 on failure; call SDL_GetError() for
/// more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CloseAudioDevice
/// \sa SDL_GetAudioDeviceFormat
///
/// ```c
/// extern SDL_DECLSPEC SDL_AudioDeviceID SDLCALL SDL_OpenAudioDevice(SDL_AudioDeviceID devid, const SDL_AudioSpec *spec)
/// ```
///
/// See also:
/// - [SDL_OpenAudioDevice - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_OpenAudioDevice)
///
/// {@category audio}
int sdlOpenAudioDevice(int devid, Pointer<SdlAudioSpec> spec) {
  final sdlOpenAudioDeviceLookupFunction = _libSdl
      .lookupFunction<
        Uint32 Function(Uint32 devid, Pointer<SdlAudioSpec> spec),
        int Function(int devid, Pointer<SdlAudioSpec> spec)
      >('SDL_OpenAudioDevice');
  return sdlOpenAudioDeviceLookupFunction(devid, spec);
}

///
/// Determine if an audio device is physical (instead of logical).
///
/// An SDL_AudioDeviceID that represents physical hardware is a physical
/// device; there is one for each piece of hardware that SDL can see. Logical
/// devices are created by calling SDL_OpenAudioDevice or
/// SDL_OpenAudioDeviceStream, and while each is associated with a physical
/// device, there can be any number of logical devices on one physical device.
///
/// For the most part, logical and physical IDs are interchangeable--if you try
/// to open a logical device, SDL understands to assign that effort to the
/// underlying physical device, etc. However, it might be useful to know if an
/// arbitrary device ID is physical or logical. This function reports which.
///
/// This function may return either true or false for invalid device IDs.
///
/// \param devid the device ID to query.
/// \returns true if devid is a physical device, false if it is logical.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_IsAudioDevicePhysical(SDL_AudioDeviceID devid)
/// ```
///
/// See also:
/// - [SDL_IsAudioDevicePhysical - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_IsAudioDevicePhysical)
///
/// {@category audio}
bool sdlIsAudioDevicePhysical(int devid) {
  final sdlIsAudioDevicePhysicalLookupFunction = _libSdl
      .lookupFunction<Bool Function(Uint32 devid), bool Function(int devid)>(
        'SDL_IsAudioDevicePhysical',
      );
  return sdlIsAudioDevicePhysicalLookupFunction(devid);
}

///
/// Determine if an audio device is a playback device (instead of recording).
///
/// This function may return either true or false for invalid device IDs.
///
/// \param devid the device ID to query.
/// \returns true if devid is a playback device, false if it is recording.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_IsAudioDevicePlayback(SDL_AudioDeviceID devid)
/// ```
///
/// See also:
/// - [SDL_IsAudioDevicePlayback - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_IsAudioDevicePlayback)
///
/// {@category audio}
bool sdlIsAudioDevicePlayback(int devid) {
  final sdlIsAudioDevicePlaybackLookupFunction = _libSdl
      .lookupFunction<Bool Function(Uint32 devid), bool Function(int devid)>(
        'SDL_IsAudioDevicePlayback',
      );
  return sdlIsAudioDevicePlaybackLookupFunction(devid);
}

///
/// Use this function to pause audio playback on a specified device.
///
/// This function pauses audio processing for a given device. Any bound audio
/// streams will not progress, and no audio will be generated. Pausing one
/// device does not prevent other unpaused devices from running.
///
/// Unlike in SDL2, audio devices start in an _unpaused_ state, since an app
/// has to bind a stream before any audio will flow. Pausing a paused device is
/// a legal no-op.
///
/// Pausing a device can be useful to halt all audio without unbinding all the
/// audio streams. This might be useful while a game is paused, or a level is
/// loading, etc.
///
/// Physical devices can not be paused or unpaused, only logical devices
/// created through SDL_OpenAudioDevice() can be.
///
/// \param devid a device opened by SDL_OpenAudioDevice().
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_ResumeAudioDevice
/// \sa SDL_AudioDevicePaused
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_PauseAudioDevice(SDL_AudioDeviceID devid)
/// ```
///
/// See also:
/// - [SDL_PauseAudioDevice - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_PauseAudioDevice)
///
/// {@category audio}
bool sdlPauseAudioDevice(int devid) {
  final sdlPauseAudioDeviceLookupFunction = _libSdl
      .lookupFunction<Bool Function(Uint32 devid), bool Function(int devid)>(
        'SDL_PauseAudioDevice',
      );
  return sdlPauseAudioDeviceLookupFunction(devid);
}

///
/// Use this function to unpause audio playback on a specified device.
///
/// This function unpauses audio processing for a given device that has
/// previously been paused with SDL_PauseAudioDevice(). Once unpaused, any
/// bound audio streams will begin to progress again, and audio can be
/// generated.
///
/// Unlike in SDL2, audio devices start in an _unpaused_ state, since an app
/// has to bind a stream before any audio will flow. Unpausing an unpaused
/// device is a legal no-op.
///
/// Physical devices can not be paused or unpaused, only logical devices
/// created through SDL_OpenAudioDevice() can be.
///
/// \param devid a device opened by SDL_OpenAudioDevice().
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_AudioDevicePaused
/// \sa SDL_PauseAudioDevice
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_ResumeAudioDevice(SDL_AudioDeviceID devid)
/// ```
///
/// See also:
/// - [SDL_ResumeAudioDevice - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ResumeAudioDevice)
///
/// {@category audio}
bool sdlResumeAudioDevice(int devid) {
  final sdlResumeAudioDeviceLookupFunction = _libSdl
      .lookupFunction<Bool Function(Uint32 devid), bool Function(int devid)>(
        'SDL_ResumeAudioDevice',
      );
  return sdlResumeAudioDeviceLookupFunction(devid);
}

///
/// Use this function to query if an audio device is paused.
///
/// Unlike in SDL2, audio devices start in an _unpaused_ state, since an app
/// has to bind a stream before any audio will flow.
///
/// Physical devices can not be paused or unpaused, only logical devices
/// created through SDL_OpenAudioDevice() can be. Physical and invalid device
/// IDs will report themselves as unpaused here.
///
/// \param devid a device opened by SDL_OpenAudioDevice().
/// \returns true if device is valid and paused, false otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_PauseAudioDevice
/// \sa SDL_ResumeAudioDevice
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_AudioDevicePaused(SDL_AudioDeviceID devid)
/// ```
///
/// See also:
/// - [SDL_AudioDevicePaused - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_AudioDevicePaused)
///
/// {@category audio}
bool sdlAudioDevicePaused(int devid) {
  final sdlAudioDevicePausedLookupFunction = _libSdl
      .lookupFunction<Bool Function(Uint32 devid), bool Function(int devid)>(
        'SDL_AudioDevicePaused',
      );
  return sdlAudioDevicePausedLookupFunction(devid);
}

///
/// Get the gain of an audio device.
///
/// The gain of a device is its volume; a larger gain means a louder output,
/// with a gain of zero being silence.
///
/// Audio devices default to a gain of 1.0f (no change in output).
///
/// Physical devices may not have their gain changed, only logical devices, and
/// this function will always return -1.0f when used on physical devices.
///
/// \param devid the audio device to query.
/// \returns the gain of the device or -1.0f on failure; call SDL_GetError()
/// for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetAudioDeviceGain
///
/// ```c
/// extern SDL_DECLSPEC float SDLCALL SDL_GetAudioDeviceGain(SDL_AudioDeviceID devid)
/// ```
///
/// See also:
/// - [SDL_GetAudioDeviceGain - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioDeviceGain)
///
/// {@category audio}
double sdlGetAudioDeviceGain(int devid) {
  final sdlGetAudioDeviceGainLookupFunction = _libSdl
      .lookupFunction<Float Function(Uint32 devid), double Function(int devid)>(
        'SDL_GetAudioDeviceGain',
      );
  return sdlGetAudioDeviceGainLookupFunction(devid);
}

///
/// Change the gain of an audio device.
///
/// The gain of a device is its volume; a larger gain means a louder output,
/// with a gain of zero being silence.
///
/// Audio devices default to a gain of 1.0f (no change in output).
///
/// Physical devices may not have their gain changed, only logical devices, and
/// this function will always return false when used on physical devices. While
/// it might seem attractive to adjust several logical devices at once in this
/// way, it would allow an app or library to interfere with another portion of
/// the program's otherwise-isolated devices.
///
/// This is applied, along with any per-audiostream gain, during playback to
/// the hardware, and can be continuously changed to create various effects. On
/// recording devices, this will adjust the gain before passing the data into
/// an audiostream; that recording audiostream can then adjust its gain further
/// when outputting the data elsewhere, if it likes, but that second gain is
/// not applied until the data leaves the audiostream again.
///
/// \param devid the audio device on which to change gain.
/// \param gain the gain. 1.0f is no change, 0.0f is silence.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread, as it holds
/// a stream-specific mutex while running.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetAudioDeviceGain
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetAudioDeviceGain(SDL_AudioDeviceID devid, float gain)
/// ```
///
/// See also:
/// - [SDL_SetAudioDeviceGain - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetAudioDeviceGain)
///
/// {@category audio}
bool sdlSetAudioDeviceGain(int devid, double gain) {
  final sdlSetAudioDeviceGainLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Uint32 devid, Float gain),
        bool Function(int devid, double gain)
      >('SDL_SetAudioDeviceGain');
  return sdlSetAudioDeviceGainLookupFunction(devid, gain);
}

///
/// Close a previously-opened audio device.
///
/// The application should close open audio devices once they are no longer
/// needed.
///
/// This function may block briefly while pending audio data is played by the
/// hardware, so that applications don't drop the last buffer of data they
/// supplied if terminating immediately afterwards.
///
/// \param devid an audio device id previously returned by
/// SDL_OpenAudioDevice().
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_OpenAudioDevice
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_CloseAudioDevice(SDL_AudioDeviceID devid)
/// ```
///
/// See also:
/// - [SDL_CloseAudioDevice - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CloseAudioDevice)
///
/// {@category audio}
void sdlCloseAudioDevice(int devid) {
  final sdlCloseAudioDeviceLookupFunction = _libSdl
      .lookupFunction<Void Function(Uint32 devid), void Function(int devid)>(
        'SDL_CloseAudioDevice',
      );
  return sdlCloseAudioDeviceLookupFunction(devid);
}

///
/// Bind a list of audio streams to an audio device.
///
/// Audio data will flow through any bound streams. For a playback device, data
/// for all bound streams will be mixed together and fed to the device. For a
/// recording device, a copy of recorded data will be provided to each bound
/// stream.
///
/// Audio streams can only be bound to an open device. This operation is
/// atomic--all streams bound in the same call will start processing at the
/// same time, so they can stay in sync. Also: either all streams will be bound
/// or none of them will be.
///
/// It is an error to bind an already-bound stream; it must be explicitly
/// unbound first.
///
/// Binding a stream to a device will set its output format for playback
/// devices, and its input format for recording devices, so they match the
/// device's settings. The caller is welcome to change the other end of the
/// stream's format at any time with SDL_SetAudioStreamFormat(). If the other
/// end of the stream's format has never been set (the audio stream was created
/// with a NULL audio spec), this function will set it to match the device
/// end's format.
///
/// \param devid an audio device to bind a stream to.
/// \param streams an array of audio streams to bind.
/// \param num_streams number streams listed in the `streams` array.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_BindAudioStreams
/// \sa SDL_UnbindAudioStream
/// \sa SDL_GetAudioStreamDevice
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_BindAudioStreams(SDL_AudioDeviceID devid, SDL_AudioStream * const *streams, int num_streams)
/// ```
///
/// See also:
/// - [SDL_BindAudioStreams - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_BindAudioStreams)
///
/// {@category audio}
bool sdlBindAudioStreams(
  int devid,
  Pointer<Pointer<SdlAudioStream>> streams,
  int numStreams,
) {
  final sdlBindAudioStreamsLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Uint32 devid,
          Pointer<Pointer<SdlAudioStream>> streams,
          Int32 numStreams,
        ),
        bool Function(
          int devid,
          Pointer<Pointer<SdlAudioStream>> streams,
          int numStreams,
        )
      >('SDL_BindAudioStreams');
  return sdlBindAudioStreamsLookupFunction(devid, streams, numStreams);
}

///
/// Bind a single audio stream to an audio device.
///
/// This is a convenience function, equivalent to calling
/// `SDL_BindAudioStreams(devid, &stream, 1)`.
///
/// \param devid an audio device to bind a stream to.
/// \param stream an audio stream to bind to a device.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_BindAudioStreams
/// \sa SDL_UnbindAudioStream
/// \sa SDL_GetAudioStreamDevice
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_BindAudioStream(SDL_AudioDeviceID devid, SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_BindAudioStream - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_BindAudioStream)
///
/// {@category audio}
bool sdlBindAudioStream(int devid, Pointer<SdlAudioStream> stream) {
  final sdlBindAudioStreamLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Uint32 devid, Pointer<SdlAudioStream> stream),
        bool Function(int devid, Pointer<SdlAudioStream> stream)
      >('SDL_BindAudioStream');
  return sdlBindAudioStreamLookupFunction(devid, stream);
}

///
/// Unbind a list of audio streams from their audio devices.
///
/// The streams being unbound do not all have to be on the same device. All
/// streams on the same device will be unbound atomically (data will stop
/// flowing through all unbound streams on the same device at the same time).
///
/// Unbinding a stream that isn't bound to a device is a legal no-op.
///
/// \param streams an array of audio streams to unbind. Can be NULL or contain
/// NULL.
/// \param num_streams number streams listed in the `streams` array.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_BindAudioStreams
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_UnbindAudioStreams(SDL_AudioStream * const *streams, int num_streams)
/// ```
///
/// See also:
/// - [SDL_UnbindAudioStreams - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_UnbindAudioStreams)
///
/// {@category audio}
void sdlUnbindAudioStreams(
  Pointer<Pointer<SdlAudioStream>> streams,
  int numStreams,
) {
  final sdlUnbindAudioStreamsLookupFunction = _libSdl
      .lookupFunction<
        Void Function(
          Pointer<Pointer<SdlAudioStream>> streams,
          Int32 numStreams,
        ),
        void Function(Pointer<Pointer<SdlAudioStream>> streams, int numStreams)
      >('SDL_UnbindAudioStreams');
  return sdlUnbindAudioStreamsLookupFunction(streams, numStreams);
}

///
/// Unbind a single audio stream from its audio device.
///
/// This is a convenience function, equivalent to calling
/// `SDL_UnbindAudioStreams(&stream, 1)`.
///
/// \param stream an audio stream to unbind from a device. Can be NULL.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_BindAudioStream
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_UnbindAudioStream(SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_UnbindAudioStream - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_UnbindAudioStream)
///
/// {@category audio}
void sdlUnbindAudioStream(Pointer<SdlAudioStream> stream) {
  final sdlUnbindAudioStreamLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlAudioStream> stream),
        void Function(Pointer<SdlAudioStream> stream)
      >('SDL_UnbindAudioStream');
  return sdlUnbindAudioStreamLookupFunction(stream);
}

///
/// Query an audio stream for its currently-bound device.
///
/// This reports the logical audio device that an audio stream is currently
/// bound to.
///
/// If not bound, or invalid, this returns zero, which is not a valid device
/// ID.
///
/// \param stream the audio stream to query.
/// \returns the bound audio device, or 0 if not bound or invalid.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_BindAudioStream
/// \sa SDL_BindAudioStreams
///
/// ```c
/// extern SDL_DECLSPEC SDL_AudioDeviceID SDLCALL SDL_GetAudioStreamDevice(SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_GetAudioStreamDevice - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioStreamDevice)
///
/// {@category audio}
int sdlGetAudioStreamDevice(Pointer<SdlAudioStream> stream) {
  final sdlGetAudioStreamDeviceLookupFunction = _libSdl
      .lookupFunction<
        Uint32 Function(Pointer<SdlAudioStream> stream),
        int Function(Pointer<SdlAudioStream> stream)
      >('SDL_GetAudioStreamDevice');
  return sdlGetAudioStreamDeviceLookupFunction(stream);
}

///
/// Create a new audio stream.
///
/// Note that `src_spec` or `dst_spec` may be NULL, but any attempts to put or
/// get data from an audio stream will fail until it has valid specs assigned
/// to both ends of the stream. Specs can be assigned later through
/// SDL_SetAudioStreamFormat(), or binding the stream to an audio device (which
/// will set the format of only the input or output, depending on what kind of
/// device the stream was bound to).
///
/// \param src_spec the format details of the input audio. May be NULL.
/// \param dst_spec the format details of the output audio. May be NULL.
/// \returns a new audio stream on success or NULL on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_PutAudioStreamData
/// \sa SDL_GetAudioStreamData
/// \sa SDL_GetAudioStreamAvailable
/// \sa SDL_FlushAudioStream
/// \sa SDL_ClearAudioStream
/// \sa SDL_SetAudioStreamFormat
/// \sa SDL_DestroyAudioStream
///
/// ```c
/// extern SDL_DECLSPEC SDL_AudioStream * SDLCALL SDL_CreateAudioStream(const SDL_AudioSpec *src_spec, const SDL_AudioSpec *dst_spec)
/// ```
///
/// See also:
/// - [SDL_CreateAudioStream - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_CreateAudioStream)
///
/// {@category audio}
Pointer<SdlAudioStream> sdlCreateAudioStream(
  Pointer<SdlAudioSpec> srcSpec,
  Pointer<SdlAudioSpec> dstSpec,
) {
  final sdlCreateAudioStreamLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlAudioStream> Function(
          Pointer<SdlAudioSpec> srcSpec,
          Pointer<SdlAudioSpec> dstSpec,
        ),
        Pointer<SdlAudioStream> Function(
          Pointer<SdlAudioSpec> srcSpec,
          Pointer<SdlAudioSpec> dstSpec,
        )
      >('SDL_CreateAudioStream');
  return sdlCreateAudioStreamLookupFunction(srcSpec, dstSpec);
}

///
/// Get the properties associated with an audio stream.
///
/// The application can hang any data it wants here, but the following
/// properties are understood by SDL:
///
/// - `SDL_PROP_AUDIOSTREAM_AUTO_CLEANUP_BOOLEAN`: if true (the default), the
/// stream be automatically cleaned up when the audio subsystem quits. If set
/// to false, the streams will persist beyond that. This property is ignored
/// for streams created through SDL_OpenAudioDeviceStream(), and will always
/// be cleaned up. Streams that are not cleaned up will still be unbound from
/// devices when the audio subsystem quits. This property was added in SDL
/// 3.4.0.
///
/// \param stream the SDL_AudioStream to query.
/// \returns a valid property ID on success or 0 on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC SDL_PropertiesID SDLCALL SDL_GetAudioStreamProperties(SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_GetAudioStreamProperties - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioStreamProperties)
///
/// {@category audio}
int sdlGetAudioStreamProperties(Pointer<SdlAudioStream> stream) {
  final sdlGetAudioStreamPropertiesLookupFunction = _libSdl
      .lookupFunction<
        Uint32 Function(Pointer<SdlAudioStream> stream),
        int Function(Pointer<SdlAudioStream> stream)
      >('SDL_GetAudioStreamProperties');
  return sdlGetAudioStreamPropertiesLookupFunction(stream);
}

///
/// Query the current format of an audio stream.
///
/// \param stream the SDL_AudioStream to query.
/// \param src_spec where to store the input audio format; ignored if NULL.
/// \param dst_spec where to store the output audio format; ignored if NULL.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread, as it holds
/// a stream-specific mutex while running.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetAudioStreamFormat
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_GetAudioStreamFormat(SDL_AudioStream *stream, SDL_AudioSpec *src_spec, SDL_AudioSpec *dst_spec)
/// ```
///
/// See also:
/// - [SDL_GetAudioStreamFormat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioStreamFormat)
///
/// {@category audio}
bool sdlGetAudioStreamFormat(
  Pointer<SdlAudioStream> stream,
  Pointer<SdlAudioSpec> srcSpec,
  Pointer<SdlAudioSpec> dstSpec,
) {
  final sdlGetAudioStreamFormatLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<SdlAudioSpec> srcSpec,
          Pointer<SdlAudioSpec> dstSpec,
        ),
        bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<SdlAudioSpec> srcSpec,
          Pointer<SdlAudioSpec> dstSpec,
        )
      >('SDL_GetAudioStreamFormat');
  return sdlGetAudioStreamFormatLookupFunction(stream, srcSpec, dstSpec);
}

///
/// Change the input and output formats of an audio stream.
///
/// Future calls to and SDL_GetAudioStreamAvailable and SDL_GetAudioStreamData
/// will reflect the new format, and future calls to SDL_PutAudioStreamData
/// must provide data in the new input formats.
///
/// Data that was previously queued in the stream will still be operated on in
/// the format that was current when it was added, which is to say you can put
/// the end of a sound file in one format to a stream, change formats for the
/// next sound file, and start putting that new data while the previous sound
/// file is still queued, and everything will still play back correctly.
///
/// If a stream is bound to a device, then the format of the side of the stream
/// bound to a device cannot be changed (src_spec for recording devices,
/// dst_spec for playback devices). Attempts to make a change to this side will
/// be ignored, but this will not report an error. The other side's format can
/// be changed.
///
/// `src_spec` and `dst_spec` may each be NULL; a NULL spec signals not to
/// change the current format for that side of the stream.
///
/// \param stream the stream the format is being changed.
/// \param src_spec the new format of the audio input; if NULL, it is not
/// changed.
/// \param dst_spec the new format of the audio output; if NULL, it is not
/// changed.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread, as it holds
/// a stream-specific mutex while running.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetAudioStreamFormat
/// \sa SDL_SetAudioStreamFrequencyRatio
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetAudioStreamFormat(SDL_AudioStream *stream, const SDL_AudioSpec *src_spec, const SDL_AudioSpec *dst_spec)
/// ```
///
/// See also:
/// - [SDL_SetAudioStreamFormat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetAudioStreamFormat)
///
/// {@category audio}
bool sdlSetAudioStreamFormat(
  Pointer<SdlAudioStream> stream,
  Pointer<SdlAudioSpec> srcSpec,
  Pointer<SdlAudioSpec> dstSpec,
) {
  final sdlSetAudioStreamFormatLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<SdlAudioSpec> srcSpec,
          Pointer<SdlAudioSpec> dstSpec,
        ),
        bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<SdlAudioSpec> srcSpec,
          Pointer<SdlAudioSpec> dstSpec,
        )
      >('SDL_SetAudioStreamFormat');
  return sdlSetAudioStreamFormatLookupFunction(stream, srcSpec, dstSpec);
}

///
/// Get the frequency ratio of an audio stream.
///
/// \param stream the SDL_AudioStream to query.
/// \returns the frequency ratio of the stream or 0.0 on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread, as it holds
/// a stream-specific mutex while running.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetAudioStreamFrequencyRatio
///
/// ```c
/// extern SDL_DECLSPEC float SDLCALL SDL_GetAudioStreamFrequencyRatio(SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_GetAudioStreamFrequencyRatio - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioStreamFrequencyRatio)
///
/// {@category audio}
double sdlGetAudioStreamFrequencyRatio(Pointer<SdlAudioStream> stream) {
  final sdlGetAudioStreamFrequencyRatioLookupFunction = _libSdl
      .lookupFunction<
        Float Function(Pointer<SdlAudioStream> stream),
        double Function(Pointer<SdlAudioStream> stream)
      >('SDL_GetAudioStreamFrequencyRatio');
  return sdlGetAudioStreamFrequencyRatioLookupFunction(stream);
}

///
/// Change the frequency ratio of an audio stream.
///
/// The frequency ratio is used to adjust the rate at which input data is
/// consumed. Changing this effectively modifies the speed and pitch of the
/// audio. A value greater than 1.0f will play the audio faster, and at a
/// higher pitch. A value less than 1.0f will play the audio slower, and at a
/// lower pitch. 1.0f means play at normal speed.
///
/// This is applied during SDL_GetAudioStreamData, and can be continuously
/// changed to create various effects.
///
/// \param stream the stream on which the frequency ratio is being changed.
/// \param ratio the frequency ratio. 1.0 is normal speed. Must be between 0.01
/// and 100.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread, as it holds
/// a stream-specific mutex while running.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetAudioStreamFrequencyRatio
/// \sa SDL_SetAudioStreamFormat
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetAudioStreamFrequencyRatio(SDL_AudioStream *stream, float ratio)
/// ```
///
/// See also:
/// - [SDL_SetAudioStreamFrequencyRatio - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetAudioStreamFrequencyRatio)
///
/// {@category audio}
bool sdlSetAudioStreamFrequencyRatio(
  Pointer<SdlAudioStream> stream,
  double ratio,
) {
  final sdlSetAudioStreamFrequencyRatioLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlAudioStream> stream, Float ratio),
        bool Function(Pointer<SdlAudioStream> stream, double ratio)
      >('SDL_SetAudioStreamFrequencyRatio');
  return sdlSetAudioStreamFrequencyRatioLookupFunction(stream, ratio);
}

///
/// Get the gain of an audio stream.
///
/// The gain of a stream is its volume; a larger gain means a louder output,
/// with a gain of zero being silence.
///
/// Audio streams default to a gain of 1.0f (no change in output).
///
/// \param stream the SDL_AudioStream to query.
/// \returns the gain of the stream or -1.0f on failure; call SDL_GetError()
/// for more information.
///
/// \threadsafety It is safe to call this function from any thread, as it holds
/// a stream-specific mutex while running.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetAudioStreamGain
///
/// ```c
/// extern SDL_DECLSPEC float SDLCALL SDL_GetAudioStreamGain(SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_GetAudioStreamGain - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioStreamGain)
///
/// {@category audio}
double sdlGetAudioStreamGain(Pointer<SdlAudioStream> stream) {
  final sdlGetAudioStreamGainLookupFunction = _libSdl
      .lookupFunction<
        Float Function(Pointer<SdlAudioStream> stream),
        double Function(Pointer<SdlAudioStream> stream)
      >('SDL_GetAudioStreamGain');
  return sdlGetAudioStreamGainLookupFunction(stream);
}

///
/// Change the gain of an audio stream.
///
/// The gain of a stream is its volume; a larger gain means a louder output,
/// with a gain of zero being silence.
///
/// Audio streams default to a gain of 1.0f (no change in output).
///
/// This is applied during SDL_GetAudioStreamData, and can be continuously
/// changed to create various effects.
///
/// \param stream the stream on which the gain is being changed.
/// \param gain the gain. 1.0f is no change, 0.0f is silence.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread, as it holds
/// a stream-specific mutex while running.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetAudioStreamGain
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetAudioStreamGain(SDL_AudioStream *stream, float gain)
/// ```
///
/// See also:
/// - [SDL_SetAudioStreamGain - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetAudioStreamGain)
///
/// {@category audio}
bool sdlSetAudioStreamGain(Pointer<SdlAudioStream> stream, double gain) {
  final sdlSetAudioStreamGainLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlAudioStream> stream, Float gain),
        bool Function(Pointer<SdlAudioStream> stream, double gain)
      >('SDL_SetAudioStreamGain');
  return sdlSetAudioStreamGainLookupFunction(stream, gain);
}

///
/// Get the current input channel map of an audio stream.
///
/// Channel maps are optional; most things do not need them, instead passing
/// data in the [order that SDL expects](CategoryAudio#channel-layouts).
///
/// Audio streams default to no remapping applied. This is represented by
/// returning NULL, and does not signify an error.
///
/// \param stream the SDL_AudioStream to query.
/// \param count On output, set to number of channels in the map. Can be NULL.
/// \returns an array of the current channel mapping, with as many elements as
/// the current output spec's channels, or NULL if default. This
/// should be freed with SDL_free() when it is no longer needed.
///
/// \threadsafety It is safe to call this function from any thread, as it holds
/// a stream-specific mutex while running.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetAudioStreamInputChannelMap
///
/// ```c
/// extern SDL_DECLSPEC int * SDLCALL SDL_GetAudioStreamInputChannelMap(SDL_AudioStream *stream, int *count)
/// ```
///
/// See also:
/// - [SDL_GetAudioStreamInputChannelMap - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioStreamInputChannelMap)
///
/// {@category audio}
Pointer<Int32> sdlGetAudioStreamInputChannelMap(
  Pointer<SdlAudioStream> stream,
  Pointer<Int32> count,
) {
  final sdlGetAudioStreamInputChannelMapLookupFunction = _libSdl
      .lookupFunction<
        Pointer<Int32> Function(
          Pointer<SdlAudioStream> stream,
          Pointer<Int32> count,
        ),
        Pointer<Int32> Function(
          Pointer<SdlAudioStream> stream,
          Pointer<Int32> count,
        )
      >('SDL_GetAudioStreamInputChannelMap');
  return sdlGetAudioStreamInputChannelMapLookupFunction(stream, count);
}

///
/// Get the current output channel map of an audio stream.
///
/// Channel maps are optional; most things do not need them, instead passing
/// data in the [order that SDL expects](CategoryAudio#channel-layouts).
///
/// Audio streams default to no remapping applied. This is represented by
/// returning NULL, and does not signify an error.
///
/// \param stream the SDL_AudioStream to query.
/// \param count On output, set to number of channels in the map. Can be NULL.
/// \returns an array of the current channel mapping, with as many elements as
/// the current output spec's channels, or NULL if default. This
/// should be freed with SDL_free() when it is no longer needed.
///
/// \threadsafety It is safe to call this function from any thread, as it holds
/// a stream-specific mutex while running.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetAudioStreamInputChannelMap
///
/// ```c
/// extern SDL_DECLSPEC int * SDLCALL SDL_GetAudioStreamOutputChannelMap(SDL_AudioStream *stream, int *count)
/// ```
///
/// See also:
/// - [SDL_GetAudioStreamOutputChannelMap - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioStreamOutputChannelMap)
///
/// {@category audio}
Pointer<Int32> sdlGetAudioStreamOutputChannelMap(
  Pointer<SdlAudioStream> stream,
  Pointer<Int32> count,
) {
  final sdlGetAudioStreamOutputChannelMapLookupFunction = _libSdl
      .lookupFunction<
        Pointer<Int32> Function(
          Pointer<SdlAudioStream> stream,
          Pointer<Int32> count,
        ),
        Pointer<Int32> Function(
          Pointer<SdlAudioStream> stream,
          Pointer<Int32> count,
        )
      >('SDL_GetAudioStreamOutputChannelMap');
  return sdlGetAudioStreamOutputChannelMapLookupFunction(stream, count);
}

///
/// Set the current input channel map of an audio stream.
///
/// Channel maps are optional; most things do not need them, instead passing
/// data in the [order that SDL expects](CategoryAudio#channel-layouts).
///
/// The input channel map reorders data that is added to a stream via
/// SDL_PutAudioStreamData. Future calls to SDL_PutAudioStreamData must provide
/// data in the new channel order.
///
/// Each item in the array represents an input channel, and its value is the
/// channel that it should be remapped to. To reverse a stereo signal's left
/// and right values, you'd have an array of `{ 1, 0 }`. It is legal to remap
/// multiple channels to the same thing, so `{ 1, 1 }` would duplicate the
/// right channel to both channels of a stereo signal. An element in the
/// channel map set to -1 instead of a valid channel will mute that channel,
/// setting it to a silence value.
///
/// You cannot change the number of channels through a channel map, just
/// reorder/mute them.
///
/// Data that was previously queued in the stream will still be operated on in
/// the order that was current when it was added, which is to say you can put
/// the end of a sound file in one order to a stream, change orders for the
/// next sound file, and start putting that new data while the previous sound
/// file is still queued, and everything will still play back correctly.
///
/// Audio streams default to no remapping applied. Passing a NULL channel map
/// is legal, and turns off remapping.
///
/// SDL will copy the channel map; the caller does not have to save this array
/// after this call.
///
/// If `count` is not equal to the current number of channels in the audio
/// stream's format, this will fail. This is a safety measure to make sure a
/// race condition hasn't changed the format while this call is setting the
/// channel map.
///
/// Unlike attempting to change the stream's format, the input channel map on a
/// stream bound to a recording device is permitted to change at any time; any
/// data added to the stream from the device after this call will have the new
/// mapping, but previously-added data will still have the prior mapping.
///
/// \param stream the SDL_AudioStream to change.
/// \param chmap the new channel map, NULL to reset to default.
/// \param count The number of channels in the map.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread, as it holds
/// a stream-specific mutex while running. Don't change the
/// stream's format to have a different number of channels from a
/// different thread at the same time, though!
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetAudioStreamOutputChannelMap
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetAudioStreamInputChannelMap(SDL_AudioStream *stream, const int *chmap, int count)
/// ```
///
/// See also:
/// - [SDL_SetAudioStreamInputChannelMap - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetAudioStreamInputChannelMap)
///
/// {@category audio}
bool sdlSetAudioStreamInputChannelMap(
  Pointer<SdlAudioStream> stream,
  Pointer<Int32> chmap,
  int count,
) {
  final sdlSetAudioStreamInputChannelMapLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<Int32> chmap,
          Int32 count,
        ),
        bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<Int32> chmap,
          int count,
        )
      >('SDL_SetAudioStreamInputChannelMap');
  return sdlSetAudioStreamInputChannelMapLookupFunction(stream, chmap, count);
}

///
/// Set the current output channel map of an audio stream.
///
/// Channel maps are optional; most things do not need them, instead passing
/// data in the [order that SDL expects](CategoryAudio#channel-layouts).
///
/// The output channel map reorders data that is leaving a stream via
/// SDL_GetAudioStreamData.
///
/// Each item in the array represents an input channel, and its value is the
/// channel that it should be remapped to. To reverse a stereo signal's left
/// and right values, you'd have an array of `{ 1, 0 }`. It is legal to remap
/// multiple channels to the same thing, so `{ 1, 1 }` would duplicate the
/// right channel to both channels of a stereo signal. An element in the
/// channel map set to -1 instead of a valid channel will mute that channel,
/// setting it to a silence value.
///
/// You cannot change the number of channels through a channel map, just
/// reorder/mute them.
///
/// The output channel map can be changed at any time, as output remapping is
/// applied during SDL_GetAudioStreamData.
///
/// Audio streams default to no remapping applied. Passing a NULL channel map
/// is legal, and turns off remapping.
///
/// SDL will copy the channel map; the caller does not have to save this array
/// after this call.
///
/// If `count` is not equal to the current number of channels in the audio
/// stream's format, this will fail. This is a safety measure to make sure a
/// race condition hasn't changed the format while this call is setting the
/// channel map.
///
/// Unlike attempting to change the stream's format, the output channel map on
/// a stream bound to a recording device is permitted to change at any time;
/// any data added to the stream after this call will have the new mapping, but
/// previously-added data will still have the prior mapping. When the channel
/// map doesn't match the hardware's channel layout, SDL will convert the data
/// before feeding it to the device for playback.
///
/// \param stream the SDL_AudioStream to change.
/// \param chmap the new channel map, NULL to reset to default.
/// \param count The number of channels in the map.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread, as it holds
/// a stream-specific mutex while running. Don't change the
/// stream's format to have a different number of channels from a
/// a different thread at the same time, though!
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetAudioStreamInputChannelMap
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetAudioStreamOutputChannelMap(SDL_AudioStream *stream, const int *chmap, int count)
/// ```
///
/// See also:
/// - [SDL_SetAudioStreamOutputChannelMap - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetAudioStreamOutputChannelMap)
///
/// {@category audio}
bool sdlSetAudioStreamOutputChannelMap(
  Pointer<SdlAudioStream> stream,
  Pointer<Int32> chmap,
  int count,
) {
  final sdlSetAudioStreamOutputChannelMapLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<Int32> chmap,
          Int32 count,
        ),
        bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<Int32> chmap,
          int count,
        )
      >('SDL_SetAudioStreamOutputChannelMap');
  return sdlSetAudioStreamOutputChannelMapLookupFunction(stream, chmap, count);
}

///
/// Add data to the stream.
///
/// This data must match the format/channels/samplerate specified in the latest
/// call to SDL_SetAudioStreamFormat, or the format specified when creating the
/// stream if it hasn't been changed.
///
/// Note that this call simply copies the unconverted data for later. This is
/// different than SDL2, where data was converted during the Put call and the
/// Get call would just dequeue the previously-converted data.
///
/// \param stream the stream the audio data is being added to.
/// \param buf a pointer to the audio data to add.
/// \param len the number of bytes to write to the stream.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread, but if the
/// stream has a callback set, the caller might need to manage
/// extra locking.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_ClearAudioStream
/// \sa SDL_FlushAudioStream
/// \sa SDL_GetAudioStreamData
/// \sa SDL_GetAudioStreamQueued
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_PutAudioStreamData(SDL_AudioStream *stream, const void *buf, int len)
/// ```
///
/// See also:
/// - [SDL_PutAudioStreamData - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_PutAudioStreamData)
///
/// {@category audio}
bool sdlPutAudioStreamData(
  Pointer<SdlAudioStream> stream,
  Pointer<Void> buf,
  int len,
) {
  final sdlPutAudioStreamDataLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<Void> buf,
          Int32 len,
        ),
        bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<Void> buf,
          int len,
        )
      >('SDL_PutAudioStreamData');
  return sdlPutAudioStreamDataLookupFunction(stream, buf, len);
}

///
/// Add external data to an audio stream without copying it.
///
/// Unlike SDL_PutAudioStreamData(), this function does not make a copy of the
/// provided data, instead storing the provided pointer. This means that the
/// put operation does not need to allocate and copy the data, but the original
/// data must remain available until the stream is done with it, either by
/// being read from the stream in its entirety, or a call to
/// SDL_ClearAudioStream() or SDL_DestroyAudioStream().
///
/// The data must match the format/channels/samplerate specified in the latest
/// call to SDL_SetAudioStreamFormat, or the format specified when creating the
/// stream if it hasn't been changed.
///
/// An optional callback may be provided, which is called when the stream no
/// longer needs the data. Once this callback fires, the stream will not access
/// the data again. This callback will fire for any reason the data is no
/// longer needed, including clearing or destroying the stream.
///
/// Note that there is still an allocation to store tracking information, so
/// this function is more efficient for larger blocks of data. If you're
/// planning to put a few samples at a time, it will be more efficient to use
/// SDL_PutAudioStreamData(), which allocates and buffers in blocks.
///
/// \param stream the stream the audio data is being added to.
/// \param buf a pointer to the audio data to add.
/// \param len the number of bytes to add to the stream.
/// \param callback the callback function to call when the data is no longer
/// needed by the stream. May be NULL.
/// \param userdata an opaque pointer provided to the callback for its own
/// personal use.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread, but if the
/// stream has a callback set, the caller might need to manage
/// extra locking.
///
/// \since This function is available since SDL 3.4.0.
///
/// \sa SDL_ClearAudioStream
/// \sa SDL_FlushAudioStream
/// \sa SDL_GetAudioStreamData
/// \sa SDL_GetAudioStreamQueued
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_PutAudioStreamDataNoCopy(SDL_AudioStream *stream, const void *buf, int len, SDL_AudioStreamDataCompleteCallback callback, void *userdata)
/// ```
///
/// See also:
/// - [SDL_PutAudioStreamDataNoCopy - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_PutAudioStreamDataNoCopy)
///
/// {@category audio}
bool sdlPutAudioStreamDataNoCopy(
  Pointer<SdlAudioStream> stream,
  Pointer<Void> buf,
  int len,
  Pointer<NativeFunction<SdlAudioStreamDataCompleteCallback>> callback,
  Pointer<Void> userdata,
) {
  final sdlPutAudioStreamDataNoCopyLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<Void> buf,
          Int32 len,
          Pointer<NativeFunction<SdlAudioStreamDataCompleteCallback>> callback,
          Pointer<Void> userdata,
        ),
        bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<Void> buf,
          int len,
          Pointer<NativeFunction<SdlAudioStreamDataCompleteCallback>> callback,
          Pointer<Void> userdata,
        )
      >('SDL_PutAudioStreamDataNoCopy');
  return sdlPutAudioStreamDataNoCopyLookupFunction(
    stream,
    buf,
    len,
    callback,
    userdata,
  );
}

///
/// Add data to the stream with each channel in a separate array.
///
/// This data must match the format/channels/samplerate specified in the latest
/// call to SDL_SetAudioStreamFormat, or the format specified when creating the
/// stream if it hasn't been changed.
///
/// The data will be interleaved and queued. Note that SDL_AudioStream only
/// operates on interleaved data, so this is simply a convenience function for
/// easily queueing data from sources that provide separate arrays. There is no
/// equivalent function to retrieve planar data.
///
/// The arrays in `channel_buffers` are ordered as they are to be interleaved;
/// the first array will be the first sample in the interleaved data. Any
/// individual array may be NULL; in this case, silence will be interleaved for
/// that channel.
///
/// `num_channels` specifies how many arrays are in `channel_buffers`. This can
/// be used as a safety to prevent overflow, in case the stream format has
/// changed elsewhere. If more channels are specified than the current input
/// spec, they are ignored. If less channels are specified, the missing arrays
/// are treated as if they are NULL (silence is written to those channels). If
/// the count is -1, SDL will assume the array count matches the current input
/// spec.
///
/// Note that `num_samples` is the number of _samples per array_. This can also
/// be thought of as the number of _sample frames_ to be queued. A value of 1
/// with stereo arrays will queue two samples to the stream. This is different
/// than SDL_PutAudioStreamData, which wants the size of a single array in
/// bytes.
///
/// \param stream the stream the audio data is being added to.
/// \param channel_buffers a pointer to an array of arrays, one array per
/// channel.
/// \param num_channels the number of arrays in `channel_buffers` or -1.
/// \param num_samples the number of _samples_ per array to write to the
/// stream.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread, but if the
/// stream has a callback set, the caller might need to manage
/// extra locking.
///
/// \since This function is available since SDL 3.4.0.
///
/// \sa SDL_ClearAudioStream
/// \sa SDL_FlushAudioStream
/// \sa SDL_GetAudioStreamData
/// \sa SDL_GetAudioStreamQueued
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_PutAudioStreamPlanarData(SDL_AudioStream *stream, const void * const *channel_buffers, int num_channels, int num_samples)
/// ```
///
/// See also:
/// - [SDL_PutAudioStreamPlanarData - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_PutAudioStreamPlanarData)
///
/// {@category audio}
bool sdlPutAudioStreamPlanarData(
  Pointer<SdlAudioStream> stream,
  Pointer<Pointer<Void>> channelBuffers,
  int numChannels,
  int numSamples,
) {
  final sdlPutAudioStreamPlanarDataLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<Pointer<Void>> channelBuffers,
          Int32 numChannels,
          Int32 numSamples,
        ),
        bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<Pointer<Void>> channelBuffers,
          int numChannels,
          int numSamples,
        )
      >('SDL_PutAudioStreamPlanarData');
  return sdlPutAudioStreamPlanarDataLookupFunction(
    stream,
    channelBuffers,
    numChannels,
    numSamples,
  );
}

///
/// Get converted/resampled data from the stream.
///
/// The input/output data format/channels/samplerate is specified when creating
/// the stream, and can be changed after creation by calling
/// SDL_SetAudioStreamFormat.
///
/// Note that any conversion and resampling necessary is done during this call,
/// and SDL_PutAudioStreamData simply queues unconverted data for later. This
/// is different than SDL2, where that work was done while inputting new data
/// to the stream and requesting the output just copied the converted data.
///
/// \param stream the stream the audio is being requested from.
/// \param buf a buffer to fill with audio data.
/// \param len the maximum number of bytes to fill.
/// \returns the number of bytes read from the stream or -1 on failure; call
/// SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread, but if the
/// stream has a callback set, the caller might need to manage
/// extra locking.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_ClearAudioStream
/// \sa SDL_GetAudioStreamAvailable
/// \sa SDL_PutAudioStreamData
///
/// ```c
/// extern SDL_DECLSPEC int SDLCALL SDL_GetAudioStreamData(SDL_AudioStream *stream, void *buf, int len)
/// ```
///
/// See also:
/// - [SDL_GetAudioStreamData - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioStreamData)
///
/// {@category audio}
int sdlGetAudioStreamData(
  Pointer<SdlAudioStream> stream,
  Pointer<Void> buf,
  int len,
) {
  final sdlGetAudioStreamDataLookupFunction = _libSdl
      .lookupFunction<
        Int32 Function(
          Pointer<SdlAudioStream> stream,
          Pointer<Void> buf,
          Int32 len,
        ),
        int Function(Pointer<SdlAudioStream> stream, Pointer<Void> buf, int len)
      >('SDL_GetAudioStreamData');
  return sdlGetAudioStreamDataLookupFunction(stream, buf, len);
}

///
/// Get the number of converted/resampled bytes available.
///
/// The stream may be buffering data behind the scenes until it has enough to
/// resample correctly, so this number might be lower than what you expect, or
/// even be zero. Add more data or flush the stream if you need the data now.
///
/// If the stream has so much data that it would overflow an int, the return
/// value is clamped to a maximum value, but no queued data is lost; if there
/// are gigabytes of data queued, the app might need to read some of it with
/// SDL_GetAudioStreamData before this function's return value is no longer
/// clamped.
///
/// \param stream the audio stream to query.
/// \returns the number of converted/resampled bytes available or -1 on
/// failure; call SDL_GetError() for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetAudioStreamData
/// \sa SDL_PutAudioStreamData
///
/// ```c
/// extern SDL_DECLSPEC int SDLCALL SDL_GetAudioStreamAvailable(SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_GetAudioStreamAvailable - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioStreamAvailable)
///
/// {@category audio}
int sdlGetAudioStreamAvailable(Pointer<SdlAudioStream> stream) {
  final sdlGetAudioStreamAvailableLookupFunction = _libSdl
      .lookupFunction<
        Int32 Function(Pointer<SdlAudioStream> stream),
        int Function(Pointer<SdlAudioStream> stream)
      >('SDL_GetAudioStreamAvailable');
  return sdlGetAudioStreamAvailableLookupFunction(stream);
}

///
/// Get the number of bytes currently queued.
///
/// This is the number of bytes put into a stream as input, not the number that
/// can be retrieved as output. Because of several details, it's not possible
/// to calculate one number directly from the other. If you need to know how
/// much usable data can be retrieved right now, you should use
/// SDL_GetAudioStreamAvailable() and not this function.
///
/// Note that audio streams can change their input format at any time, even if
/// there is still data queued in a different format, so the returned byte
/// count will not necessarily match the number of _sample frames_ available.
/// Users of this API should be aware of format changes they make when feeding
/// a stream and plan accordingly.
///
/// Queued data is not converted until it is consumed by
/// SDL_GetAudioStreamData, so this value should be representative of the exact
/// data that was put into the stream.
///
/// If the stream has so much data that it would overflow an int, the return
/// value is clamped to a maximum value, but no queued data is lost; if there
/// are gigabytes of data queued, the app might need to read some of it with
/// SDL_GetAudioStreamData before this function's return value is no longer
/// clamped.
///
/// \param stream the audio stream to query.
/// \returns the number of bytes queued or -1 on failure; call SDL_GetError()
/// for more information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_PutAudioStreamData
/// \sa SDL_ClearAudioStream
///
/// ```c
/// extern SDL_DECLSPEC int SDLCALL SDL_GetAudioStreamQueued(SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_GetAudioStreamQueued - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioStreamQueued)
///
/// {@category audio}
int sdlGetAudioStreamQueued(Pointer<SdlAudioStream> stream) {
  final sdlGetAudioStreamQueuedLookupFunction = _libSdl
      .lookupFunction<
        Int32 Function(Pointer<SdlAudioStream> stream),
        int Function(Pointer<SdlAudioStream> stream)
      >('SDL_GetAudioStreamQueued');
  return sdlGetAudioStreamQueuedLookupFunction(stream);
}

///
/// Tell the stream that you're done sending data, and anything being buffered
/// should be converted/resampled and made available immediately.
///
/// It is legal to add more data to a stream after flushing, but there may be
/// audio gaps in the output. Generally this is intended to signal the end of
/// input, so the complete output becomes available.
///
/// \param stream the audio stream to flush.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_PutAudioStreamData
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_FlushAudioStream(SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_FlushAudioStream - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_FlushAudioStream)
///
/// {@category audio}
bool sdlFlushAudioStream(Pointer<SdlAudioStream> stream) {
  final sdlFlushAudioStreamLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlAudioStream> stream),
        bool Function(Pointer<SdlAudioStream> stream)
      >('SDL_FlushAudioStream');
  return sdlFlushAudioStreamLookupFunction(stream);
}

///
/// Clear any pending data in the stream.
///
/// This drops any queued data, so there will be nothing to read from the
/// stream until more is added.
///
/// \param stream the audio stream to clear.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetAudioStreamAvailable
/// \sa SDL_GetAudioStreamData
/// \sa SDL_GetAudioStreamQueued
/// \sa SDL_PutAudioStreamData
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_ClearAudioStream(SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_ClearAudioStream - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ClearAudioStream)
///
/// {@category audio}
bool sdlClearAudioStream(Pointer<SdlAudioStream> stream) {
  final sdlClearAudioStreamLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlAudioStream> stream),
        bool Function(Pointer<SdlAudioStream> stream)
      >('SDL_ClearAudioStream');
  return sdlClearAudioStreamLookupFunction(stream);
}

///
/// Use this function to pause audio playback on the audio device associated
/// with an audio stream.
///
/// This function pauses audio processing for a given device. Any bound audio
/// streams will not progress, and no audio will be generated. Pausing one
/// device does not prevent other unpaused devices from running.
///
/// Pausing a device can be useful to halt all audio without unbinding all the
/// audio streams. This might be useful while a game is paused, or a level is
/// loading, etc.
///
/// \param stream the audio stream associated with the audio device to pause.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_ResumeAudioStreamDevice
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_PauseAudioStreamDevice(SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_PauseAudioStreamDevice - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_PauseAudioStreamDevice)
///
/// {@category audio}
bool sdlPauseAudioStreamDevice(Pointer<SdlAudioStream> stream) {
  final sdlPauseAudioStreamDeviceLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlAudioStream> stream),
        bool Function(Pointer<SdlAudioStream> stream)
      >('SDL_PauseAudioStreamDevice');
  return sdlPauseAudioStreamDeviceLookupFunction(stream);
}

///
/// Use this function to unpause audio playback on the audio device associated
/// with an audio stream.
///
/// This function unpauses audio processing for a given device that has
/// previously been paused. Once unpaused, any bound audio streams will begin
/// to progress again, and audio can be generated.
///
/// SDL_OpenAudioDeviceStream opens audio devices in a paused state, so this
/// function call is required for audio playback to begin on such devices.
///
/// \param stream the audio stream associated with the audio device to resume.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_PauseAudioStreamDevice
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_ResumeAudioStreamDevice(SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_ResumeAudioStreamDevice - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ResumeAudioStreamDevice)
///
/// {@category audio}
bool sdlResumeAudioStreamDevice(Pointer<SdlAudioStream> stream) {
  final sdlResumeAudioStreamDeviceLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlAudioStream> stream),
        bool Function(Pointer<SdlAudioStream> stream)
      >('SDL_ResumeAudioStreamDevice');
  return sdlResumeAudioStreamDeviceLookupFunction(stream);
}

///
/// Use this function to query if an audio device associated with a stream is
/// paused.
///
/// Unlike in SDL2, audio devices start in an _unpaused_ state, since an app
/// has to bind a stream before any audio will flow.
///
/// \param stream the audio stream associated with the audio device to query.
/// \returns true if device is valid and paused, false otherwise.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_PauseAudioStreamDevice
/// \sa SDL_ResumeAudioStreamDevice
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_AudioStreamDevicePaused(SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_AudioStreamDevicePaused - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_AudioStreamDevicePaused)
///
/// {@category audio}
bool sdlAudioStreamDevicePaused(Pointer<SdlAudioStream> stream) {
  final sdlAudioStreamDevicePausedLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlAudioStream> stream),
        bool Function(Pointer<SdlAudioStream> stream)
      >('SDL_AudioStreamDevicePaused');
  return sdlAudioStreamDevicePausedLookupFunction(stream);
}

///
/// Lock an audio stream for serialized access.
///
/// Each SDL_AudioStream has an internal mutex it uses to protect its data
/// structures from threading conflicts. This function allows an app to lock
/// that mutex, which could be useful if registering callbacks on this stream.
///
/// One does not need to lock a stream to use in it most cases, as the stream
/// manages this lock internally. However, this lock is held during callbacks,
/// which may run from arbitrary threads at any time, so if an app needs to
/// protect shared data during those callbacks, locking the stream guarantees
/// that the callback is not running while the lock is held.
///
/// As this is just a wrapper over SDL_LockMutex for an internal lock; it has
/// all the same attributes (recursive locks are allowed, etc).
///
/// Note that when the stream's callback runs, SDL is holding both an internal
/// mutex for the audio device and the stream's lock, in that order. Which is
/// to say: while this function can protect arbitrary data, calling into some
/// SDL audio functions while holding this lock may cause a deadlock--the app
/// holds this lock, and then calls into something that wants to obtain the
/// device lock, in the opposite order that SDL's audio thread obtained them.
/// Therefore, best practice is to use this function to protect simple app data
/// against the audio callback, and be careful about what SDL functions one
/// calls while locked outside of the callback.
///
/// \param stream the audio stream to lock.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_UnlockAudioStream
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_LockAudioStream(SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_LockAudioStream - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_LockAudioStream)
///
/// {@category audio}
bool sdlLockAudioStream(Pointer<SdlAudioStream> stream) {
  final sdlLockAudioStreamLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlAudioStream> stream),
        bool Function(Pointer<SdlAudioStream> stream)
      >('SDL_LockAudioStream');
  return sdlLockAudioStreamLookupFunction(stream);
}

///
/// Unlock an audio stream for serialized access.
///
/// This unlocks an audio stream after a call to SDL_LockAudioStream.
///
/// \param stream the audio stream to unlock.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety You should only call this from the same thread that
/// previously called SDL_LockAudioStream.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_LockAudioStream
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_UnlockAudioStream(SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_UnlockAudioStream - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_UnlockAudioStream)
///
/// {@category audio}
bool sdlUnlockAudioStream(Pointer<SdlAudioStream> stream) {
  final sdlUnlockAudioStreamLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(Pointer<SdlAudioStream> stream),
        bool Function(Pointer<SdlAudioStream> stream)
      >('SDL_UnlockAudioStream');
  return sdlUnlockAudioStreamLookupFunction(stream);
}

///
/// Set a callback that runs when data is requested from an audio stream.
///
/// This callback is called _before_ data is obtained from the stream, giving
/// the callback the chance to add more on-demand.
///
/// The callback can (optionally) call SDL_PutAudioStreamData() to add more
/// audio to the stream during this call; if needed, the request that triggered
/// this callback will obtain the new data immediately.
///
/// The callback's `additional_amount` argument is roughly how many bytes of
/// _unconverted_ data (in the stream's input format) is needed by the caller,
/// although this may overestimate a little for safety. This takes into account
/// how much is already in the stream and only asks for any extra necessary to
/// resolve the request, which means the callback may be asked for zero bytes,
/// and a different amount on each call.
///
/// The callback is not required to supply exact amounts; it is allowed to
/// supply too much or too little or none at all. The caller will get what's
/// available, up to the amount they requested, regardless of this callback's
/// outcome.
///
/// Clearing or flushing an audio stream does not call this callback.
///
/// This function obtains the stream's lock, which means any existing callback
/// (get or put) in progress will finish running before setting the new
/// callback.
///
/// Setting a NULL function turns off the callback.
///
/// \param stream the audio stream to set the new callback on.
/// \param callback the new callback function to call when data is requested
/// from the stream.
/// \param userdata an opaque pointer provided to the callback for its own
/// personal use.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information. This only fails if `stream` is NULL.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetAudioStreamPutCallback
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetAudioStreamGetCallback(SDL_AudioStream *stream, SDL_AudioStreamCallback callback, void *userdata)
/// ```
///
/// See also:
/// - [SDL_SetAudioStreamGetCallback - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetAudioStreamGetCallback)
///
/// {@category audio}
bool sdlSetAudioStreamGetCallback(
  Pointer<SdlAudioStream> stream,
  Pointer<NativeFunction<SdlAudioStreamCallback>> callback,
  Pointer<Void> userdata,
) {
  final sdlSetAudioStreamGetCallbackLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<NativeFunction<SdlAudioStreamCallback>> callback,
          Pointer<Void> userdata,
        ),
        bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<NativeFunction<SdlAudioStreamCallback>> callback,
          Pointer<Void> userdata,
        )
      >('SDL_SetAudioStreamGetCallback');
  return sdlSetAudioStreamGetCallbackLookupFunction(stream, callback, userdata);
}

///
/// Set a callback that runs when data is added to an audio stream.
///
/// This callback is called _after_ the data is added to the stream, giving the
/// callback the chance to obtain it immediately.
///
/// The callback can (optionally) call SDL_GetAudioStreamData() to obtain audio
/// from the stream during this call.
///
/// The callback's `additional_amount` argument is how many bytes of
/// _converted_ data (in the stream's output format) was provided by the
/// caller, although this may underestimate a little for safety. This value
/// might be less than what is currently available in the stream, if data was
/// already there, and might be less than the caller provided if the stream
/// needs to keep a buffer to aid in resampling. Which means the callback may
/// be provided with zero bytes, and a different amount on each call.
///
/// The callback may call SDL_GetAudioStreamAvailable to see the total amount
/// currently available to read from the stream, instead of the total provided
/// by the current call.
///
/// The callback is not required to obtain all data. It is allowed to read less
/// or none at all. Anything not read now simply remains in the stream for
/// later access.
///
/// Clearing or flushing an audio stream does not call this callback.
///
/// This function obtains the stream's lock, which means any existing callback
/// (get or put) in progress will finish running before setting the new
/// callback.
///
/// Setting a NULL function turns off the callback.
///
/// \param stream the audio stream to set the new callback on.
/// \param callback the new callback function to call when data is added to the
/// stream.
/// \param userdata an opaque pointer provided to the callback for its own
/// personal use.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information. This only fails if `stream` is NULL.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_SetAudioStreamGetCallback
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetAudioStreamPutCallback(SDL_AudioStream *stream, SDL_AudioStreamCallback callback, void *userdata)
/// ```
///
/// See also:
/// - [SDL_SetAudioStreamPutCallback - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetAudioStreamPutCallback)
///
/// {@category audio}
bool sdlSetAudioStreamPutCallback(
  Pointer<SdlAudioStream> stream,
  Pointer<NativeFunction<SdlAudioStreamCallback>> callback,
  Pointer<Void> userdata,
) {
  final sdlSetAudioStreamPutCallbackLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<NativeFunction<SdlAudioStreamCallback>> callback,
          Pointer<Void> userdata,
        ),
        bool Function(
          Pointer<SdlAudioStream> stream,
          Pointer<NativeFunction<SdlAudioStreamCallback>> callback,
          Pointer<Void> userdata,
        )
      >('SDL_SetAudioStreamPutCallback');
  return sdlSetAudioStreamPutCallbackLookupFunction(stream, callback, userdata);
}

///
/// Free an audio stream.
///
/// This will release all allocated data, including any audio that is still
/// queued. You do not need to manually clear the stream first.
///
/// If this stream was bound to an audio device, it is unbound during this
/// call. If this stream was created with SDL_OpenAudioDeviceStream, the audio
/// device that was opened alongside this stream's creation will be closed,
/// too.
///
/// \param stream the audio stream to destroy.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_CreateAudioStream
///
/// ```c
/// extern SDL_DECLSPEC void SDLCALL SDL_DestroyAudioStream(SDL_AudioStream *stream)
/// ```
///
/// See also:
/// - [SDL_DestroyAudioStream - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_DestroyAudioStream)
///
/// {@category audio}
void sdlDestroyAudioStream(Pointer<SdlAudioStream> stream) {
  final sdlDestroyAudioStreamLookupFunction = _libSdl
      .lookupFunction<
        Void Function(Pointer<SdlAudioStream> stream),
        void Function(Pointer<SdlAudioStream> stream)
      >('SDL_DestroyAudioStream');
  return sdlDestroyAudioStreamLookupFunction(stream);
}

///
/// Convenience function for straightforward audio init for the common case.
///
/// If all your app intends to do is provide a single source of PCM audio, this
/// function allows you to do all your audio setup in a single call.
///
/// This is also intended to be a clean means to migrate apps from SDL2.
///
/// This function will open an audio device, create a stream and bind it.
/// Unlike other methods of setup, the audio device will be closed when this
/// stream is destroyed, so the app can treat the returned SDL_AudioStream as
/// the only object needed to manage audio playback.
///
/// Also unlike other functions, the audio device begins paused. This is to map
/// more closely to SDL2-style behavior, since there is no extra step here to
/// bind a stream to begin audio flowing. The audio device should be resumed
/// with SDL_ResumeAudioStreamDevice().
///
/// This function works with both playback and recording devices.
///
/// The `spec` parameter represents the app's side of the audio stream. That
/// is, for recording audio, this will be the output format, and for playing
/// audio, this will be the input format. If spec is NULL, the system will
/// choose the format, and the app can use SDL_GetAudioStreamFormat() to obtain
/// this information later.
///
/// If you don't care about opening a specific audio device, you can (and
/// probably _should_), use SDL_AUDIO_DEVICE_DEFAULT_PLAYBACK for playback and
/// SDL_AUDIO_DEVICE_DEFAULT_RECORDING for recording.
///
/// One can optionally provide a callback function; if NULL, the app is
/// expected to queue audio data for playback (or unqueue audio data if
/// capturing). Otherwise, the callback will begin to fire once the device is
/// unpaused.
///
/// Destroying the returned stream with SDL_DestroyAudioStream will also close
/// the audio device associated with this stream.
///
/// \param devid an audio device to open, or SDL_AUDIO_DEVICE_DEFAULT_PLAYBACK
/// or SDL_AUDIO_DEVICE_DEFAULT_RECORDING.
/// \param spec the audio stream's data format. Can be NULL.
/// \param callback a callback where the app will provide new data for
/// playback, or receive new data for recording. Can be NULL,
/// in which case the app will need to call
/// SDL_PutAudioStreamData or SDL_GetAudioStreamData as
/// necessary.
/// \param userdata app-controlled pointer passed to callback. Can be NULL.
/// Ignored if callback is NULL.
/// \returns an audio stream on success, ready to use, or NULL on failure; call
/// SDL_GetError() for more information. When done with this stream,
/// call SDL_DestroyAudioStream to free resources and close the
/// device.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_GetAudioStreamDevice
/// \sa SDL_ResumeAudioStreamDevice
///
/// ```c
/// extern SDL_DECLSPEC SDL_AudioStream * SDLCALL SDL_OpenAudioDeviceStream(SDL_AudioDeviceID devid, const SDL_AudioSpec *spec, SDL_AudioStreamCallback callback, void *userdata)
/// ```
///
/// See also:
/// - [SDL_OpenAudioDeviceStream - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_OpenAudioDeviceStream)
///
/// {@category audio}
Pointer<SdlAudioStream> sdlOpenAudioDeviceStream(
  int devid,
  Pointer<SdlAudioSpec> spec,
  Pointer<NativeFunction<SdlAudioStreamCallback>> callback,
  Pointer<Void> userdata,
) {
  final sdlOpenAudioDeviceStreamLookupFunction = _libSdl
      .lookupFunction<
        Pointer<SdlAudioStream> Function(
          Uint32 devid,
          Pointer<SdlAudioSpec> spec,
          Pointer<NativeFunction<SdlAudioStreamCallback>> callback,
          Pointer<Void> userdata,
        ),
        Pointer<SdlAudioStream> Function(
          int devid,
          Pointer<SdlAudioSpec> spec,
          Pointer<NativeFunction<SdlAudioStreamCallback>> callback,
          Pointer<Void> userdata,
        )
      >('SDL_OpenAudioDeviceStream');
  return sdlOpenAudioDeviceStreamLookupFunction(
    devid,
    spec,
    callback,
    userdata,
  );
}

///
/// Set a callback that fires when data is about to be fed to an audio device.
///
/// This is useful for accessing the final mix, perhaps for writing a
/// visualizer or applying a final effect to the audio data before playback.
///
/// The buffer is the final mix of all bound audio streams on an opened device;
/// this callback will fire regularly for any device that is both opened and
/// unpaused. If there is no new data to mix, either because no streams are
/// bound to the device or all the streams are empty, this callback will still
/// fire with the entire buffer set to silence.
///
/// This callback is allowed to make changes to the data; the contents of the
/// buffer after this call is what is ultimately passed along to the hardware.
///
/// The callback is always provided the data in float format (values from -1.0f
/// to 1.0f), but the number of channels or sample rate may be different than
/// the format the app requested when opening the device; SDL might have had to
/// manage a conversion behind the scenes, or the playback might have jumped to
/// new physical hardware when a system default changed, etc. These details may
/// change between calls. Accordingly, the size of the buffer might change
/// between calls as well.
///
/// This callback can run at any time, and from any thread; if you need to
/// serialize access to your app's data, you should provide and use a mutex or
/// other synchronization device.
///
/// All of this to say: there are specific needs this callback can fulfill, but
/// it is not the simplest interface. Apps should generally provide audio in
/// their preferred format through an SDL_AudioStream and let SDL handle the
/// difference.
///
/// This function is extremely time-sensitive; the callback should do the least
/// amount of work possible and return as quickly as it can. The longer the
/// callback runs, the higher the risk of audio dropouts or other problems.
///
/// This function will block until the audio device is in between iterations,
/// so any existing callback that might be running will finish before this
/// function sets the new callback and returns.
///
/// Setting a NULL callback function disables any previously-set callback.
///
/// \param devid the ID of an opened audio device.
/// \param callback a callback function to be called. Can be NULL.
/// \param userdata app-controlled pointer passed to callback. Can be NULL.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_SetAudioPostmixCallback(SDL_AudioDeviceID devid, SDL_AudioPostmixCallback callback, void *userdata)
/// ```
///
/// See also:
/// - [SDL_SetAudioPostmixCallback - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_SetAudioPostmixCallback)
///
/// {@category audio}
bool sdlSetAudioPostmixCallback(
  int devid,
  Pointer<NativeFunction<SdlAudioPostmixCallback>> callback,
  Pointer<Void> userdata,
) {
  final sdlSetAudioPostmixCallbackLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Uint32 devid,
          Pointer<NativeFunction<SdlAudioPostmixCallback>> callback,
          Pointer<Void> userdata,
        ),
        bool Function(
          int devid,
          Pointer<NativeFunction<SdlAudioPostmixCallback>> callback,
          Pointer<Void> userdata,
        )
      >('SDL_SetAudioPostmixCallback');
  return sdlSetAudioPostmixCallbackLookupFunction(devid, callback, userdata);
}

///
/// Load the audio data of a WAVE file into memory.
///
/// Loading a WAVE file requires `src`, `spec`, `audio_buf` and `audio_len` to
/// be valid pointers. The entire data portion of the file is then loaded into
/// memory and decoded if necessary.
///
/// Supported formats are RIFF WAVE files with the formats PCM (8, 16, 24, and
/// 32 bits), IEEE Float (32 bits), Microsoft ADPCM and IMA ADPCM (4 bits), and
/// A-law and mu-law (8 bits). Other formats are currently unsupported and
/// cause an error.
///
/// This is designed as a convenience function for loading audio from trusted
/// sources. Crashes or other issues with invalid content should not be
/// considered security issues. If you want to load arbitrary audio you should
/// use an audio loading library designed with security in mind.
///
/// If this function succeeds, the return value is zero and the pointer to the
/// audio data allocated by the function is written to `audio_buf` and its
/// length in bytes to `audio_len`. The SDL_AudioSpec members `freq`,
/// `channels`, and `format` are set to the values of the audio data in the
/// buffer.
///
/// It's necessary to use SDL_free() to free the audio data returned in
/// `audio_buf` when it is no longer used.
///
/// Because of the underspecification of the .WAV format, there are many
/// problematic files in the wild that cause issues with strict decoders. To
/// provide compatibility with these files, this decoder is lenient in regards
/// to the truncation of the file, the fact chunk, and the size of the RIFF
/// chunk. The hints `SDL_HINT_WAVE_RIFF_CHUNK_SIZE`,
/// `SDL_HINT_WAVE_TRUNCATION`, and `SDL_HINT_WAVE_FACT_CHUNK` can be used to
/// tune the behavior of the loading process.
///
/// Any file that is invalid (due to truncation, corruption, or wrong values in
/// the headers), too big, or unsupported causes an error. Additionally, any
/// critical I/O error from the data source will terminate the loading process
/// with an error. The function returns NULL on error and in all cases (with
/// the exception of `src` being NULL), an appropriate error message will be
/// set.
///
/// It is required that the data source supports seeking.
///
/// Example:
///
/// ```c
/// SDL_LoadWAV_IO(SDL_IOFromFile("sample.wav", "rb"), true, &spec, &buf, &len);
/// ```
///
/// Note that the SDL_LoadWAV function does this same thing for you, but in a
/// less messy way:
///
/// ```c
/// SDL_LoadWAV("sample.wav", &spec, &buf, &len);
/// ```
///
/// \param src the data source for the WAVE data.
/// \param closeio if true, calls SDL_CloseIO() on `src` before returning, even
/// in the case of an error.
/// \param spec a pointer to an SDL_AudioSpec that will be set to the WAVE
/// data's format details on successful return.
/// \param audio_buf a pointer filled with the audio data, allocated by the
/// function.
/// \param audio_len a pointer filled with the length of the audio data buffer
/// in bytes.
/// \returns true on success. `audio_buf` will be filled with a pointer to an
/// allocated buffer containing the audio data, and `audio_len` is
/// filled with the length of that audio buffer in bytes.
///
/// This function returns false if the .WAV file cannot be opened,
/// uses an unknown data format, or is corrupt; call SDL_GetError()
/// for more information.
///
/// When the application is done with the data returned in
/// `audio_buf`, it should call SDL_free() to dispose of it.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_free
/// \sa SDL_LoadWAV
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_LoadWAV_IO(SDL_IOStream *src, bool closeio, SDL_AudioSpec *spec, Uint8 **audio_buf, Uint32 *audio_len)
/// ```
///
/// See also:
/// - [SDL_LoadWAV_IO - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_LoadWAV_IO)
///
/// {@category audio}
bool sdlLoadWavIo(
  Pointer<SdlIoStream> src,
  bool closeio,
  Pointer<SdlAudioSpec> spec,
  Pointer<Pointer<Uint8>> audioBuf,
  Pointer<Uint32> audioLen,
) {
  final sdlLoadWavIoLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlIoStream> src,
          Bool closeio,
          Pointer<SdlAudioSpec> spec,
          Pointer<Pointer<Uint8>> audioBuf,
          Pointer<Uint32> audioLen,
        ),
        bool Function(
          Pointer<SdlIoStream> src,
          bool closeio,
          Pointer<SdlAudioSpec> spec,
          Pointer<Pointer<Uint8>> audioBuf,
          Pointer<Uint32> audioLen,
        )
      >('SDL_LoadWAV_IO');
  return sdlLoadWavIoLookupFunction(src, closeio, spec, audioBuf, audioLen);
}

///
/// Loads a WAV from a file path.
///
/// This is designed as a convenience function for loading audio from trusted
/// sources. Crashes or other issues with invalid content should not be
/// considered security issues. If you want to load arbitrary audio you should
/// use an audio loading library designed with security in mind.
///
/// This is a convenience function that is effectively the same as:
///
/// ```c
/// SDL_LoadWAV_IO(SDL_IOFromFile(path, "rb"), true, spec, audio_buf, audio_len);
/// ```
///
/// \param path the file path of the WAV file to open.
/// \param spec a pointer to an SDL_AudioSpec that will be set to the WAVE
/// data's format details on successful return.
/// \param audio_buf a pointer filled with the audio data, allocated by the
/// function.
/// \param audio_len a pointer filled with the length of the audio data buffer
/// in bytes.
/// \returns true on success. `audio_buf` will be filled with a pointer to an
/// allocated buffer containing the audio data, and `audio_len` is
/// filled with the length of that audio buffer in bytes.
///
/// This function returns false if the .WAV file cannot be opened,
/// uses an unknown data format, or is corrupt; call SDL_GetError()
/// for more information.
///
/// When the application is done with the data returned in
/// `audio_buf`, it should call SDL_free() to dispose of it.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// \sa SDL_free
/// \sa SDL_LoadWAV_IO
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_LoadWAV(const char *path, SDL_AudioSpec *spec, Uint8 **audio_buf, Uint32 *audio_len)
/// ```
///
/// See also:
/// - [SDL_LoadWAV - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_LoadWAV)
///
/// {@category audio}
bool sdlLoadWav(
  String? path,
  Pointer<SdlAudioSpec> spec,
  Pointer<Pointer<Uint8>> audioBuf,
  Pointer<Uint32> audioLen,
) {
  final sdlLoadWavLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<ffi.Utf8> path,
          Pointer<SdlAudioSpec> spec,
          Pointer<Pointer<Uint8>> audioBuf,
          Pointer<Uint32> audioLen,
        ),
        bool Function(
          Pointer<ffi.Utf8> path,
          Pointer<SdlAudioSpec> spec,
          Pointer<Pointer<Uint8>> audioBuf,
          Pointer<Uint32> audioLen,
        )
      >('SDL_LoadWAV');
  final pathPointer = path != null ? path.toNativeUtf8() : nullptr;
  final result = sdlLoadWavLookupFunction(
    pathPointer,
    spec,
    audioBuf,
    audioLen,
  );
  ffi.calloc.free(pathPointer);
  return result;
}

///
/// Mix audio data in a specified format.
///
/// This takes an audio buffer `src` of `len` bytes of `format` data and mixes
/// it into `dst`, performing addition, volume adjustment, and overflow
/// clipping. The buffer pointed to by `dst` must also be `len` bytes of
/// `format` data.
///
/// This is provided for convenience -- you can mix your own audio data.
///
/// Do not use this function for mixing together more than two streams of
/// sample data. The output from repeated application of this function may be
/// distorted by clipping, because there is no accumulator with greater range
/// than the input (not to mention this being an inefficient way of doing it).
///
/// It is a common misconception that this function is required to write audio
/// data to an output stream in an audio callback. While you can do that,
/// SDL_MixAudio() is really only needed when you're mixing a single audio
/// stream with a volume adjustment.
///
/// \param dst the destination for the mixed audio.
/// \param src the source audio buffer to be mixed.
/// \param format the SDL_AudioFormat structure representing the desired audio
/// format.
/// \param len the length of the audio buffer in bytes.
/// \param volume ranges from 0.0 - 1.0, and should be set to 1.0 for full
/// audio volume.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_MixAudio(Uint8 *dst, const Uint8 *src, SDL_AudioFormat format, Uint32 len, float volume)
/// ```
///
/// See also:
/// - [SDL_MixAudio - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_MixAudio)
///
/// {@category audio}
bool sdlMixAudio(
  Pointer<Uint8> dst,
  Pointer<Uint8> src,
  int format,
  int len,
  double volume,
) {
  final sdlMixAudioLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<Uint8> dst,
          Pointer<Uint8> src,
          Int32 format,
          Uint32 len,
          Float volume,
        ),
        bool Function(
          Pointer<Uint8> dst,
          Pointer<Uint8> src,
          int format,
          int len,
          double volume,
        )
      >('SDL_MixAudio');
  return sdlMixAudioLookupFunction(dst, src, format, len, volume);
}

///
/// Convert some audio data of one format to another format.
///
/// Please note that this function is for convenience, but should not be used
/// to resample audio in blocks, as it will introduce audio artifacts on the
/// boundaries. You should only use this function if you are converting audio
/// data in its entirety in one call. If you want to convert audio in smaller
/// chunks, use an SDL_AudioStream, which is designed for this situation.
///
/// Internally, this function creates and destroys an SDL_AudioStream on each
/// use, so it's also less efficient than using one directly, if you need to
/// convert multiple times.
///
/// \param src_spec the format details of the input audio.
/// \param src_data the audio data to be converted.
/// \param src_len the len of src_data.
/// \param dst_spec the format details of the output audio.
/// \param dst_data will be filled with a pointer to converted audio data,
/// which should be freed with SDL_free(). On error, it will be
/// NULL.
/// \param dst_len will be filled with the len of dst_data.
/// \returns true on success or false on failure; call SDL_GetError() for more
/// information.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC bool SDLCALL SDL_ConvertAudioSamples(const SDL_AudioSpec *src_spec, const Uint8 *src_data, int src_len, const SDL_AudioSpec *dst_spec, Uint8 **dst_data, int *dst_len)
/// ```
///
/// See also:
/// - [SDL_ConvertAudioSamples - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_ConvertAudioSamples)
///
/// {@category audio}
bool sdlConvertAudioSamples(
  Pointer<SdlAudioSpec> srcSpec,
  Pointer<Uint8> srcData,
  int srcLen,
  Pointer<SdlAudioSpec> dstSpec,
  Pointer<Pointer<Uint8>> dstData,
  Pointer<Int32> dstLen,
) {
  final sdlConvertAudioSamplesLookupFunction = _libSdl
      .lookupFunction<
        Bool Function(
          Pointer<SdlAudioSpec> srcSpec,
          Pointer<Uint8> srcData,
          Int32 srcLen,
          Pointer<SdlAudioSpec> dstSpec,
          Pointer<Pointer<Uint8>> dstData,
          Pointer<Int32> dstLen,
        ),
        bool Function(
          Pointer<SdlAudioSpec> srcSpec,
          Pointer<Uint8> srcData,
          int srcLen,
          Pointer<SdlAudioSpec> dstSpec,
          Pointer<Pointer<Uint8>> dstData,
          Pointer<Int32> dstLen,
        )
      >('SDL_ConvertAudioSamples');
  return sdlConvertAudioSamplesLookupFunction(
    srcSpec,
    srcData,
    srcLen,
    dstSpec,
    dstData,
    dstLen,
  );
}

///
/// Get the human readable name of an audio format.
///
/// \param format the audio format to query.
/// \returns the human readable name of the specified audio format or
/// "SDL_AUDIO_UNKNOWN" if the format isn't recognized.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC const char * SDLCALL SDL_GetAudioFormatName(SDL_AudioFormat format)
/// ```
///
/// See also:
/// - [SDL_GetAudioFormatName - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetAudioFormatName)
///
/// {@category audio}
String? sdlGetAudioFormatName(int format) {
  final sdlGetAudioFormatNameLookupFunction = _libSdl
      .lookupFunction<
        Pointer<ffi.Utf8> Function(Int32 format),
        Pointer<ffi.Utf8> Function(int format)
      >('SDL_GetAudioFormatName');
  final result = sdlGetAudioFormatNameLookupFunction(format);
  if (result == nullptr) {
    return null;
  }
  return result.toDartString();
}

///
/// Get the appropriate memset value for silencing an audio format.
///
/// The value returned by this function can be used as the second argument to
/// memset (or SDL_memset) to set an audio buffer in a specific format to
/// silence.
///
/// \param format the audio data format to query.
/// \returns a byte value that can be passed to memset.
///
/// \threadsafety It is safe to call this function from any thread.
///
/// \since This function is available since SDL 3.2.0.
///
/// ```c
/// extern SDL_DECLSPEC int SDLCALL SDL_GetSilenceValueForFormat(SDL_AudioFormat format)
/// ```
///
/// See also:
/// - [SDL_GetSilenceValueForFormat - SDL3 Wiki](https://wiki.libsdl.org/SDL3/SDL_GetSilenceValueForFormat)
///
/// {@category audio}
int sdlGetSilenceValueForFormat(int format) {
  final sdlGetSilenceValueForFormatLookupFunction = _libSdl
      .lookupFunction<Int32 Function(Int32 format), int Function(int format)>(
        'SDL_GetSilenceValueForFormat',
      );
  return sdlGetSilenceValueForFormatLookupFunction(format);
}
