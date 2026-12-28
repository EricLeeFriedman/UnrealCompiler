; The bits of a number that are one, counted as programs do it that do not have the instruction: it is that instruction.
; And of the bits below the lowest one, it is where that is.
; count 2: call i(32|64) @llvm.ctpop.i(32|64)\(
; count 1: = call i64 @llvm.cttz.i64\(
; count 1: 1431655765
target triple = "x86_64-pc-windows-msvc"

define i64 @ones(i64 %v) noinline {
  %a = lshr i64 %v, 1
  %b = and i64 %a, 6148914691236517205
  %c = sub i64 %v, %b
  %d = and i64 %c, 3689348814741910323
  %e = lshr i64 %c, 2
  %f = and i64 %e, 3689348814741910323
  %g = add i64 %d, %f
  %h = lshr i64 %g, 4
  %i = add i64 %g, %h
  %j = and i64 %i, 1085102592571150095
  %k = mul i64 %j, 72340172838076673
  %l = lshr i64 %k, 56
  ret i64 %l
}

; The other way around, of 32 bits.
define i32 @ones32(i32 %v) noinline {
  %a = lshr i32 %v, 1
  %b = and i32 %a, 1431655765
  %c = sub i32 %v, %b
  %e = lshr i32 %c, 2
  %f = and i32 %e, 858993459
  %d = and i32 %c, 858993459
  %g = add i32 %f, %d
  %h = lshr i32 %g, 4
  %i = add i32 %h, %g
  %j = and i32 %i, 252645135
  %k = mul i32 %j, 16843009
  %l = lshr i32 %k, 24
  ret i32 %l
}

define i64 @lowest(i64 %x) noinline {
  %n = sub i64 0, %x
  %o = and i64 %x, %n
  %v = add i64 %o, -1
  %r = call i64 @ones(i64 %v)
  %a = lshr i64 %v, 1
  %b = and i64 %a, 6148914691236517205
  %c = sub i64 %v, %b
  %d = and i64 %c, 3689348814741910323
  %e = lshr i64 %c, 2
  %f = and i64 %e, 3689348814741910323
  %g = add i64 %d, %f
  %h = lshr i64 %g, 4
  %i = add i64 %g, %h
  %j = and i64 %i, 1085102592571150095
  %k = mul i64 %j, 72340172838076673
  %l = lshr i64 %k, 56
  %s = sub i64 %l, %r
  %t = add i64 %s, %l
  ret i64 %t
}

; One step is of two bits where it is to be of one: that is another number.
define i32 @other(i32 %v) noinline {
  %a = lshr i32 %v, 2
  %b = and i32 %a, 1431655765
  %c = sub i32 %v, %b
  %d = and i32 %c, 858993459
  %e = lshr i32 %c, 2
  %f = and i32 %e, 858993459
  %g = add i32 %d, %f
  %h = lshr i32 %g, 4
  %i = add i32 %g, %h
  %j = and i32 %i, 252645135
  %k = mul i32 %j, 16843009
  %l = lshr i32 %k, 24
  ret i32 %l
}

define i32 @main() {
  %a = call i64 @ones(i64 -1)
  %b = call i32 @ones32(i32 -2147483645)
  %c = call i64 @lowest(i64 1099511627776)
  %d = call i64 @lowest(i64 0)
  %e = call i32 @other(i32 7)
  %x0 = icmp ne i64 %a, 64
  %x1 = icmp ne i32 %b, 3
  %x2 = icmp ne i64 %c, 40
  %x3 = icmp ne i64 %d, 64
  %x4 = icmp ne i32 %e, 3
  %y0 = or i1 %x0, %x1
  %y1 = or i1 %x2, %x3
  %y2 = or i1 %y0, %y1
  %y3 = or i1 %y2, %x4
  %r = zext i1 %y3 to i32
  ret i32 %r
}
