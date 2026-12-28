// A pull reader for JSON text. It builds no tree: the caller walks the document in order and
// takes the values it wants, which is what lets a UBT action export of several hundred megabytes
// be read with no memory beyond the strings that are kept.
//
//   JsonReader r = {};
//   json_begin(&r, text);
//   Str key = {};
//   json_object_begin(&r);
//   while (json_object_next(&r, arena, &key)) {
//       if (str_eq(key, str_lit("Name"))) json_string(&r, arena, &name);
//       else json_skip(&r);
//   }
//   if (r.error) ...   // one check at the end is enough
//
// Errors are sticky: after the first one every call returns false and reads nothing, and
// `error` says what was wrong at `at`. The reader accepts what JSON writers produce and is not a
// validator: it does not check for duplicate keys or reject every malformed number.
#pragma once

#include "base/arena.h"

namespace uc::exec {

struct JsonReader {
    const char* begin;
    const char* at;
    const char* end;
    const char* error;  // null while everything read so far was well formed
    bool first;         // the container just entered has had no element read yet
};
UC_ASSERT_PLAIN_DATA(JsonReader);

// Starts reading `text`, which must outlive the reader. A UTF-8 byte order mark is skipped.
void json_begin(JsonReader* r, Str text);

// Enter an object or array. The value at the cursor must be one.
bool json_object_begin(JsonReader* r);
bool json_array_begin(JsonReader* r);

// Moves to the next member and returns its key, leaving the cursor at its value, which the
// caller must read or skip. Returns false at the end of the object (which is consumed) or on
// error. The key points into the text when it has no escapes, and into `arena` otherwise.
bool json_object_next(JsonReader* r, Arena* arena, Str* key);
// Moves to the next element. Returns false at the end of the array (consumed) or on error.
bool json_array_next(JsonReader* r);

// Read the value at the cursor. Each fails, with an error, if the value has another type.
// Strings are returned unescaped, as UTF-8: a view into the text when it had no escapes, a copy
// in `arena` otherwise. Not NUL-terminated.
bool json_string(JsonReader* r, Arena* arena, Str* out);
bool json_number(JsonReader* r, double* out);
bool json_bool(JsonReader* r, bool* out);

// Skips the value at the cursor, whatever it is.
bool json_skip(JsonReader* r);

// True if the value at the cursor is a string. Nothing is read.
bool json_is_string(JsonReader* r);

// True if the value at the cursor is `null`; it is consumed. Otherwise nothing is read.
bool json_null(JsonReader* r);

// Byte offset of the cursor, for error messages.
inline u64 json_offset(const JsonReader* r) { return static_cast<u64>(r->at - r->begin); }

}  // namespace uc::exec
