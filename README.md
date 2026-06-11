# FitnessTrackerHmi

An example Qt 6.9.1 QML HMI fitness tracker application configured for VS Code and CMake.

## Build from VS Code

1. Open this folder in VS Code.
2. Install the recommended CMake Tools and C/C++ extensions if prompted.
3. Select the `Qt 6.9.1 macOS` CMake preset.
4. Run the `Run FitnessTrackerHmi` launch configuration.

## Build from Terminal

```sh
cmake --preset qt-6.9.1-macos
cmake --build --preset qt-6.9.1-macos
open build/qt-6.9.1-macos/FitnessTrackerHmi.app
```
