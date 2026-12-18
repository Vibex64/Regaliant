# Building from source

[Back to the main page](../README.md)

1. Install Rust with rustup (the x86_64-pc-windows-msvc toolchain) and the Visual Studio Build Tools with the C++ workload.
2. Run `scripts\upscalers.ps1` once. It downloads the upscalers' libraries (FSR, XeSS and NVIDIA Streamline) with their licenses into `local-data\upscalers` and checks their signatures. NVIDIA's own DLSS file is never packaged.
3. Run `scripts\package.ps1`. It builds both programs with the release settings and writes `dist\Regaliant-<version>.zip`. `-NoUpscalers` leaves the upscalers out.

`scripts\cargo.ps1 build --release` builds the programs without packaging them. The game itself is never part of the build. The programs read it from the folder you choose in the launcher.

## Build for this PC

Run `scripts\package.ps1 -NativeCpu -NoUpscalers` on the PC that will run the game.
The launcher and runtime use Rust's `target-cpu=native`, ThinLTO, eight codegen units
and up to six Cargo jobs. The unsigned archive is `dist\Regaliant-<version>-native.zip`.
It can require CPU instructions missing on other PCs. Use the default build for distribution.
The native option cannot be combined with `-NoBuild` or `-Pgo`.

### Optional 6 GB VRAM experiment

Close the launcher and run `Regaliant-6GB.cmd` from the native package.
This starts the launcher with earlier texture eviction for this process tree only.
Pressure starts above 82% of the reported video memory budget and ends at 77%.
Below 68% the cache has room to retain unused images. These are thresholds, not hard limits.
Compare the same route and graphics settings with a normal launcher start (90/85/75%).
Watch game FPS before frame generation, 1% lows, and VRAM usage in the log.
Earlier eviction can increase texture uploads. Restart normally to restore defaults.
