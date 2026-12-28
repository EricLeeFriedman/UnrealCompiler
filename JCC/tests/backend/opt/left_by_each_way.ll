; What each way to a block has left in memory is known there, as a phi: the size of an array that had to grow first is not
; read back. Two ways that left the same have no phi, and what one of them does not know is read.
; want: @add.*\n(?:.*\n)*?.*phi i32 \[ %v[0-9]+, %b[0-9]+ \], \[ %v[0-9]+, %b[0-9]+ \]
; count 7: = load i32,
target triple = "x86_64-pc-windows-msvc"
@array = internal global { ptr, i32, i32 } { ptr null, i32 3, i32 3 }, align 8
define internal i32 @grow(ptr %a) noinline {
  %p = getelementptr i8, ptr %a, i64 12
  %cap = load i32, ptr %p
  %more = add i32 %cap, 4
  store i32 %more, ptr %p
  %n = getelementptr i8, ptr %a, i64 8
  %was = load i32, ptr %n
  ret i32 %was
}
define internal i32 @add(ptr %a) noinline {
  %n = getelementptr i8, ptr %a, i64 8
  %size = load i32, ptr %n
  %m = getelementptr i8, ptr %a, i64 12
  %cap = load i32, ptr %m
  %full = icmp eq i32 %size, %cap
  br i1 %full, label %grows, label %fits
grows:
  %r = call i32 @grow(ptr %a)
  store i32 %r, ptr %n
  br label %fits
fits:
  %at = load i32, ptr %n
  %next = add i32 %at, 1
  store i32 %next, ptr %n
  ret i32 %at
}
define internal i32 @unknown(ptr %a, ptr %b, i1 %which) noinline {
  br i1 %which, label %one, label %two
one:
  store i32 5, ptr %a
  br label %end
two:
  store i32 6, ptr %a
  store i32 1, ptr %b
  br label %end
end:
  %v = load i32, ptr %a
  ret i32 %v
}
define i32 @main() {
  %x = call i32 @add(ptr @array)
  %y = call i32 @add(ptr @array)
  %p = getelementptr i8, ptr @array, i64 8
  %z = load i32, ptr %p
  %q = getelementptr i8, ptr @array, i64 12
  %cap = load i32, ptr %q
  %t = alloca i32
  %u = call i32 @unknown(ptr %t, ptr %t, i1 false)
  %w = call i32 @unknown(ptr %t, ptr %t, i1 true)
  %x1 = sub i32 %x, 3
  %y1 = sub i32 %y, 4
  %z1 = sub i32 %z, 5
  %c1 = sub i32 %cap, 7
  %u1 = sub i32 %u, 1
  %w1 = sub i32 %w, 5
  %r1 = or i32 %x1, %y1
  %r2 = or i32 %z1, %c1
  %r3 = or i32 %u1, %w1
  %r4 = or i32 %r1, %r2
  %r = or i32 %r3, %r4
  ret i32 %r
}
