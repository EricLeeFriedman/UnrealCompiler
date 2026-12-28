; Shifts that turn a number around, or that put its bytes in the opposite order, are one instruction: also when the
; bytes change places two at a time. What only looks like it stays. And what these make of constants is a constant.
; count 2: call i32 @llvm.fshl.i32
; count 1: call i64 @llvm.fshl.i64
; count 3: call i32 @llvm.bswap.i32
; count 1: call i64 @llvm.bswap.i64
; count 1: call i16 @llvm.bswap.i16
; count 0: @llvm.ctpop.i32\(i32 [0-9]
; count 1: = or i32
target triple = "x86_64-pc-windows-msvc"

declare i32 @llvm.ctpop.i32(i32)
declare i32 @llvm.ctlz.i32(i32, i1)
declare i32 @llvm.cttz.i32(i32, i1)
declare i32 @llvm.fshr.i32(i32, i32, i32)

define i32 @left(i32 %x) noinline {
  %a = shl i32 %x, 7
  %b = lshr i32 %x, 25
  %c = or i32 %a, %b
  ret i32 %c
}
define i32 @added(i32 %x) noinline {
  %a = lshr i32 %x, 11
  %b = shl i32 %x, 21
  %c = add i32 %a, %b
  ret i32 %c
}
define i64 @wide(i64 %x) noinline {
  %a = shl i64 %x, 40
  %b = lshr i64 %x, 24
  %c = xor i64 %a, %b
  ret i64 %c
}
; (One bit is lost.)
define i32 @not_all(i32 %x) noinline {
  %a = shl i32 %x, 7
  %b = lshr i32 %x, 26
  %c = or i32 %a, %b
  ret i32 %c
}
define i32 @bytes(i32 %x) noinline {
  %a = lshr i32 %x, 24
  %b = lshr i32 %x, 8
  %c = and i32 %b, 65280
  %d = or i32 %a, %c
  %e = shl i32 %x, 8
  %f = and i32 %e, 16711680
  %g = or i32 %d, %f
  %h = shl i32 %x, 24
  %i = or i32 %g, %h
  ret i32 %i
}
define i32 @pairs(i32 %x) noinline {
  %a = and i32 %x, 16711935
  %b = shl i32 %a, 8
  %c = lshr i32 %x, 8
  %d = and i32 %c, 16711935
  %e = or i32 %b, %d
  %f = shl i32 %e, 16
  %g = lshr i32 %e, 16
  %h = or i32 %f, %g
  ret i32 %h
}
; (The lower half of a larger number.)
define i32 @low(i64 %x) noinline {
  %y = trunc i64 %x to i32
  %a = lshr i32 %y, 24
  %b = lshr i32 %y, 8
  %c = and i32 %b, 65280
  %e = shl i32 %y, 8
  %f = and i32 %e, 16711680
  %h = shl i32 %y, 24
  %d = or i32 %a, %c
  %g = or i32 %h, %f
  %i = or i32 %g, %d
  ret i32 %i
}
define i64 @eight(i64 %n) noinline {
  %1 = lshr i64 %n, 56
  %2 = and i64 %n, 71776119061217280
  %3 = lshr i64 %2, 40
  %4 = or i64 %1, %3
  %5 = and i64 %n, 280375465082880
  %6 = lshr i64 %5, 24
  %7 = or i64 %4, %6
  %8 = and i64 %n, 1095216660480
  %9 = lshr i64 %8, 8
  %10 = or i64 %7, %9
  %11 = shl i64 %n, 56
  %12 = or i64 %10, %11
  %13 = and i64 %n, 65280
  %14 = shl i64 %13, 40
  %15 = or i64 %12, %14
  %16 = and i64 %n, 16711680
  %17 = shl i64 %16, 24
  %18 = or i64 %15, %17
  %19 = and i64 %n, 4278190080
  %20 = shl i64 %19, 8
  %21 = or i64 %18, %20
  ret i64 %21
}
define i16 @two(i16 %x) noinline {
  %a = zext i16 %x to i32
  %b = shl i32 %a, 8
  %c = ashr i32 %a, 8
  %d = or i32 %b, %c
  %e = trunc i32 %d to i16
  ret i16 %e
}
define i32 @constants() noinline {
  %a = call i32 @llvm.ctpop.i32(i32 -16)           ; 28
  %b = call i32 @llvm.ctlz.i32(i32 0, i1 false)    ; 32
  %c = call i32 @llvm.cttz.i32(i32 48, i1 true)    ; 4
  %d = call i32 @llvm.fshr.i32(i32 1, i32 2, i32 31)  ; 2
  %e = call i32 @llvm.fshr.i32(i32 1, i32 5, i32 32)  ; 5
  %f = add i32 %a, %b
  %g = add i32 %f, %c
  %h = add i32 %g, %d
  %i = add i32 %h, %e
  ret i32 %i
}
define i32 @main() {
  %a = call i32 @left(i32 -2023406815)      ; 0x87654321 -> 0xB2A190C3
  %a1 = icmp eq i32 %a, -1298034493
  %b = call i32 @added(i32 -2023406815)    
  %b0 = call i32 @llvm.fshr.i32(i32 -2023406815, i32 -2023406815, i32 11)
  %b1 = icmp eq i32 %b, %b0
  %c = call i64 @wide(i64 81985529216486895)  ; 0x0123456789ABCDEF -> 0xABCDEF0123456789
  %c1 = icmp eq i64 %c, -6066930334832433271
  %d = call i32 @not_all(i32 -2147483648)
  %d1 = icmp eq i32 %d, 32
  %e = call i32 @bytes(i32 305419896)
  %e1 = icmp eq i32 %e, 2018915346
  %f = call i32 @pairs(i32 305419896)
  %f1 = icmp eq i32 %f, 2018915346
  %g = call i32 @low(i64 81985529216486895)   ; 0x89ABCDEF -> 0xEFCDAB89
  %g1 = icmp eq i32 %g, -271733879
  %h = call i64 @eight(i64 81985529216486895) ; 0xEFCDAB8967452301
  %h1 = icmp eq i64 %h, -1167088121787636991
  %i = call i16 @two(i16 4660)
  %i1 = icmp eq i16 %i, 13330
  %j = call i32 @constants()
  %j1 = icmp eq i32 %j, 71
  %x1 = and i1 %a1, %b1
  %x2 = and i1 %x1, %c1
  %x3 = and i1 %x2, %d1
  %x4 = and i1 %x3, %e1
  %x5 = and i1 %x4, %f1
  %x6 = and i1 %x5, %g1
  %x7 = and i1 %x6, %h1
  %x8 = and i1 %x7, %i1
  %x9 = and i1 %x8, %j1
  %fail = xor i1 %x9, true
  %code = zext i1 %fail to i32
  ret i32 %code
}
