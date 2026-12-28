; The bits of a number that nobody has set yet are zeroes, so what the first field of it is stored with is a constant.
; want: @first.*\nb0:\n  ret i64 1\n
; want: @second.*\nb0:\n  %v2 = or i32 %v1, 4096\n  ret i32 %v2\n
; want: @third.*\nb0:\n  ret i32 %v1\n
target triple = "x86_64-pc-windows-msvc"

define i64 @first() noinline {
  %a = and i24 undef, -1048576
  %b = or i24 %a, 1
  %c = zext i24 %b to i64
  %d = and i64 %c, 65535
  ret i64 %d
}
define i32 @second(i32 %x) noinline {
  %a = or i32 undef, 4096
  %b = or i32 %a, %x
  ret i32 %b
}
define i32 @third(i32 %x) noinline {
  %a = xor i32 %x, undef
  ret i32 %a
}
define i32 @main() {
  %a = call i64 @first()
  %b = call i32 @second(i32 5)
  %c = call i32 @third(i32 9)
  %a1 = trunc i64 %a to i32
  %s = add i32 %a1, %b
  %t = add i32 %s, %c
  %r = sub i32 %t, 4111
  ret i32 %r
}
