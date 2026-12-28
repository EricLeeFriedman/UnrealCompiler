; expect: 0
; A number of 32 bits that is divided by 1 stays what it is, but what is above it in the register has to be zero when 64 bits are
; read next. A sign-extended one has its sign there.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@small = global i16 -1, align 2

define i64 @divided(ptr %p) noinline {
  %a = load i16, ptr %p, align 2
  %b = sext i16 %a to i32
  %c = udiv i32 %b, 1
  %d = zext i32 %c to i64
  ret i64 %d
}

define i64 @rest(ptr %p) noinline {
  %a = load i16, ptr %p, align 2
  %b = sext i16 %a to i32
  %c = urem i32 %b, 1
  %d = zext i32 %c to i64
  ret i64 %d
}

define i32 @main() {
  %x = call i64 @divided(ptr @small)
  %y = call i64 @rest(ptr @small)
  %bad1 = icmp ne i64 %x, 4294967295
  %bad2 = icmp ne i64 %y, 0
  %b1 = zext i1 %bad1 to i32
  %b2 = select i1 %bad2, i32 2, i32 0
  %all = or i32 %b1, %b2
  ret i32 %all
}
