; A number with one added that may go over the end is not compared as the number was: only what is said not to may be.
; want: icmp slt i32 %v2, 5
; want: icmp sgt i32 %v2, 5
target triple = "x86_64-pc-windows-msvc"

define i1 @wraps(i32 %n) noinline {
  %l = add i32 %n, -1
  %c = icmp slt i32 %l, 5
  ret i1 %c
}

; The least number is its own negative: taking it away may be said not to go over where adding it does.
define i1 @least(i32 %n) noinline {
  %l = sub nsw i32 %n, -2147483648
  %c = icmp sgt i32 %l, 5
  ret i1 %c
}

define i32 @main() {
  %a = call i1 @wraps(i32 -2147483648)
  %b = call i1 @least(i32 -10)
  %c = call i1 @least(i32 -2147483648)
  %b1 = xor i1 %b, true
  %r1 = or i1 %a, %b1
  %r2 = or i1 %r1, %c
  %r = zext i1 %r2 to i32
  ret i32 %r
}
