// The frontend's precompiled headers: an image of the preprocessor's and the parser's memory
// once they have read a translation unit's predefines and forced includes (the shared PCH
// header a module's compiles all start with), which another process reads back at the same
// addresses and goes on from with its own main file.
//
// The memory is every arena placed (arena_place_begin) while the frontend's state was set up:
// the session's files and identifiers, the preprocessor's, the parser's and the keyword
// table's, and the "roots" arena that holds those structs themselves. A process that makes the
// same arenas in the same order has them at the same addresses, so every pointer in the image
// is right as it is. The image is mapped there rather than read, so a compile reads only the
// pages it touches. Pointers into the program itself (string literals) are right too where the
// program is loaded at its preferred address, which the programs that use images are linked to
// be (/DYNAMICBASE:NO, -no-pie); the image says which program made it, and is not used by
// another.
//
// The file: the header and the arena records, then each arena's bytes at a multiple of
// kPchAlign.
#pragma once

#include "base/core.h"
#include "pp/pp.h"

namespace uc {

// Where the placed arenas start: far from where the OS puts anything of its own.
inline constexpr u64 kPchBase = 0x0000200000000000ull;

// Each arena's bytes start at a multiple of this in the file and are padded to one, so that
// they can be mapped where the arena is (os_map_file_at).
inline constexpr u64 kPchAlign = kilobytes(64);

struct PchHeader {
    char magic[8];        // "UCPCH05"
    u64 program;          // pch_program() of the program that wrote it, which must be the reader's
    u64 key;              // what the prefix depends on (pch_key)
    u64 stamp;            // the writer's: the reader must ask for the same (see pch_write)
    u32 arenas;           // how many arena records follow: (base, pos, offset in the file)
    u32 prefix_includes;  // PpOptions::prefix_includes it was made with
    u32 date_time;        // the prefix expanded __DATE__ or __TIME__: they are part of the key
    u32 reserved;
};
UC_ASSERT_PLAIN_DATA(PchHeader);

// What the prefix depends on. Made with every forced include (`prefix_includes` 0): every
// option but the main file. Made with the first `prefix_includes` of them, the shared PCH
// header (as MSVC's /Yu checks a PCH): the predefines, the packing, the language, those forced
// includes and the working directory they are named from, but not the search directories,
// which are the job's own for the rest; the headers of the prefix were found as the job that
// made it found them. __DATE__ and __TIME__ only if the prefix expanded them (`date_time`):
// each compile has its own.
u64 pch_key(const PpOptions& options, u32 pack, u32 prefix_includes, bool date_time);

// This program, as an image records it: where it is loaded and which build it is
// (os_program_stamp), so that an image another build of the program made is not used, while one
// that a copy of the same program made on another machine (a build agent's) is.
u64 pch_program();

// Writes the placed arenas to `path`. `pp` is the preprocessor that read the prefix (with
// `options`), for what its key depends on. `stamp` ties the image to something else the writer
// makes, such as a file that names the image: the key says which compiles the prefix is for,
// not which contents of its headers it was made from, so an image that outlives the file it goes
// with must not be taken for the new one's.
bool pch_write(const char* path, const Pp* pp, const PpOptions& options, u32 pack, u64 stamp);

// Puts the image at `path` in place of the placed arenas, if it was made for a compile with
// `options` and `pack`, and `stamp`, by this program with the same arenas: each arena's bytes are mapped
// where it is, copy-on-write, so a page is read from the file only when it is touched. False,
// with nothing changed, if not; false with the arenas lost (`*torn`) if the mapping fails half
// way.
bool pch_read(const char* path, const PpOptions& options, u32 pack, u64 stamp, bool* torn);

// True if the file at `path` is an image that another build of this program wrote (or one in an
// earlier format): pch_read turns it down for every compile, and this build would make it again.
// False for an image of this build's, and for a file that is not an image at all or is missing.
bool pch_from_other_program(const char* path);

// Gives back the memory of every placed arena, after pch_read put an image there: the views of
// the file and what the compile added after them. The structs that the image holds go with it,
// so nothing of the state it was part of (its Pp, Parser, PpSession) may be used or destroyed
// after this.
void pch_release();

}  // namespace uc
