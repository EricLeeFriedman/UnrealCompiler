; An object is filled with zeroes and its constructor puts them there again, or something else: what is a zero already is
; not stored, and what is loaded from there is one; but not once something was written there, or may have been.
; count 3: call void @llvm.memset
; count 3: ^  store i32 0
; count 1: ^  store ptr null
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

define internal void @fill(ptr %p) noinline {
  store volatile i64 -1, ptr %p
  %q = getelementptr i8, ptr %p, i64 8
  store volatile i64 -1, ptr %q
  ret void
}
define internal i64 @sum(ptr %p) noinline {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %n, %loop ]
  %s = phi i64 [ 0, %entry ], [ %t, %loop ]
  %a = getelementptr i32, ptr %p, i64 %i
  %x = load volatile i32, ptr %a
  %w = zext i32 %x to i64
  %m = mul i64 %s, 3
  %t = add i64 %m, %w
  %n = add i64 %i, 1
  %e = icmp eq i64 %n, 14
  br i1 %e, label %end, label %loop
end:
  ret i64 %t
}

; 56 bytes: all zeroes, a member of 24 filled again by itself, then pointers and numbers. (No store of a zero is left.)
define internal i32 @make(ptr %p, i32 %x) noinline {
  call void @llvm.memset.p0.i64(ptr %p, i8 0, i64 56, i1 false)
  %b = getelementptr i8, ptr %p, i64 16
  call void @llvm.memset.p0.i64(ptr %b, i8 0, i64 24, i1 false)
  store ptr null, ptr %b
  %c = getelementptr i8, ptr %p, i64 24
  store i32 0, ptr %c
  %d = getelementptr i8, ptr %p, i64 28
  store i32 %x, ptr %d
  %e = getelementptr i8, ptr %p, i64 32
  store double 0.0, ptr %e
  %f = getelementptr i8, ptr %p, i64 12
  store i32 0, ptr %f
  %g = getelementptr i8, ptr %p, i64 52
  %z = load i32, ptr %g
  ret i32 %z
}
; What was written over: the number, and beside it. (The last store is of a zero that is still there.)
define internal void @over(ptr %p, i32 %x) noinline {
  call void @llvm.memset.p0.i64(ptr %p, i8 0, i64 56, i1 false)
  %a = getelementptr i8, ptr %p, i64 20
  store volatile i64 -1, ptr %a
  store volatile i32 0, ptr %a
  %b = getelementptr i8, ptr %p, i64 24
  store i32 0, ptr %b
  %c = getelementptr i8, ptr %p, i64 28
  store i32 0, ptr %c
  ret void
}
; Something that has the address wrote in between.
define internal void @between(ptr %p) noinline {
  call void @llvm.memset.p0.i64(ptr %p, i8 0, i64 56, i1 false)
  call void @fill(ptr %p)
  store ptr null, ptr %p
  %a = getelementptr i8, ptr %p, i64 8
  store i32 0, ptr %a
  %d = getelementptr i8, ptr %p, i64 16
  store i32 0, ptr %d
  ret void
}
define i32 @main() {
  %o = alloca [64 x i8], align 16
  %z = call i32 @make(ptr %o, i32 7)
  %a = call i64 @sum(ptr %o)
  call void @over(ptr %o, i32 5)
  %b = call i64 @sum(ptr %o)
  call void @between(ptr %o)
  %c = call i64 @sum(ptr %o)
  %z1 = zext i32 %z to i64
  %a1 = mul i64 %a, 5
  %b1 = mul i64 %b, 7
  %s1 = add i64 %z1, %a1
  %s2 = add i64 %s1, %b1
  %s3 = add i64 %s2, %c
  %bad = icmp ne i64 %s3, 253613523827970
  %r = zext i1 %bad to i32
  ret i32 %r
}
