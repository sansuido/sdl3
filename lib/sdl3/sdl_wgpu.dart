import 'dart:ffi';

import 'dylib.dart' as dylib;
import 'sdl.dart';

part 'generated/lib_sdl_wgpu.dart';

final class WgpuInstanceImpl extends Opaque {}

typedef WgpuInstance = Pointer<WgpuInstanceImpl>;

final class WgpuSurfaceImpl extends Opaque {}

typedef WgpuSurface = Pointer<WgpuSurfaceImpl>;

final DynamicLibrary _libSdl = dylib.SdlDynamicLibraryService().open('sdl');
