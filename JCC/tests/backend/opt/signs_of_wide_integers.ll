; The sign of an integer of more than 64 bits is not one of the 64 that are looked at. The exit status is the check that failed.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

define internal i64 @widened(i64 %n) noinline {
  %a = sext i64 %n to i65
  %b = shl i65 %a, 1
  %c = sext i65 %b to i100
  %d = lshr i100 %c, 90
  %e = trunc i100 %d to i64
  ret i64 %e
}

define internal i64 @cut(i64 %n) noinline {
  %a = zext i64 %n to i100
  %b = shl i100 %a, 5
  %c = trunc i100 %b to i65
  %d = sext i65 %c to i100
  %e = lshr i100 %d, 90
  %f = trunc i100 %e to i64
  ret i64 %f
}

define i32 @main() {
  %a = call i64 @widened(i64 -5)
  %a.ok = icmp eq i64 %a, 1023
  br i1 %a.ok, label %second, label %bad1
second:
  %b = call i64 @cut(i64 576460752303423488)
  %b.ok = icmp eq i64 %b, 1023
  br i1 %b.ok, label %third, label %bad2
third:
  %c = call i64 @cut(i64 1152921504606846976)
  %c.ok = icmp eq i64 %c, 0
  br i1 %c.ok, label %good, label %bad3
good:
  ret i32 0
bad1:
  ret i32 1
bad2:
  ret i32 2
bad3:
  ret i32 3
}
