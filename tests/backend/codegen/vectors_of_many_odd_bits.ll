; not interpreted: the interpreter has whole bytes for each element of these, in memory too
; expect: 0
; Vectors of more than 64 bits whose elements are of i2 or i4, of which 32 or 16 are in a word, as the bits they are and in memory:
; LLVM makes them of a number's lowest bits taken from a vector.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@place = internal global <4 x i32> zeroinitializer, align 16

define internal i32 @lanes(<4 x i32> %v) noinline {
  %t = bitcast <4 x i32> %v to <64 x i2>
  %a = extractelement <64 x i2> %t, i64 0
  %b = extractelement <64 x i2> %t, i64 31
  %c = extractelement <64 x i2> %t, i64 32
  %d = extractelement <64 x i2> %t, i64 63
  %x = sext i2 %a to i32
  %y = zext i2 %b to i32
  %z = zext i2 %c to i32
  %w = zext i2 %d to i32
  %y1 = mul i32 %y, 10
  %z1 = mul i32 %z, 100
  %w1 = mul i32 %w, 1000
  %s = add i32 %x, %y1
  %s1 = add i32 %s, %z1
  %s2 = add i32 %s1, %w1
  ret i32 %s2
}

define internal <2 x i64> @back(<2 x i64> %v, i4 %n) noinline {
  %t = bitcast <2 x i64> %v to <32 x i4>
  %u = insertelement <32 x i4> %t, i4 %n, i64 17
  %r = bitcast <32 x i4> %u to <2 x i64>
  ret <2 x i64> %r
}

; 80 bits, so the last word is not whole.
define internal i32 @in_memory(ptr %p, i4 %n) noinline {
  %v = load <20 x i4>, ptr %p, align 16
  %u = insertelement <20 x i4> %v, i4 %n, i64 18
  store <20 x i4> %u, ptr %p, align 16
  %q = getelementptr i8, ptr %p, i64 8
  %r = load i32, ptr %q, align 8
  ret i32 %r
}

define i32 @main() {
  ; The lowest is 3, the top one of the first half 2, the lowest of the second 1, and the top one 3.
  %a = call i32 @lanes(<4 x i32> <i32 7, i32 -2147483648, i32 5, i32 -1>)
  %a1 = icmp ne i32 %a, 3119
  %b = call <2 x i64> @back(<2 x i64> <i64 1311768467463790320, i64 81985529216486895>, i4 3)
  %b1 = extractelement <2 x i64> %b, i64 0
  %b2 = extractelement <2 x i64> %b, i64 1
  %b3 = icmp ne i64 %b1, 1311768467463790320
  ; Its last digits were EF and are 3F.
  %b4 = icmp ne i64 %b2, 81985529216486719
  store <4 x i32> <i32 1, i32 2, i32 305419896, i32 4>, ptr @place, align 16
  %c = call i32 @in_memory(ptr @place, i4 -1)
  ; 0x12345678 with an F for its 6.
  %c1 = icmp ne i32 %c, 305422200
  %e = zext i1 %a1 to i32
  %f = select i1 %b3, i32 2, i32 0
  %g = select i1 %b4, i32 4, i32 0
  %h = select i1 %c1, i32 8, i32 0
  %i = or i32 %e, %f
  %j = or i32 %g, %h
  %k = or i32 %i, %j
  ret i32 %k
}
