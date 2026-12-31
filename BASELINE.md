# Box Android ARM64 Release APK Baseline

**Audit date:** 2026-12-31  
**Repository:** [7megahz-glitch/Box](https://github.com/7megahz-glitch/Box)  
**Branch:** `main`  
**Built source commit:** `4eed2fb243df3d4a3348991e407e4f0751cf2d3d`  
**Android project:** `Android/src`  
**Application module:** `:app`  
**Namespace:** `com.google.ai.edge.gallery`  
**Application ID:** `com.box.gallery`  
**Version:** `1.0.12` (versionCode `26`)

> **Historical measurement:** This report records the successful ARM64 APK build from workflow run #12 and source commit `4eed2fb243df3d4a3348991e407e4f0751cf2d3d`. It remains the archived reference measurement. The current comparison workflow (run #33) cannot reproduce the baseline with its current toolchain: the unchanged current `main` build fails on deprecated Kotlin DSL properties before the candidate build starts. This does not change the archived APK's measured contents, but it blocks a current like-for-like comparison. No optimization-branch APK size is established yet.

## Build result

**PASS — ARM64 release APK built and verified.**

- Workflow: [Run #12 — successful](https://github.com/7megahz-glitch/Box/actions/runs/52930125681)
- Build task: `:app:assembleRelease`
- Gradle result: `BUILD SUCCESSFUL`
- APK verification: passed
- APK artifact: [Download workflow artifact](https://github.com/7megahz-glitch/Box/actions/runs/52930125681/artifacts/18315407694)
- ABI check: exactly `arm64-v8a`; no other native ABI found in the APK.
- ZIP integrity: passed; no corrupt entries.
- Automated app tests: no `src/test` or `src/androidTest` test sources were found.
- Emulator or physical-device testing: not performed.

## APK size and contents

**APK file size: 401,350,790 bytes (382.76 MiB).**

| Category | Files | Uncompressed | Compressed |
|---|---:|---:|---:|
| Native libraries | 41 | 324,274,676 B | 324,274,676 B |
| DEX bytecode | 6 | 74,027,568 B | 74,027,568 B |
| Resources | 592 | 1,681,537 B | 737,436 B |
| Assets | 51 | 660,284 B | 376,445 B |
| Metadata and signatures | 136 | 359,204 B | 74,290 B |
| Other | 59 | 1,498,784 B | 1,336,921 B |

Native libraries account for approximately **80.8%** of the APK; DEX bytecode accounts for approximately **18.4%**.

### Native libraries

All 41 libraries below are packaged under `lib/arm64-v8a/`. Sizes are uncompressed ZIP entry sizes; these entries are stored without compression.

| Library | Size (bytes) |
|---|---:|
| `libLiteRtCompilerPlugin_MediaTek.so` | 492,784 |
| `libLiteRtCompilerPlugin_Qualcomm.so` | 679,176 |
| `libLiteRtDispatch_GoogleTensor.so` | 409,920 |
| `libLiteRtDispatch_MediaTek.so` | 409,728 |
| `libLiteRtDispatch_Qualcomm.so` | 476,880 |
| `libQnnHtp.so` | 2,595,312 |
| `libQnnHtpPrepare.so` | 78,131,288 |
| `libQnnHtpV69Skel.so` | 10,261,232 |
| `libQnnHtpV69Stub.so` | 575,296 |
| `libQnnHtpV73Skel.so` | 10,228,984 |
| `libQnnHtpV73Stub.so` | 582,040 |
| `libQnnHtpV75Skel.so` | 10,249,468 |
| `libQnnHtpV75Stub.so` | 582,040 |
| `libQnnHtpV79Skel.so` | 10,497,996 |
| `libQnnHtpV79Stub.so` | 582,040 |
| `libQnnHtpV81Skel.so` | 10,985,572 |
| `libQnnHtpV81Stub.so` | 638,944 |
| `libQnnSystem.so` | 2,646,184 |
| `libandroidx.graphics.path.so` | 9,952 |
| `libdatastore_shared_counter.so` | 10,376 |
| `libggml-base.so` | 6,279,736 |
| `libggml-cpu.so` | 4,097,680 |
| `libggml.so` | 614,400 |
| `libggufreader.so` | 163,816 |
| `libimage_processing_util_jni.so` | 32,528 |
| `liblitertlm_jni.so` | 20,627,944 |
| `libllama.so` | 33,298,992 |
| `libomp.so` | 1,229,304 |
| `libsmollm.so` | 3,828,584 |
| `libsmollm_v8.so` | 3,828,584 |
| `libsmollm_v8_2_fp16.so` | 3,828,528 |
| `libsmollm_v8_2_fp16_dotprod.so` | 3,828,528 |
| `libsmollm_v8_4_fp16_dotprod.so` | 3,828,528 |
| `libsmollm_v8_4_fp16_dotprod_i8mm.so` | 3,828,544 |
| `libsmollm_v8_4_fp16_dotprod_i8mm_sve.so` | 3,828,760 |
| `libsmollm_v8_4_fp16_dotprod_sve.so` | 3,828,760 |
| `libsqlcipher.so` | 2,146,960 |
| `libstablediffusion.so` | 70,703,752 |
| `libsurface_util_jni.so` | 4,896 |
| `libtensorflowlite_jni_gms_client.so` | 543,120 |
| `libwhisper_jni.so` | 12,857,520 |

### Model-weight scan

The APK scan did not find obvious bundled model-weight files with common extensions such as `.gguf`, `.ggml`, `.tflite`, `.task`, `.pte`, `.onnx`, or `.safetensors`, nor files in obvious model/weights directories. The two small `.bin` matches were Kotlin debug-probe and protobuf descriptor metadata, not model weights. This is an archive-name scan, not proof that arbitrary embedded data cannot contain weights.

## Build configuration

| Setting | Value |
|---|---|
| Gradle project root | `Android/src` |
| Gradle wrapper | `9.9.4-bin` |
| Android Gradle Plugin | `9.5.3` |
| Kotlin | `2.5.0` |
| Compile SDK | `37.1` (API 37, minor API 1) |
| Target SDK | `37` |
| Minimum SDK | `35` |
| Java source / target | `11` |
| Kotlin JVM target (app) | `11` |
| Build variant | `release` |
| Minification / R8 | Disabled (`isMinifyEnabled = false`) |
| Release signing | Debug signing config |
| Compose | Enabled |
| BuildConfig | Enabled |
| Gradle JVM args | `-Xmx2048m -Dfile.encoding=UTF-8` |
| Legacy JNI packaging | Enabled (`useLegacyPackaging=true`) |
| Native build system | CMake `3.22.1` |
| Android NDK | `27.2.12479018` |
| Build JDK | Temurin 21 |
| Requested ABI | `arm64-v8a`; verified from APK entries |

Native modules:
- `:smollm` — llama.cpp / GGML.
- `:stablediffusion` — stable-diffusion.cpp.
- `:whisper` — whisper.cpp.

No explicit `abiFilters` setting was found in the inspected Gradle configuration. The APK entry scan, rather than the Gradle property, is the evidence for the ARM64-only result.

## Build blockers resolved

1. **Android SDK package mismatch:** changed installation to `platforms;android-37.1`; all four Android modules now compile against API 37.1.
2. **Hilt/KAPT Kotlin metadata mismatch:** constrained `kotlin-metadata-jvm` on the KAPT configuration to the Kotlin 2.5.0 version. The build then passed KAPT and reached Kotlin source compilation.
3. **Compose compile error:** added the missing `androidx.compose.material3.ExposedDropdownMenu` import.
4. **CI trigger coverage:** the workflow now runs for changes under `Android/src/**` and `.gitmodules`, not only selected Gradle files.
5. **APK discovery:** the verifier now searches the entire workspace for the generated APK instead of assuming a fixed output path. Run #12 proves this verification path succeeds.

## Remaining warnings and limitations

These warnings did not prevent the release build:

- `cpp-httplib` reports **OpenSSL not found; HTTPS support disabled** in the llama.cpp native build. Whether the app uses that library path for HTTPS was not tested; do not assume HTTPS support through this native component.
- AGP 9.5.3 reports deprecated legacy Android properties and variant APIs, including `applicationVariants`, `testVariants`, `unitTestVariants`, and `libraryVariants`.
- Stable Diffusion native code reports existing C++ warnings about missing `override` annotations and deprecated `codecvt_utf8` / `wstring_convert` usage.
- Release minification is disabled. R8 optimization remains a separate, higher-risk size task requiring keep-rule and runtime validation.
- Release APK currently uses the debug signing configuration; a production signing configuration is required for a production release.

## Size-analysis priorities (no removals made)

The largest measured entries are:
1. `libQnnHtpPrepare.so` — 78.13 MB.
2. `libstablediffusion.so` — 70.70 MB.
3. `classes2.dex` — 31.74 MB.
4. `libllama.so` — 33.30 MB.
5. Qualcomm QNN HTP skeletons and LiteRT/QNN support libraries.

Do not remove QNN, Stable Diffusion, llama.cpp, Whisper, or CPU-variant libraries until references, backend selection, and runtime compatibility are audited. This report establishes the baseline; it does not claim a size reduction.

## Integrity and scope

- The APK used for this report was generated from source commit `4eed2fb243df3d4a3348991e407e4f0751cf2d3d`.
- All APK measurements and native-library inventory were independently checked against the downloaded APK archive; ZIP CRC test passed.
- Only the build configuration, CI workflow, Hilt KAPT metadata constraint, and one missing Compose import were changed to resolve build blockers.
- No model files, AI features, native libraries, security behavior, or user data were removed or altered.
- No physical-device installation or runtime AI/VPN test was performed.

## Reproduction command

The CI workflow runs:

```bash
./gradlew --no-daemon --stacktrace \
  -Pandroid.newDsl=false \
  -Pandroid.injected.build.abi=arm64-v8a \
  :app:assembleRelease
```
