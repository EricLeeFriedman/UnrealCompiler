; What LLVM's optimizer makes of ~address and of numbers less that: `xor` with -1 is -1 less the address.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@a = internal global [4 x i64] zeroinitializer
@b = internal global i64 0

define internal i64 @number(ptr noundef %p) noinline {
  %n = ptrtoint ptr %p to i64
  ret i64 %n
}

define internal i64 @turned() noinline {
  ret i64 xor (i64 ptrtoint (ptr @a to i64), i64 -1)
}

define internal i64 @turned_further_in() noinline {
  ret i64 xor (i64 -1, i64 ptrtoint (ptr getelementptr (i8, ptr @a, i64 24) to i64))
}

define internal i32 @turned_and_cut() noinline {
  ret i32 xor (i32 trunc (i64 ptrtoint (ptr @a to i64) to i32), i32 -1)
}

define internal ptr @one_past() noinline {
  ret ptr inttoptr (i64 sub (i64 0, i64 xor (i64 ptrtoint (ptr @a to i64), i64 -1)) to ptr)
}

define internal i64 @the_other_less_one() noinline {
  ret i64 add (i64 ptrtoint (ptr @b to i64), i64 xor (i64 ptrtoint (ptr @a to i64), i64 -1))
}

define internal i64 @the_other_less_one_turned_around() noinline {
  ret i64 add (i64 xor (i64 ptrtoint (ptr @a to i64), i64 -1), i64 ptrtoint (ptr @b to i64))
}

define dso_local i32 @main() {
  %a = call i64 @number(ptr @a)
  %b = call i64 @number(ptr @b)
  %not = xor i64 %a, -1
  %in = add i64 %a, 24
  %not.in = xor i64 %in, -1
  %cut = trunc i64 %not to i32
  %past = add i64 %a, 1
  %less = add i64 %b, %not
  %r1 = call i64 @turned()
  %c1 = icmp ne i64 %r1, %not
  %r2 = call i64 @turned_further_in()
  %c2 = icmp ne i64 %r2, %not.in
  %r3 = call i32 @turned_and_cut()
  %c3 = icmp ne i32 %r3, %cut
  %p4 = call ptr @one_past()
  %r4 = call i64 @number(ptr %p4)
  %c4 = icmp ne i64 %r4, %past
  %r5 = call i64 @the_other_less_one()
  %c5 = icmp ne i64 %r5, %less
  %r6 = call i64 @the_other_less_one_turned_around()
  %c6 = icmp ne i64 %r6, %less
  %e1 = zext i1 %c1 to i32
  %e2 = select i1 %c2, i32 2, i32 0
  %e3 = select i1 %c3, i32 4, i32 0
  %e4 = select i1 %c4, i32 8, i32 0
  %e5 = select i1 %c5, i32 16, i32 0
  %e6 = select i1 %c6, i32 32, i32 0
  %s1 = or i32 %e1, %e2
  %s2 = or i32 %s1, %e3
  %s3 = or i32 %s2, %e4
  %s4 = or i32 %s3, %e5
  %s5 = or i32 %s4, %e6
  ret i32 %s5
}
