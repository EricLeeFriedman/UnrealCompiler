; expect: 0
; optimized bytes 1: 488b11488b4108448b411049c1e002488bc8
; optimized bytes 1: 488d0c3e488bd34c8bc7
; Memory that is copied by a call of memcpy: what that takes is loaded right into its registers, and values that end there may be in
; registers that it changes. And one whose arguments arrive in each other's places.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

%part = type { ptr, ptr, i32 }
@from = global [24 x i8] c"abcdefghijklmnopqrstuvw\00"
@to = global [24 x i8] zeroinitializer
@part = global %part { ptr @from, ptr @to, i32 5 }

define void @copy(ptr %p) noinline {
  %s = load ptr, ptr %p, align 8
  %q = getelementptr i8, ptr %p, i64 8
  %d = load ptr, ptr %q, align 8
  %r = getelementptr i8, ptr %p, i64 16
  %n = load i32, ptr %r, align 8
  %w = zext i32 %n to i64
  %b = shl i64 %w, 2
  call void @llvm.memcpy.p0.p0.i64(ptr %d, ptr %s, i64 %b, i1 false)
  ret void
}

define i64 @turned(i64 %n, ptr %d, ptr %s, i64 %k) noinline {
  call void @llvm.memmove.p0.p0.i64(ptr %d, ptr %s, i64 %n, i1 false)
  %at = getelementptr i8, ptr %d, i64 %k
  %t = trunc i64 %n to i8
  call void @llvm.memset.p0.i64(ptr %at, i8 %t, i64 %k, i1 false)
  ret i64 %n
}

define i32 @main() {
  call void @copy(ptr @part)
  %a = load i32, ptr getelementptr (i8, ptr @to, i64 16), align 4
  %a.bad = icmp ne i32 %a, 1953722993
  %b = load i32, ptr getelementptr (i8, ptr @to, i64 20), align 4
  %b.bad = icmp ne i32 %b, 0
  %n = call i64 @turned(i64 7, ptr getelementptr (i8, ptr @to, i64 1), ptr @to, i64 3)
  %n.bad = icmp ne i64 %n, 7
  %c = load i64, ptr @to, align 8
  %c.bad = icmp ne i64 %c, 7423910239057109345
  %x = or i1 %a.bad, %b.bad
  %y = or i1 %n.bad, %c.bad
  %z = or i1 %x, %y
  %r = zext i1 %z to i32
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
declare void @llvm.memmove.p0.p0.i64(ptr, ptr, i64, i1)
declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)
