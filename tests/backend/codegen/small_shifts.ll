; A number moved up by 1, 2 or 3 bits, and wanted as it was too, is not copied first: the processor adds up what it is. Of all
; widths, where nothing that was in the bits above comes along.
; bytes 1: 8d0409
; bytes 1: 488d04cd00000000
target triple = "x86_64-pc-windows-msvc"

define i32 @twice(i32 %n) noinline {
  %a = shl i32 %n, 1
  %b = xor i32 %a, %n
  ret i32 %b
}
define i64 @eight(i64 %n) noinline {
  %a = shl i64 %n, 3
  %b = xor i64 %a, %n
  ret i64 %b
}
define i64 @clean(i32 %n) noinline {
  %a = shl i32 %n, 2
  %b = zext i32 %a to i64
  %c = zext i32 %n to i64
  %d = xor i64 %b, %c
  ret i64 %d
}
define i32 @narrow(i8 %n, i16 %m) noinline {
  %a = shl i8 %n, 2
  %b = zext i8 %a to i32
  %c = zext i8 %n to i32
  %d = shl i16 %m, 3
  %e = lshr i16 %d, 3
  %f = zext i16 %e to i32
  %g = zext i16 %m to i32
  %h = shl i32 %f, 16
  %i = or i32 %h, %g
  %j = xor i32 %b, %c
  %k = xor i32 %i, %j
  ret i32 %k
}

define i32 @main() {
  %a = call i32 @twice(i32 -5)
  %b = call i64 @eight(i64 -3)
  %c = call i64 @clean(i32 -1)
  %d = call i32 @narrow(i8 -1, i16 -1)
  %a1 = icmp eq i32 %a, 13
  %b1 = icmp eq i64 %b, 21
  %c1 = icmp eq i64 %c, 3
  %d1 = icmp eq i32 %d, 536870908
  %x1 = and i1 %a1, %b1
  %x2 = and i1 %c1, %d1
  %x3 = and i1 %x1, %x2
  %r = select i1 %x3, i32 0, i32 1
  ret i32 %r
}
