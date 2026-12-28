; The last index of an array is in it when there is anything in it: one question, which is about the number itself.
; gone: add
; count 2: icmp
; want: icmp sgt i32 %v1, 0
; want: icmp slt i32 %v1, 11
target triple = "x86_64-pc-windows-msvc"

define i1 @last(i32 %n) noinline {
  %l = sub nsw i32 %n, 1
  %c = icmp sge i32 %l, 0
  %d = icmp slt i32 %l, %n
  %e = and i1 %c, %d
  %x = icmp sgt i32 %n, 0
  %r = and i1 %e, %x
  ret i1 %r
}

; What is added in two steps the same way.
define i1 @steps(i32 %n) noinline {
  %a = add nsw i32 %n, 4
  %b = add nsw i32 %a, 5
  %c = icmp slt i32 %b, 20
  ret i1 %c
}

; Nothing is that small, or that large.
define i1 @never(i32 %n) noinline {
  %a = add nsw i32 %n, 100
  %c = icmp sgt i32 %a, -2147483640
  %b = sub nsw i32 %n, 100
  %d = icmp slt i32 %b, 2147483640
  %r = and i1 %c, %d
  ret i1 %r
}

define i32 @main() {
  %a = call i1 @last(i32 0)
  %b = call i1 @last(i32 1)
  %c = call i1 @steps(i32 11)
  %d = call i1 @steps(i32 10)
  %e = call i1 @never(i32 -2147483648)
  %f = call i1 @never(i32 5)
  %b1 = xor i1 %b, true
  %d1 = xor i1 %d, true
  %e1 = xor i1 %e, true
  %f1 = xor i1 %f, true
  %r0 = or i1 %a, %b1
  %r1 = or i1 %c, %d1
  %r2 = or i1 %e1, %f1
  %r3 = or i1 %r0, %r1
  %r4 = or i1 %r3, %r2
  %r = zext i1 %r4 to i32
  ret i32 %r
}
