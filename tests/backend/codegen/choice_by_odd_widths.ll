; A choice by a comparison of integers that must be widened first, where every argument has a register that it keeps: there
; are few registers left. The exit status is the check that failed.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

define internal i32 @signed(i25 %a, i25 %b, i32 %c, i32 %d) noinline {
  %x = icmp slt i25 %a, %b
  %p = select i1 %x, i32 0, i32 %c
  %m = mul i32 %p, %c
  ret i32 %m
}

define internal i32 @unsigned(i32 %c, i25 %a, i32 %d, i25 %b) noinline {
  %x = icmp ugt i25 %a, %b
  %p = select i1 %x, i32 %d, i32 7
  %m = mul i32 %p, %c
  %n = add i32 %m, %d
  ret i32 %n
}

define internal i64 @constants(i45 %a, i45 %b, i64 %c, i64 %d) noinline {
  %x = icmp sle i45 %a, %b
  %p = select i1 %x, i64 100, i64 200
  %m = mul i64 %p, %c
  %n = add i64 %m, %d
  %w = sext i45 %b to i64
  %o = add i64 %n, %w
  %v = sext i45 %a to i64
  %q = add i64 %o, %v
  ret i64 %q
}

define i32 @main() {
  %a = call i32 @signed(i25 -3, i25 2, i32 5, i32 1)
  %a.ok = icmp eq i32 %a, 0
  br i1 %a.ok, label %second, label %bad1
second:
  %b = call i32 @signed(i25 2, i25 -3, i32 5, i32 1)
  %b.ok = icmp eq i32 %b, 25
  br i1 %b.ok, label %third, label %bad2
third:
  %c = call i32 @unsigned(i32 3, i25 -1, i32 10, i25 4)
  %c.ok = icmp eq i32 %c, 40
  br i1 %c.ok, label %fourth, label %bad3
fourth:
  %d = call i32 @unsigned(i32 3, i25 4, i32 10, i25 -1)
  %d.ok = icmp eq i32 %d, 31
  br i1 %d.ok, label %fifth, label %bad4
fifth:
  %e = call i64 @constants(i45 -9, i45 4, i64 2, i64 1)
  %e.ok = icmp eq i64 %e, 196
  br i1 %e.ok, label %sixth, label %bad5
sixth:
  %f = call i64 @constants(i45 4, i45 -9, i64 2, i64 1)
  %f.ok = icmp eq i64 %f, 396
  br i1 %f.ok, label %good, label %bad6
good:
  ret i32 0
bad1:
  ret i32 1
bad2:
  ret i32 2
bad3:
  ret i32 3
bad4:
  ret i32 4
bad5:
  ret i32 5
bad6:
  ret i32 6
}
