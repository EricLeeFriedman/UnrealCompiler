; A compare whose answer is kept and that is jumped on right after: the jump reads the flags, which are there, and not the answer.
; The register for the answer is zeroed with a mov, which leaves them.
; bytes 1: 3bca41b900000000410f9cc17d07
; bytes 0: 41f6c101
target triple = "x86_64-pc-windows-msvc"

declare void @llvm.donothing()

define i32 @kept(i32 %a, i32 %b, ptr %to) noinline {
  %less = icmp slt i32 %a, %b
  br i1 %less, label %one, label %two
one:
  store i32 7, ptr %to
  br label %two
two:
  %n = zext i1 %less to i32
  %r = add i32 %n, 4
  ret i32 %r
}

define i32 @main() {
  %m = alloca i32
  store i32 1, ptr %m
  %a = call i32 @kept(i32 4, i32 4, ptr %m)
  %x = load i32, ptr %m
  %b = call i32 @kept(i32 -4, i32 4, ptr %m)
  %y = load i32, ptr %m
  %1 = icmp ne i32 %a, 4
  %2 = icmp ne i32 %x, 1
  %3 = icmp ne i32 %b, 5
  %4 = icmp ne i32 %y, 7
  %5 = or i1 %1, %2
  %6 = or i1 %3, %4
  %7 = or i1 %5, %6
  %r = zext i1 %7 to i32
  ret i32 %r
}
