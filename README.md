# FDS BIOS ROM Disassembly

Brand new disassemblies of all 3 official Famicom Disk System BIOS ROM revisions.

## Disclaimers

The disassembled files will never be hosted on this repo, as the BIOS includes a substantial amount of copyrighted assets (e.g. graphics, sound data, etc.). This repo is intended for academic/research purposes only.

The disassemblies generated here are not fully annotated, primarily due to the amount of work that would be required to include annotations in DA65 configs. Please consult the [NESdev Wiki article](https://www.nesdev.org/wiki/FDS_BIOS) and the previous BIOS disassembly found in [Brad Taylor's reference](https://nesdev.org/FDS%20technical%20reference.txt) for more detailed information.

## Generating the disassemblies

1. Install the [CC65](https://cc65.github.io) suite. Make sure to add the binaries to `PATH`.
2. Clone this repo.
3. Acquire the BIOS ROMs by legal means, and place them in the repo directory.
4. Run the appropriate DA65 commands for each BIOS revision, as shown below.

### DA65 commands

- Rev. 01 (CRC32 = `1C7AE5D5`): `da65 -i disksys_01.cfg -o disksys_01.s disksys_01.rom`
- Rev. 01A (CRC32 = `5E607DCF`): `da65 -i disksys.cfg -o disksys_01A.s disksys_01A.rom`
- Rev. 02 (CRC32 = `4DF24A6C`): `da65 -i disksys.cfg -o disksys_02.s disksys_02.rom`

01A and 02 use the same DA65 config file, as only the graphics data differs between the two. 01 requires its own config file due to differing routine/data offsets.

## Diffing

The primary motivation for creating this disassembly was to allow code comparisons between BIOS revisions. 

A Unix shell script is provided to automate the disassembly & diffing process. It should be possible to adapt it to a Windows batch script using either Git Bash's `diff` tool or Windows' `FC` tool - that is left up to the user.

## Reassembling the files

Run the following CL65 command, replacing `in.s` with the disassembled file and `out.bin` with the desired output file: `cl65 -t none -C disksys_link.cfg -o out.bin in.s`

(`-t none` is required in order to avoid using CL65's default C64 target, which affects the ASCII encoding)

## Acknowledgements

The FDS BIOS was programmed by Takao Sawano of Nintendo R&D2, as indicated by the hidden credits screen.

The Famicom and FDS trademarks are owned by Nintendo Co. Ltd.

This disassembly was built upon work from the following:
- Brad Taylor, who created the previous BIOS disassembly using Tennessee Carmel-Veilleux's DCC6502 disassembler
- CC65 contributors (I wish I had known about DA65's features sooner!)
- The NESdev Wiki, Forums, and Discord

