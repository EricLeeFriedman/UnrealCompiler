// What earlier builds of a build.ninja did: for each file a command made, which command, when, and the
// files the compiler said it read (docs/ninja.md). It is `.ucc_ninja_log` in the build's directory, and
// does the work of Ninja's own .ninja_log and .ninja_deps, which are left alone.
//
// The file only grows during a build: each command that ends appends its records with one write, so a
// build that is stopped loses nothing it finished. A record that was cut short ends the reading there.
// (It holds values of base/hash.h. If those change, every record is refused, which builds everything again.)
#pragma once

#include "exec/ninja_file.h"

namespace uc::exec {

struct NinjaRecord {
    u64 command;      // hash of the command
    u64 started;      // when the command started, as file_clock gives it
    u64 output_time;  // the output's last write time when it had ended
    u32 wall_ms;
    u32 peak_mb;
    Range deps;       // in NinjaLog::deps: the nodes of the files it said it read
    bool has_deps;    // it said so, even if there were none
};
UC_ASSERT_PLAIN_DATA(NinjaRecord);

struct NinjaLog {
    Arena arena;
    Str path;
    Array<NinjaRecord> records;  // element 0 is unused
    Array<u32> by_node;          // per node: its record, or 0
    Array<u32> deps;
    Array<u32> file_ids;         // per node: its number in the file, or 0
    u32 file_id_count;
    u64 file_size;               // as the last write left it
    u32 dead;                    // records in the file that later ones replaced
    bool started;                // the file is there and good, so records can be added to it
};
UC_ASSERT_PLAIN_DATA(NinjaLog);

// Reserves memory. The log must be all-zero.
bool ninja_log_init(NinjaLog* log, Str path);
void ninja_log_destroy(NinjaLog* log);

// Reads the log, adding the files it names to `file`. A log that is missing, or not one, is empty.
void ninja_log_load(NinjaLog* log, NinjaFile* file);

// The record of a node, or null.
const NinjaRecord* ninja_log_find(const NinjaLog* log, u32 node);

// Adds a record for each of `outputs`, whose `record.output_time`s are `times`, to the file and to the log.
// `deps` belongs to the first of them. False if the file cannot be written. If something else changed the file
// meanwhile (a command that runs CMake, which runs `-t cleandead`), it is written again from this log first.
bool ninja_log_add(NinjaLog* log, NinjaFile* file, Arena* scratch, Slice<u32> outputs, Slice<u64> times, NinjaRecord record,
                   Slice<u32> deps);

// Writes the file again with only the records that count. With none, the file is deleted.
bool ninja_log_rewrite(NinjaLog* log, NinjaFile* file, Arena* scratch);

}  // namespace uc::exec
