; expect: 0
; A select reads its mask in xmm0. With a value in every register, what was in xmm0 (the mask of the next select) takes the
; place of this one's and stays out of memory: movaps xmm5, xmm0; movaps xmm0, xmm4; movaps xmm4, xmm5.
; What returns from inside a loop comes after everything else: the loop goes on into what follows it. And a number cut to its
; lowest byte has nothing above that when an `and` or a shift saw to it.
; bytes 1: 0f28e80f28c40f28e5
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.44.35220"

@numbers = internal global [8 x float] [float 1.0, float -2.0, float 0.5, float 65504.0, float 1.0e6, float 0.0, float 0x3E70000000000000, float -1.0e6], align 16
@halves = internal global [8 x i16] zeroinitializer, align 16
@wanted = internal global [8 x i16] [i16 15360, i16 -16384, i16 14336, i16 31743, i16 31744, i16 0, i16 1, i16 -1024], align 16
@tags = internal global [32 x i8] c"abcdefghijklmnopqrstuvwxyzabcde\00", align 16

declare <16 x i8> @llvm.x86.sse41.pblendvb(<16 x i8>, <16 x i8>, <16 x i8>)
declare <8 x i16> @llvm.x86.sse2.packssdw.128(<4 x i32>, <4 x i32>)
declare i32 @llvm.x86.sse2.pmovmskb.128(<16 x i8>)
declare i32 @llvm.cttz.i32(i32, i1)

define internal void @to_halves(ptr %from, ptr %to, i64 %n) noinline "target-features"="+sse4.2" {
entry:
  br label %loop
loop:
  %i = phi i64 [ 0, %entry ], [ %next, %loop ]
  %p = getelementptr float, ptr %from, i64 %i
  %bits = load <4 x i32>, ptr %p, align 1
  %sign = and <4 x i32> %bits, <i32 -2147483648, i32 -2147483648, i32 -2147483648, i32 -2147483648>
  %size = xor <4 x i32> %bits, %sign
  %moved = add <4 x i32> %size, <i32 -939520001, i32 -939520001, i32 -939520001, i32 -939520001>
  %normal = lshr <4 x i32> %moved, <i32 13, i32 13, i32 13, i32 13>
  %float = bitcast <4 x i32> %size to <4 x float>
  %rounded = fadd <4 x float> %float, <float 0.5, float 0.5, float 0.5, float 0.5>
  %as.bits = bitcast <4 x float> %rounded to <4 x i32>
  %small = sub <4 x i32> %as.bits, <i32 1056964608, i32 1056964608, i32 1056964608, i32 1056964608>
  %is.small = icmp sgt <4 x i32> <i32 947912704, i32 947912704, i32 947912704, i32 947912704>, %size
  %small.mask = sext <4 x i1> %is.small to <4 x i32>
  %is.large = icmp sgt <4 x i32> %size, <i32 1199570943, i32 1199570943, i32 1199570943, i32 1199570943>
  %large.mask = sext <4 x i1> %is.large to <4 x i32>
  %normal.bytes = bitcast <4 x i32> %normal to <16 x i8>
  %small.bytes = bitcast <4 x i32> %small to <16 x i8>
  %is.small.bytes = bitcast <4 x i32> %small.mask to <16 x i8>
  %a = call <16 x i8> @llvm.x86.sse41.pblendvb(<16 x i8> %normal.bytes, <16 x i8> %small.bytes, <16 x i8> %is.small.bytes)
  %is.large.bytes = bitcast <4 x i32> %large.mask to <16 x i8>
  %most = bitcast <4 x i32> <i32 31744, i32 31744, i32 31744, i32 31744> to <16 x i8>
  %b.bytes = call <16 x i8> @llvm.x86.sse41.pblendvb(<16 x i8> %a, <16 x i8> %most, <16 x i8> %is.large.bytes)
  %b = bitcast <16 x i8> %b.bytes to <4 x i32>
  %signs = ashr <4 x i32> %sign, <i32 16, i32 16, i32 16, i32 16>
  %c = or <4 x i32> %b, %signs
  %packed = call <8 x i16> @llvm.x86.sse2.packssdw.128(<4 x i32> %c, <4 x i32> %c)
  %both = bitcast <8 x i16> %packed to <2 x i64>
  %low = extractelement <2 x i64> %both, i64 0
  %q = getelementptr i16, ptr %to, i64 %i
  store i64 %low, ptr %q, align 1
  %next = add i64 %i, 4
  %more = icmp ult i64 %next, %n
  br i1 %more, label %loop, label %done
done:
  ret void
}

