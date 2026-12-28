; A number of 32 bits that is known, though not written as a constant, and widened with zeroes is not negative in 64 bits: the branch goes to %x.
target triple = "x86_64-pc-windows-msvc"
define i32 @by_or() noinline {
  %a = or i32 -1, 1
  %z = zext i32 %a to i64
  %c = icmp sge i64 %z, 254
  br i1 %c, label %x, label %y
x:
  ret i32 0
y:
  ret i32 1
}
define i32 @by_phi(i1 %b) noinline {
  br i1 %b, label %l, label %r
l:
  br label %j
r:
  br label %j
j:
  %a = phi i32 [ -5, %l ], [ -5, %r ]
  %z = zext i32 %a to i64
  %c = icmp slt i64 %z, 0
  br i1 %c, label %x, label %y
x:
  ret i32 2
y:
  ret i32 0
}
define i32 @main() {
  %a = call i32 @by_or()
  %b = call i32 @by_phi(i1 true)
  %r = or i32 %a, %b
  ret i32 %r
}
