; expect: 0
; count 1: load ptr, ptr @names
; count 2: load ptr, ptr @others
; What compares strings or looks through them writes nothing, so what was loaded before is known after it, and in the next round of a
; loop. What a function that is not known does may be anything.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@one = internal constant [4 x i8] c"one\00"
@two = internal constant [4 x i8] c"two\00"
@table = global [2 x ptr] [ptr @one, ptr @two]
@names = global ptr @table
@others = global ptr @table

declare i32 @strcmp(ptr, ptr)
declare i32 @memcmp(ptr, ptr, i64)
declare i64 @strlen(ptr)
declare ptr @strchr(ptr, i32)
declare i32 @puts(ptr)

define i64 @find(ptr %what) noinline {
entry:
  %n = call i64 @strlen(ptr %what)
  br label %head
head:
  %at = phi i64 [ 0, %entry ], [ %next, %more ]
  %rows = load ptr, ptr @names
  %place = getelementptr ptr, ptr %rows, i64 %at
  %x = load ptr, ptr %place
  %c = call i32 @strcmp(ptr %x, ptr %what)
  %d = call i32 @memcmp(ptr %x, ptr %what, i64 %n)
  %e = call ptr @strchr(ptr %x, i32 111)
  %f = icmp eq ptr %e, null
  %g = or i32 %c, %d
  %same = icmp eq i32 %g, 0
  br i1 %same, label %found, label %more
more:
  %next = add i64 %at, 1
  %done = icmp eq i64 %next, 2
  br i1 %done, label %out, label %head
found:
  %r = select i1 %f, i64 9, i64 %at
  ret i64 %r
out:
  ret i64 -1
}

define i32 @not_known(ptr %what) noinline {
  %a = load ptr, ptr @others
  %b = call i32 @puts(ptr %what)
  %c = load ptr, ptr @others
  %d = icmp ne ptr %a, %c
  %r = zext i1 %d to i32
  ret i32 %r
}

define i32 @main() {
  %a = call i64 @find(ptr @two)
  %b = call i32 @not_known(ptr @one)
  %c = trunc i64 %a to i32
  %d = sub i32 %c, 1
  %r = or i32 %d, %b
  ret i32 %r
}
