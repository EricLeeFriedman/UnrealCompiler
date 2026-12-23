; A number cut to eight bits whose sign is then known, but not what was cut off; and one of which all is known.
; count 1: = and i32
target triple = "x86_64-pc-windows-msvc"

define i32 @cut_off(i1 %b) noinline {
  %w = zext i1 %b to i32
  %x = xor i32 %w, -12520
  %t = trunc i32 %x to i8
  %s = sext i8 %t to i32
  ret i32 %s
}
define i32 @nothing_cut_off(i1 %b) noinline {
  %w = zext i1 %b to i32
  %x = xor i32 %w, 24
  %t = trunc i32 %x to i8
  %s = sext i8 %t to i32
  ret i32 %s
}
define i32 @main() {
  %a = call i32 @cut_off(i1 true)
  %b = call i32 @cut_off(i1 false)
  %c = call i32 @nothing_cut_off(i1 true)
  %x = icmp ne i32 %a, 25
  %y = icmp ne i32 %b, 24
  %z = icmp ne i32 %c, 25
  %p = or i1 %x, %y
  %q = or i1 %p, %z
  %r = zext i1 %q to i32
  ret i32 %r
}
