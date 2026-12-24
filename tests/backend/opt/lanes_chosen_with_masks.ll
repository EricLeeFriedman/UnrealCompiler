; Lanes chosen with the mask a comparison gave, in the two ways SSE code writes it, are a select. A shuffle of two
; shuffles that is one shuffle of what those took from is made one; the bits of constants are put together.
; count 2: = select <4 x i1>
; count 1: = shufflevector
; gone: = xor
; count 1: = and
; gone: = or
target triple = "x86_64-pc-windows-msvc"

@v = global <4 x i32> <i32 1, i32 20, i32 3, i32 40>
@w = global <4 x i32> <i32 10, i32 2, i32 30, i32 4>

define <4 x i32> @smaller(ptr %p, ptr %q) noinline {
  %a = load <4 x i32>, ptr %p
  %b = load <4 x i32>, ptr %q
  %c = icmp slt <4 x i32> %a, %b
  %m = sext <4 x i1> %c to <4 x i32>
  %x = xor <4 x i32> %a, %b
  %y = and <4 x i32> %m, %x
  %r = xor <4 x i32> %b, %y
  ret <4 x i32> %r
}
define <4 x i32> @larger(ptr %p, ptr %q) noinline {
  %a = load <4 x i32>, ptr %p
  %b = load <4 x i32>, ptr %q
  %c = icmp sgt <4 x i32> %a, %b
  %m = sext <4 x i1> %c to <4 x i32>
  %x = and <4 x i32> %m, %a
  %n = xor <4 x i32> %m, <i32 -1, i32 -1, i32 -1, i32 -1>
  %y = and <4 x i32> %n, %b
  %r = or <4 x i32> %x, %y
  ret <4 x i32> %r
}
define <4 x i32> @joined(ptr %p, ptr %q) noinline {
  %a = load <4 x i32>, ptr %p
  %b = load <4 x i32>, ptr %q
  %x = shufflevector <4 x i32> %a, <4 x i32> %b, <4 x i32> <i32 0, i32 4, i32 1, i32 5>
  %y = shufflevector <4 x i32> %x, <4 x i32> poison, <4 x i32> <i32 0, i32 2, i32 1, i32 3>
  ret <4 x i32> %y
}
define <4 x i32> @masked(ptr %p) noinline {
  %a = load <4 x i32>, ptr %p
  %x = and <4 x i32> %a, <i32 255, i32 255, i32 255, i32 255>
  %y = and <4 x i32> %x, <i32 15, i32 15, i32 15, i32 15>
  ret <4 x i32> %y
}
define i32 @digits(<4 x i32> %v) noinline {
  %a = extractelement <4 x i32> %v, i64 0
  %b = extractelement <4 x i32> %v, i64 1
  %c = extractelement <4 x i32> %v, i64 2
  %d = extractelement <4 x i32> %v, i64 3
  %a1 = mul i32 %a, 100
  %ab = add i32 %a1, %b
  %ab1 = mul i32 %ab, 100
  %abc = add i32 %ab1, %c
  %abc1 = mul i32 %abc, 100
  %r = add i32 %abc1, %d
  ret i32 %r
}
define i32 @main() {
  %s = call <4 x i32> @smaller(ptr @v, ptr @w)
  %s1 = call i32 @digits(<4 x i32> %s)
  %cs = icmp ne i32 %s1, 1020304
  %l = call <4 x i32> @larger(ptr @v, ptr @w)
  %l1 = call i32 @digits(<4 x i32> %l)
  %cl = icmp ne i32 %l1, 10203040
  %j = call <4 x i32> @joined(ptr @v, ptr @w)
  %j1 = call i32 @digits(<4 x i32> %j)
  %cj = icmp ne i32 %j1, 1201002
  %k = call <4 x i32> @masked(ptr @v)
  %k1 = call i32 @digits(<4 x i32> %k)
  %ck = icmp ne i32 %k1, 1040308
  %e = zext i1 %cs to i32
  %f = select i1 %cl, i32 2, i32 0
  %g = select i1 %cj, i32 4, i32 0
  %h = select i1 %ck, i32 8, i32 0
  %ef = add i32 %e, %f
  %gh = add i32 %g, %h
  %r = add i32 %ef, %gh
  ret i32 %r
}
