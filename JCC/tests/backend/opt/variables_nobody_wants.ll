; Variables nothing refers to are not in the object, nor is what only they refer to; what something outside may look for is.
; gone: @unused = linkonce_odr
; gone: @points_at_unused = internal
; gone: define .*@only_in_a_table
; gone: @table_of_dead = internal
; gone: @one_of_a_circle = internal
; want: @used = internal
; want: @reached = internal
; want: @seen_outside = dso_local constant i32 7
; want: @kept_by_list = internal
; want: @in_a_section = internal
; want: @with_a_member = linkonce_odr
; want: @goes_along = internal
; want: @through_a_difference = internal
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$unused = comdat any
$with_a_member = comdat any

@unused = linkonce_odr dso_local constant [4 x i32] [i32 1, i32 2, i32 3, i32 4], comdat, align 16
@points_at_unused = internal constant ptr @unused
@table_of_dead = internal constant [2 x ptr] [ptr @only_in_a_table, ptr @points_at_unused]
@one_of_a_circle = internal global ptr @other_of_a_circle
@other_of_a_circle = internal global ptr @one_of_a_circle
@reached = internal constant i32 40
@used = internal constant ptr @reached
@seen_outside = dso_local constant i32 7
@kept_by_list = internal global i32 8
@in_a_section = internal global i32 9, section ".mine$b"
@with_a_member = linkonce_odr dso_local global i32 1, comdat
@goes_along = internal global i32 5, comdat($with_a_member)
@through_a_difference = internal constant i32 11
@differences = internal constant [1 x i32] [i32 trunc (i64 sub (i64 ptrtoint (ptr @through_a_difference to i64), i64 ptrtoint (ptr @differences to i64)) to i32)]
@llvm.used = appending global [1 x ptr] [ptr @kept_by_list], section "llvm.metadata"

define internal i32 @only_in_a_table() {
  ret i32 1
}

define dso_local i32 @main(i32 %n) {
entry:
  %p = load volatile ptr, ptr @used
  %a = load volatile i32, ptr %p
  %w = load volatile i32, ptr @with_a_member
  %d = load volatile i32, ptr @differences
  %wide = sext i32 %d to i64
  %at = getelementptr i8, ptr @differences, i64 %wide
  %t = load volatile i32, ptr %at
  %s = add i32 %a, %w
  %u = add i32 %s, %t
  %r = sub i32 %u, 52
  ret i32 %r
}
