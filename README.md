# UPM - helloworld

Example and initial package for building to UPM.
Clone it, then create your project here, run `$ upm-build release`

# Short tutorial

There is some very important files:
- [`METADATA.json`](./METADATA.json) * - has main metadata like name, version, filemap and other
- [`PREINSTALL.sh`](./PREINSTALL.sh) and [`POSTINSTALL.sh`](./POSTINSTALL.sh) - files that run before and after installing a package
- [`PREREMOVE.sh`](./PREREMOVE.sh) and [`POSTREMOVE.sh`](./POSTREMOVE.sh) - files that run before and after removing a package
- [`REINSTALL.sh`](./REINSTALL.sh) - runs on upgrade or reinstall, useful if breaks stability of package
- [`BUILD.sh`](./BUILD.sh) - creates and builds the root files, then puts that in `ROOT.tar.zstd`

> \![NOTE]
> * - Don't rename this ever

# First steps

1. Clone repo - `$ git clone https://github.com/OpenspaceOS/helloworld.git my-project`
2. Edit main scripts - they're listed in [short tutorial](#short-tutorial)
3. Put your program here - src files or libraries
4. Run build - `$ ./BUILD.sh`
5. Create .upf file - put main scripts, `METADATA.json` and `ROOT.tar.zstd` in `upf/` directory, then let `$ upm-build` create a `.upf` file that you can distribute
