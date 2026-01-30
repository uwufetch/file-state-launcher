# **file-state-launcher**
A `lua` script designed to launch any executable or file depending on another file's hidden attribute. All constants are bundled into one file so that it can be packaged into an `.exe` file. This script only works on the **Windows** OS.

## Setup
Inside `src/init.lua` there is 3 constants:

 - `OpenIfHiddenExecutablePath` - This is the executable that will be started if `HiddenFilePath` **has** the hidden attribute.
 - `OpenIfNotHiddenExecutablePath` - This is the executable that will be started if `HiddenFilePath` **does not have** the hidden attribute.
 - `HiddenFilePath` - The file that will checked the for **hidden** attribute.

Set the constants to your desired paths, making sure to **escape any special characters.** *(e.g "C:\\\Path\\\To\\\Your\\\File.exe")*

## Packaging
Releases are packaged using `exelua`, for which the repository is [here](https://github.com/Water-Run/luaToEXE/tree/main/exelua), and the documentation [here](https://github.com/Water-Run/luaToEXE/blob/main/exelua/README.md).

For demonstration purposes, the path of `src\init.lua` will be `C:\Users\User\Desktop\file-state-launcher\src\init.lua`.

 1. Using command prompt or powershell, navigate to your `exelua` installation.
 2. Inside of the `exelua` directory, run `exelua` with the path of `src\init.lua` and desired packaged `.exe` name.
 3. Your packaged executable will be made in the same directory as `exelua`

Example:

 1. `cmd.exe`
 2. `cd C:\Users\User\Desktop\exelua\`
 3. `exelua -c C:\Users\User\Desktop\file-state-launcher\src\init.lua file-state-launcher.exe`



## License
*Copyright (C) 2025 nyations
This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
any later version.*
