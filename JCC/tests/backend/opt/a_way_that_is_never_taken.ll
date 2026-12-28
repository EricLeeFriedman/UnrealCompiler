; A way to a block that is never come to is not asked for: "continue" in a scope with something to clean up leaves a switch between
; ways that are one and a default that is never taken. What a check said is still known after it.
; gone: @round\(.*\n(?:[^}].*\n)*  switch
; gone: @two_ways\(.*\n(?:[^}].*\n)*  switch
; gone: @told\(.*\n(?:[^}].*\n)*  (?:br i1|icmp)
; want: @three_ways\(.*\n(?:[^}].*\n)*  switch
target triple = "x86_64-pc-windows-msvc"
define i32 @round(ptr %p, i64 %n) noinline {
entry:
  %which = alloca i32
  %t = alloca i32
  store i32 0, ptr %t
  br label %head
head:
  %i = phi i64 [ 0, %entry ], [ %next, %latch ]
  %more = icmp slt i64 %i, %n
  br i1 %more, label %body, label %out
body:
  %at = getelementptr i32, ptr %p, i64 %i
  %v = load i32, ptr %at
  %none = icmp eq i32 %v, 0
  br i1 %none, label %skip, label %use
skip:
  store i32 4, ptr %which
  br label %clean
use:
  %old = load i32, ptr %t
  %sum = add i32 %old, %v
  %twice = mul i32 %sum, 3
  store i32 %twice, ptr %t
  store i32 0, ptr %which
  br label %clean
clean:
  %w = load i32, ptr %which
  switch i32 %w, label %never [ i32 0, label %on i32 4, label %latch ]
on:
  br label %latch
latch:
  %next = add nsw i64 %i, 1
  br label %head
out:
  %r = load i32, ptr %t
  ret i32 %r
never:
  unreachable
}
define i32 @two_ways(i32 %x) noinline {
  switch i32 %x, label %never [ i32 1, label %a i32 5, label %b i32 9, label %a ]
a:
  ret i32 7
b:
  ret i32 11
never:
  unreachable
}
define i32 @three_ways(i32 %x, ptr %p) noinline {
  switch i32 %x, label %never [ i32 1, label %a i32 5, label %b i32 9, label %c ]
a:
  store i32 1, ptr %p
  ret i32 7
b:
  store volatile i32 2, ptr %p
  ret i32 11
c:
  %v = load i32, ptr %p
  ret i32 %v
never:
  unreachable
}
define i32 @told(i32 %x) noinline {
  %small = icmp ult i32 %x, 10
  br i1 %small, label %yes, label %never
yes:
  %again = icmp ult i32 %x, 10
  %r = select i1 %again, i32 3, i32 5
  ret i32 %r
never:
  unreachable
}
@some = global [5 x i32] [i32 1, i32 0, i32 2, i32 0, i32 5]
define i32 @main() {
  %a = call i32 @round(ptr @some, i64 5)
  %b = call i32 @two_ways(i32 5)
  %c = call i32 @two_ways(i32 9)
  %d = call i32 @told(i32 4)
  %e = call i32 @three_ways(i32 9, ptr @some)
  %ab = mul i32 %b, 100
  %cc = mul i32 %c, 10000
  %dd = mul i32 %d, 100000
  %s1 = add i32 %a, %ab
  %s2 = add i32 %s1, %cc
  %s3 = add i32 %s2, %dd
  %s4 = add i32 %s3, %e
  %r = sub i32 %s4, 371161
  ret i32 %r
}
