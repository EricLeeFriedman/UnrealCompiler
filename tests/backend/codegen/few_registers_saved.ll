; expect: 0
; optimized bytes 1: ebb6b8ffffffffc3
; optimized bytes 1: 0faf5c2420
; A search in a table that has six numbers at once, all in registers that calls change, so none is saved (no pop at the end): what is
; only on its way to one is in that one's register already (tzcnt rax; add eax, r10d). A jump to a jump goes on past it, and the one in
; between is left out when nothing else comes to it: mov eax, -1 is right after the jump back. And a value is made in the register of a
; variable that ends there (imul ebx, [rsp + 32]).
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define i32 @find_key(ptr %v1, ptr %v2, i32 %v3) noinline {
b0:
  %v4 = mul i32 %v3, 2654435761
  %v5 = and i32 %v4, 127
  %v6 = trunc i32 %v5 to i8
  %v7 = insertelement <16 x i8> zeroinitializer, i8 %v6, i32 0
  %v8 = shufflevector <16 x i8> %v7, <16 x i8> undef, <16 x i32> <i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0, i32 0>
  %v9 = lshr i32 %v4, 24
  br label %b1
b1:
  %v11 = phi i32 [ %v9, %b0 ], [ %v42, %b7 ]
  %v12 = shl i32 %v11, 4
  %v13 = zext i32 %v12 to i64
  %v14 = getelementptr inbounds i8, ptr %v1, i64 %v13
  %v15 = load <2 x i64>, ptr %v14, align 1
  %v16 = bitcast <2 x i64> %v15 to <16 x i8>
  %v17 = icmp eq <16 x i8> %v16, %v8
  %v18 = sext <16 x i1> %v17 to <16 x i8>
  %v19 = call i32 @llvm.x86.sse2.pmovmskb.128(<16 x i8> %v18)
  %v20 = icmp ne i32 %v19, 0
  br i1 %v20, label %b2, label %b5
b2:
  %v22 = phi i32 [ %v19, %b1 ], [ %v34, %b4 ]
  %v23 = zext i32 %v22 to i64
  %v24 = call i64 @llvm.cttz.i64(i64 %v23, i1 true)
  %v25 = trunc i64 %v24 to i32
  %v26 = add i32 %v12, %v25
  %v27 = zext i32 %v26 to i64
  %v28 = getelementptr i32, ptr %v2, i64 %v27
  %v29 = load i32, ptr %v28, align 4
  %v30 = icmp eq i32 %v29, %v3
  br i1 %v30, label %b3, label %b4
b3:
  ret i32 %v26
b4:
  %v33 = add i32 %v22, -1
  %v34 = and i32 %v22, %v33
  %v35 = icmp ne i32 %v34, 0
  br i1 %v35, label %b2, label %b5
b5:
  %v37 = call i32 @llvm.x86.sse2.pmovmskb.128(<16 x i8> %v16)
  %v38 = icmp ne i32 %v37, 0
  br i1 %v38, label %b6, label %b7
b6:
  ret i32 -1
b7:
  %v41 = add i32 %v11, 1
  %v42 = and i32 %v41, 255
  br label %b1
}

@tags = internal global [4096 x i8] zeroinitializer, align 16
@keys = internal global [4096 x i32] zeroinitializer, align 16

define internal i32 @other(i32 %x) noinline {
  %p = getelementptr i32, ptr @keys, i64 4095
  store volatile i32 %x, ptr %p, align 4
  ret i32 %x
}

; Four products that end each of the variables they are made of, after a call.
define i32 @products(i32 %a, i32 %b, i32 %c, i32 %d) noinline {
  %x = call i32 @other(i32 %a)
  %more = icmp sgt i32 %x, 0
  br i1 %more, label %yes, label %no
yes:
  %p = mul i32 %a, %b
  %q = mul i32 %c, %d
  %r = sub i32 %p, %q
  %s = xor i32 %q, %r
  %t = mul i32 %s, %p
  ret i32 %t
no:
  ret i32 0
}

define i32 @main() {
entry:
  br label %fill
fill:
  %i = phi i64 [ 0, %entry ], [ %i.n, %fill ]
  %p = getelementptr i8, ptr @tags, i64 %i
  store i8 -128, ptr %p, align 1
  %i.n = add i64 %i, 1
  %more = icmp ult i64 %i.n, 4096
  br i1 %more, label %fill, label %put
put:
  ; 3 * 2654435761 = 0xDAA66D13: group 0xDA, tag 0x13. In slot 5 there is another key with that tag, 3 is in slot 9.
  %t5 = getelementptr i8, ptr @tags, i64 3493
  store i8 19, ptr %t5, align 1
  %t9 = getelementptr i8, ptr @tags, i64 3497
  store i8 19, ptr %t9, align 1
  %k5 = getelementptr i32, ptr @keys, i64 3493
  store i32 77, ptr %k5, align 4
  %k9 = getelementptr i32, ptr @keys, i64 3497
  store i32 3, ptr %k9, align 4
  %at = call i32 @find_key(ptr @tags, ptr @keys, i32 3)
  %none = call i32 @find_key(ptr @tags, ptr @keys, i32 4)
  %bad1 = icmp ne i32 %at, 3497
  %bad2 = icmp ne i32 %none, -1
  %n = call i32 @products(i32 3, i32 5, i32 7, i32 11)
  ; 15 and 77: ((15 - 77) ^ 77) * 15 = -1695
  %bad3 = icmp ne i32 %n, -1695
  %b1 = zext i1 %bad1 to i32
  %b2 = select i1 %bad2, i32 2, i32 0
  %b3 = select i1 %bad3, i32 4, i32 0
  %o = or i32 %b1, %b2
  %all = or i32 %o, %b3
  ret i32 %all
}

declare i64 @llvm.cttz.i64(i64, i1) 
declare i32 @llvm.x86.sse2.pmovmskb.128(<16 x i8>) 
