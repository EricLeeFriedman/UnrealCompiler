; A bool in memory is asked for, and in the way taken then again, once as a number of one bit and once by its lowest bit.
; gone: call void @wrong
; count 2: ^  br i1
; count 1: fence syncscope\("singlethread"\) seq_cst
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@failed = internal global i32 0
@seen = internal global i32 0
@bools = internal global [2 x i8] [i8 1, i8 0]

define internal void @wrong() noinline {
  store volatile i32 1, ptr @failed
  ret void
}
define internal void @look(ptr %p) noinline {
  %a = load i8, ptr %p
  %t = trunc i8 %a to i1
  br i1 %t, label %is, label %not
is:
  %low = and i8 %a, 1
  %again = icmp ne i8 %low, 0
  br i1 %again, label %good, label %bad
bad:
  call void @wrong()
  br label %good
good:
  store volatile i32 7, ptr @seen
  br label %end
not:
  store volatile i32 9, ptr @seen
  br label %end
end:
  ret void
}
define internal void @look.too(ptr %p) noinline {
  %a = load i8, ptr %p
  %low = and i8 %a, 1
  %first = icmp eq i8 %low, 0
  br i1 %first, label %not, label %is
is:
  %t = trunc i8 %a to i1
  br i1 %t, label %good, label %bad
bad:
  call void @wrong()
  br label %good
good:
  fence syncscope("singlethread") seq_cst
  store volatile i32 7, ptr @seen
  br label %end
not:
  store volatile i32 9, ptr @seen
  br label %end
end:
  ret void
}
define i32 @main() {
  %q = getelementptr i8, ptr @bools, i64 1
  call void @look(ptr @bools)
  %a = load volatile i32, ptr @seen
  call void @look(ptr %q)
  %b = load volatile i32, ptr @seen
  call void @look.too(ptr @bools)
  %c = load volatile i32, ptr @seen
  call void @look.too(ptr %q)
  %d = load volatile i32, ptr @seen
  %b1 = mul i32 %b, 10
  %c1 = mul i32 %c, 100
  %d1 = mul i32 %d, 1000
  %s1 = add i32 %a, %b1
  %s2 = add i32 %s1, %c1
  %s3 = add i32 %s2, %d1
  %f = load volatile i32, ptr @failed
  %s4 = add i32 %s3, %f
  %no = icmp ne i32 %s4, 9797
  %r = zext i1 %no to i32
  ret i32 %r
}
