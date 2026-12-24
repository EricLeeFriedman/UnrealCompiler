; A number that is loaded and wanted with its sign in more bits as well is loaded that way, once. One that is also wanted with zeroes above it is not.
; bytes 1: 4c6309
target triple = "x86_64-pc-windows-msvc"
@list = global [4 x i32] [i32 -2, i32 3, i32 40, i32 -500]
@bytes = global [4 x i8] c"\FE\03\80\7F"
@words = global [2 x i16] [i16 -300, i16 300]
@sum = global i64 0

define i64 @at_count(ptr %a, i32 %m) noinline {
  %n = load i32, ptr %a
  %c = icmp sgt i32 %n, %m
  br i1 %c, label %in, label %out
in:
  %w = sext i32 %n to i64
  %q = getelementptr i32, ptr %a, i64 %w
  %v = load i32, ptr %q
  %x = sext i32 %v to i64
  ret i64 %x
out:
  ret i64 0
}
define i64 @byte(ptr %a) noinline {
  %n = load i8, ptr %a
  store i8 0, ptr @sum
  %w = sext i8 %n to i64
  %v = sext i8 %n to i32
  %u = zext i32 %v to i64
  %c = icmp ult i8 %n, 128
  %s = select i1 %c, i64 1, i64 2
  %t = add i64 %w, %u
  %r = add i64 %t, %s
  ret i64 %r
}
define i64 @both(ptr %a) noinline {
  %n = load i32, ptr %a
  %m = add i32 %n, 1
  store i32 %m, ptr @sum
  %w = sext i32 %n to i64
  %u = zext i32 %n to i64
  %r = add i64 %w, %u
  ret i64 %r
}
define i32 @word(ptr %a, i32 %k) noinline {
  %n = load i16, ptr %a
  store i16 7, ptr %a
  %w = sext i16 %n to i32
  %d = sdiv i32 %w, %k
  %h = lshr i16 %n, 8
  %z = zext i16 %h to i32
  %r = add i32 %d, %z
  ret i32 %r
}
define i32 @main() {
  %a = getelementptr i8, ptr @list, i64 4
  %r0 = call i64 @at_count(ptr %a, i32 2)
  %ok0 = icmp eq i64 %r0, 0
  store i32 2, ptr %a
  %r1 = call i64 @at_count(ptr %a, i32 1)
  %ok1 = icmp eq i64 %r1, -500
  %r2 = call i64 @byte(ptr @bytes)
  %ok2 = icmp eq i64 %r2, 4294967294
  %r3 = call i64 @both(ptr @list)
  %ok3 = icmp eq i64 %r3, 4294967292
  %r4 = call i32 @word(ptr @words, i32 -3)
  %ok4 = icmp eq i32 %r4, 354
  %s1 = and i1 %ok1, %ok2
  %s2 = and i1 %ok3, %ok4
  %s = and i1 %s1, %s2
  %e = select i1 %s, i32 0, i32 1
  ret i32 %e
}