; Where `wanted` & 127 is the second time or later in the string, or -1.
define internal i32 @find(ptr %s, i32 %wanted, i32 %after) noinline "target-features"="+sse4.2" {
entry:
  %cut = and i32 %wanted, 127
  %byte = trunc i32 %cut to i8
  %one = insertelement <16 x i8> zeroinitializer, i8 %byte, i32 0
  %all = shufflevector <16 x i8> %one, <16 x i8> undef, <16 x i32> zeroinitializer
  br label %group
group:
  %at = phi i32 [ 0, %entry ], [ %at.next, %following ]
  %at.wide = zext i32 %at to i64
  %p = getelementptr i8, ptr %s, i64 %at.wide
  %have = load <16 x i8>, ptr %p, align 1
  %same = icmp eq <16 x i8> %have, %all
  %mask = sext <16 x i1> %same to <16 x i8>
  %found = call i32 @llvm.x86.sse2.pmovmskb.128(<16 x i8> %mask)
  %any = icmp ne i32 %found, 0
  br i1 %any, label %look, label %none
look:
  %left = phi i32 [ %found, %group ], [ %rest, %again ]
  %lowest = call i32 @llvm.cttz.i32(i32 %left, i1 true)
  %place = add i32 %at, %lowest
  %good = icmp uge i32 %place, %after
  br i1 %good, label %is, label %again
is:
  ret i32 %place
again:
  %less = add i32 %left, -1
  %rest = and i32 %left, %less
  %more = icmp ne i32 %rest, 0
  br i1 %more, label %look, label %none
none:
  %at.next = add i32 %at, 16
  %ended = icmp uge i32 %at.next, 32
  br i1 %ended, label %nowhere, label %following
following:
  br label %group
nowhere:
  ret i32 -1
}

; The byte above the lowest 24 bits, twice: as it is, and beside a number.
define internal i32 @top(i32 %x) noinline {
  %high = lshr i32 %x, 24
  %byte = trunc i32 %high to i8
  %wide = zext i8 %byte to i32
  %low = and i32 %x, 511
  %cut = trunc i32 %low to i8
  %cut.wide = zext i8 %cut to i32
  %up = shl i32 %cut.wide, 8
  %both = or i32 %up, %wide
  ret i32 %both
}

define i32 @main() {
  call void @to_halves(ptr @numbers, ptr @halves, i64 8)
  %h = load <8 x i16>, ptr @halves, align 16
  %w = load <8 x i16>, ptr @wanted, align 16
  %differ = icmp ne <8 x i16> %h, %w
  %bits = bitcast <8 x i1> %differ to i8
  %bad.halves = icmp ne i8 %bits, 0
  %b = call i32 @find(ptr @tags, i32 226, i32 0)
  %b2 = call i32 @find(ptr @tags, i32 98, i32 2)
  %z = call i32 @find(ptr @tags, i32 90, i32 0)
  %t = call i32 @top(i32 -1430532610)
  %bad.b = icmp ne i32 %b, 1
  %bad.b2 = icmp ne i32 %b2, 27
  %bad.z = icmp ne i32 %z, -1
  %bad.t = icmp ne i32 %t, 65194
  %r1 = zext i1 %bad.halves to i32
  %r2 = select i1 %bad.b, i32 2, i32 0
  %r3 = select i1 %bad.b2, i32 4, i32 0
  %r4 = select i1 %bad.z, i32 8, i32 0
  %r5 = select i1 %bad.t, i32 16, i32 0
  %s1 = or i32 %r1, %r2
  %s2 = or i32 %s1, %r3
  %s3 = or i32 %s2, %r4
  %s4 = or i32 %s3, %r5
  ret i32 %s4
}
