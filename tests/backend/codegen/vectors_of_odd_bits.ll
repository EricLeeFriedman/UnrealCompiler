; not interpreted: the interpreter has whole bytes for each element of these, in memory too
; expect: 0
; Vectors of i2, i7 and i12: in memory, and as an integer or a mask, their bits have no gaps.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@place = internal global i64 -1, align 8

; What LLVM's optimizer makes of the two lowest of four comparisons, asked at once.
define internal i32 @two_of_four(<4 x i32> %a) noinline {
  %m = icmp sgt <4 x i32> %a, zeroinitializer
  %b = bitcast <4 x i1> %m to <2 x i2>
  %l = extractelement <2 x i2> %b, i64 0
  %h = extractelement <2 x i2> %b, i64 1
  %lw = zext i2 %l to i32
  %hw = zext i2 %h to i32
  %ht = mul i32 %hw, 10
  %r = add i32 %lw, %ht
  ret i32 %r
}

define internal i32 @back(i2 %a, i2 %b) noinline {
  %v = insertelement <2 x i2> poison, i2 %a, i64 0
  %w = insertelement <2 x i2> %v, i2 %b, i64 1
  %m = bitcast <2 x i2> %w to <4 x i1>
  %s = select <4 x i1> %m, <4 x i32> <i32 1, i32 10, i32 100, i32 1000>, <4 x i32> zeroinitializer
  %r = call i32 @llvm.vector.reduce.add.v4i32(<4 x i32> %s)
  ret i32 %r
}

define internal i64 @stored(<5 x i12> %v, ptr %p) noinline {
  %w = add <5 x i12> %v, <i12 1, i12 1, i12 1, i12 1, i12 -1>
  store <5 x i12> %w, ptr %p, align 8
  %r = load i64, ptr %p, align 8
  ret i64 %r
}

define internal i32 @loaded(ptr %p) noinline {
  %v = load <8 x i7>, ptr %p, align 8
  %a = extractelement <8 x i7> %v, i64 1
  %b = extractelement <8 x i7> %v, i64 7
  %x = zext i7 %a to i32
  %y = zext i7 %b to i32
  %z = mul i32 %y, 1000
  %r = add i32 %x, %z
  ret i32 %r
}

define i32 @main() {
  %a = call i32 @two_of_four(<4 x i32> <i32 1, i32 -1, i32 5, i32 6>)
  %a1 = icmp ne i32 %a, 31
  %b = call i32 @back(i2 1, i2 -2)
  %b1 = icmp ne i32 %b, 1001
  %c = call i64 @stored(<5 x i12> <i12 0, i12 1, i12 2, i12 3, i12 0>, ptr @place)
  ; 1 | 2 << 12 | 3 << 24 | 4 << 36 | 0xFFF << 48
  %c1 = icmp ne i64 %c, 1152640304558383105
  store i64 -9151173723119402625, ptr @place, align 8
  %d = call i32 @loaded(ptr @place)
  %a2 = zext i1 %a1 to i32
  %b2 = select i1 %b1, i32 2, i32 0
  %c2 = select i1 %c1, i32 4, i32 0
  %d1 = icmp ne i32 %d, 2
  %d2 = select i1 %d1, i32 8, i32 0
  %e = or i32 %a2, %b2
  %f = or i32 %e, %c2
  %g = or i32 %f, %d2
  ret i32 %g
}

declare i32 @llvm.vector.reduce.add.v4i32(<4 x i32>)
