; `last` is not set before the loop, and in it is given the value `i` had. The phi that brings it round is not
; `i` itself, which is one ahead.
; gone: alloca
target triple = "x86_64-pc-windows-msvc"

define i32 @find(i32 %n) noinline {
entry:
  %i = alloca i32
  %last = alloca i32
  store i32 0, ptr %i
  br label %loop
loop:
  %v = load i32, ptr %i
  %more = icmp slt i32 %v, %n
  br i1 %more, label %body, label %done
body:
  store i32 %v, ptr %last
  %next = add i32 %v, 1
  store i32 %next, ptr %i
  br label %loop
done:
  %r = load i32, ptr %last
  ret i32 %r
}
define i32 @main() {
  %r = call i32 @find(i32 5)
  %bad = sub i32 %r, 4
  ret i32 %bad
}
