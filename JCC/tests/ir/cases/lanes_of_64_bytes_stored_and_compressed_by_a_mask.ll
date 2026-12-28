target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pack@@YAHPEAXPEB_JI@Z"(ptr %a0, ptr %a1, i32 %a2) noinline "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+avx512f,+avx512bw,+avx512dq,+avx512vbmi2" {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  %v23 = alloca <8 x i64>, align 64
  %v24 = alloca <8 x i64>, align 64
  %v25 = alloca <16 x i32>, align 64
  %v26 = alloca <32 x i16>, align 64
  %v27 = alloca <8 x i64>, align 64
  %v28 = alloca <64 x i8>, align 64
  %v29 = alloca <4 x i64>, align 32
  %v30 = alloca <4 x i32>, align 16
  %v31 = alloca i32, align 4
  store ptr %a0, ptr %v19, align 8
  store ptr %a1, ptr %v20, align 8
  store i32 %a2, ptr %v21, align 4
  store <8 x i64> zeroinitializer, ptr %v23, align 1
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load <8 x i64>, ptr %v23, align 1
  %t3 = bitcast i8 255 to <8 x i1>
  %t2 = call <8 x i64> @llvm.masked.load.v8i64.p0(ptr %t0, i32 1, <8 x i1> %t3, <8 x i64> %t1)
  store <8 x i64> %t2, ptr %v24, align 1
  %t4 = load <8 x i64>, ptr %v24, align 1
  %t5 = bitcast <8 x i64> %t4 to <64 x i8>
  %t6 = load <8 x i64>, ptr %v23, align 1
  %t7 = bitcast <8 x i64> %t6 to <64 x i8>
  %t8 = call <64 x i8> @llvm.x86.avx512.pshuf.b.512(<64 x i8> %t5, <64 x i8> %t7)
  %t9 = bitcast <64 x i8> %t8 to <8 x i64>
  store <8 x i64> %t9, ptr %v24, align 1
  %t10 = load <8 x i64>, ptr %v24, align 1
  %t11 = bitcast <8 x i64> %t10 to <16 x i32>
  %t12 = load <8 x i64>, ptr %v23, align 1
  %t13 = bitcast <8 x i64> %t12 to <16 x i32>
  %t14 = load i32, ptr %v21, align 4
  %t15 = trunc i32 %t14 to i16
  %t17 = bitcast i16 %t15 to <16 x i1>
  %t16 = call <16 x i32> @llvm.x86.avx512.mask.compress.v16i32(<16 x i32> %t11, <16 x i32> %t13, <16 x i1> %t17)
  store <16 x i32> %t16, ptr %v25, align 1
  %t18 = load <8 x i64>, ptr %v24, align 1
  %t19 = bitcast <8 x i64> %t18 to <32 x i16>
  %t20 = load <16 x i32>, ptr %v25, align 1
  %t21 = bitcast <16 x i32> %t20 to <32 x i16>
  %t22 = load i32, ptr %v21, align 4
  %t24 = bitcast i32 %t22 to <32 x i1>
  %t23 = call <32 x i16> @llvm.x86.avx512.mask.compress.v32i16(<32 x i16> %t19, <32 x i16> %t21, <32 x i1> %t24)
  store <32 x i16> %t23, ptr %v26, align 1
  %t25 = load <8 x i64>, ptr %v24, align 1
  %t26 = load <8 x i64>, ptr %v23, align 1
  %t27 = load i32, ptr %v21, align 4
  %t28 = trunc i32 %t27 to i8
  %t30 = bitcast i8 %t28 to <8 x i1>
  %t29 = call <8 x i64> @llvm.x86.avx512.mask.compress.v8i64(<8 x i64> %t25, <8 x i64> %t26, <8 x i1> %t30)
  store <8 x i64> %t29, ptr %v27, align 1
  %t31 = load <8 x i64>, ptr %v27, align 1
  %t32 = bitcast <8 x i64> %t31 to <64 x i8>
  %t33 = load <32 x i16>, ptr %v26, align 1
  %t34 = bitcast <32 x i16> %t33 to <64 x i8>
  %t35 = load i32, ptr %v21, align 4
  %t36 = zext i32 %t35 to i64
  %t38 = bitcast i64 %t36 to <64 x i1>
  %t37 = call <64 x i8> @llvm.x86.avx512.mask.compress.v64i8(<64 x i8> %t32, <64 x i8> %t34, <64 x i1> %t38)
  store <64 x i8> %t37, ptr %v28, align 1
  %t39 = load ptr, ptr %v19, align 8
  %t40 = load <16 x i32>, ptr %v25, align 1
  %t41 = load i32, ptr %v21, align 4
  %t42 = trunc i32 %t41 to i16
  %t44 = bitcast i16 %t42 to <16 x i1>
  call void @llvm.masked.store.v16i32.p0(<16 x i32> %t40, ptr %t39, i32 1, <16 x i1> %t44)
  %t45 = load ptr, ptr %v19, align 8
  %t46 = load <32 x i16>, ptr %v26, align 1
  %t47 = load i32, ptr %v21, align 4
  %t49 = bitcast i32 %t47 to <32 x i1>
  call void @llvm.masked.store.v32i16.p0(<32 x i16> %t46, ptr %t45, i32 1, <32 x i1> %t49)
  %t50 = load ptr, ptr %v19, align 8
  %t51 = load <8 x i64>, ptr %v27, align 1
  %t52 = load i32, ptr %v21, align 4
  %t53 = trunc i32 %t52 to i8
  %t55 = bitcast i8 %t53 to <8 x i1>
  call void @llvm.masked.store.v8i64.p0(<8 x i64> %t51, ptr %t50, i32 1, <8 x i1> %t55)
  %t56 = load ptr, ptr %v19, align 8
  %t57 = load <64 x i8>, ptr %v28, align 1
  %t58 = load i32, ptr %v21, align 4
  %t59 = zext i32 %t58 to i64
  %t61 = bitcast i64 %t59 to <64 x i1>
  call void @llvm.masked.store.v64i8.p0(<64 x i8> %t57, ptr %t56, i32 1, <64 x i1> %t61)
  %t62 = load <8 x i64>, ptr %v27, align 1
  %t63 = shufflevector <8 x i64> %t62, <8 x i64> poison, <4 x i32> <i32 4, i32 5, i32 6, i32 7>
  store <4 x i64> %t63, ptr %v29, align 1
  %t64 = load <16 x i32>, ptr %v25, align 1
  %t65 = load i32, ptr %v21, align 4
  %t66 = trunc i32 %t65 to i8
  %t67 = shufflevector <16 x i32> %t64, <16 x i32> poison, <4 x i32> <i32 12, i32 13, i32 14, i32 15>
  %t68 = bitcast i8 %t66 to <8 x i1>
  %t69 = shufflevector <8 x i1> %t68, <8 x i1> poison, <4 x i32> <i32 0, i32 1, i32 2, i32 3>
  %t70 = select <4 x i1> %t69, <4 x i32> %t67, <4 x i32> zeroinitializer
  store <4 x i32> %t70, ptr %v30, align 1
  %t71 = load <16 x i32>, ptr %v25, align 1
  %t72 = load <4 x i64>, ptr %v29, align 1
  %t73 = bitcast <4 x i64> %t72 to <8 x i32>
  %t74 = load i32, ptr %v21, align 4
  %t75 = trunc i32 %t74 to i8
  %t76 = shufflevector <16 x i32> %t71, <16 x i32> poison, <8 x i32> <i32 0, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7>
  %t77 = bitcast i8 %t75 to <8 x i1>
  %t78 = select <8 x i1> %t77, <8 x i32> %t76, <8 x i32> %t73
  %t79 = bitcast <8 x i32> %t78 to <4 x i64>
  %t80 = load <4 x i64>, ptr %v29, align 1
  %t81 = add <4 x i64> %t80, %t79
  store <4 x i64> %t81, ptr %v29, align 1
  %t82 = load <8 x i64>, ptr %v27, align 1
  %t83 = load <4 x i32>, ptr %v30, align 1
  %t84 = bitcast <4 x i32> %t83 to <2 x i64>
  %t85 = shufflevector <8 x i64> %t82, <8 x i64> poison, <2 x i32> <i32 4, i32 5>
  %t86 = bitcast <2 x i64> %t85 to <4 x i32>
  %t87 = load <4 x i32>, ptr %v30, align 1
  %t88 = add <4 x i32> %t87, %t86
  store <4 x i32> %t88, ptr %v30, align 1
  %t89 = load <4 x i64>, ptr %v29, align 1
  %t90 = bitcast <4 x i64> %t89 to <8 x i32>
  %t91 = load ptr, ptr %v19, align 8
  store <8 x i32> %t90, ptr %t91, align 1
  %t92 = load <4 x i32>, ptr %v30, align 1
  %t93 = load ptr, ptr %v19, align 8
  %t94 = load <4 x i32>, ptr %t93, align 1
  %t95 = add <4 x i32> %t94, %t92
  store <4 x i32> %t95, ptr %t93, align 1
  %t96 = load i32, ptr %v21, align 4
  %t97 = trunc i32 %t96 to i8
  %t98 = load i32, ptr %v21, align 4
  %t99 = lshr i32 %t98, 8
  %t100 = trunc i32 %t99 to i8
  %t101 = or i8 %t97, %t100
  %t102 = icmp eq i8 %t101, 0
  %t103 = zext i1 %t102 to i32
  store i32 %t103, ptr %v31, align 4
  %t104 = load i32, ptr %v31, align 4
  %t105 = mul nsw i32 %t104, 2
  %t106 = load i32, ptr %v21, align 4
  %t107 = trunc i32 %t106 to i16
  %t108 = load i32, ptr %v21, align 4
  %t109 = xor i32 %t108, -1
  %t110 = trunc i32 %t109 to i16
  %t111 = or i16 %t107, %t110
  %t112 = icmp eq i16 %t111, -1
  %t113 = zext i1 %t112 to i32
  %t114 = add nsw i32 %t105, %t113
  store i32 %t114, ptr %v31, align 4
  %t115 = load i32, ptr %v31, align 4
  %t116 = mul nsw i32 %t115, 2
  %t117 = load i32, ptr %v21, align 4
  %t118 = or i32 %t117, 0
  %t119 = icmp eq i32 %t118, 0
  %t120 = zext i1 %t119 to i32
  %t121 = add nsw i32 %t116, %t120
  store i32 %t121, ptr %v31, align 4
  %t122 = load i32, ptr %v31, align 4
  %t123 = mul nsw i32 %t122, 2
  %t124 = load i32, ptr %v21, align 4
  %t125 = zext i32 %t124 to i64
  %t126 = or i64 %t125, 18446744073709551615
  %t127 = icmp eq i64 %t126, -1
  %t128 = zext i1 %t127 to i32
  %t129 = add nsw i32 %t123, %t128
  ret i32 %t129
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"static.33.0", i64 %t1
  %t3 = load i64, ptr %t2, align 8
  %t4 = sext i32 9 to i64
  %t5 = icmp eq i64 %t3, %t4
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = call i32 @"?pack@@YAHPEAXPEB_JI@Z"(ptr @"static.33.0", ptr @"static.33.0", i32 90)
  ret i32 %t6
L2:
  %t7 = sext i32 7 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr @"static.33.0", i64 %t8
  %t10 = load i64, ptr %t9, align 8
  %t11 = trunc i64 %t10 to i32
  ret i32 %t11
}

declare <8 x i64> @llvm.masked.load.v8i64.p0(ptr, i32, <8 x i1>, <8 x i64>)

declare <64 x i8> @llvm.x86.avx512.pshuf.b.512(<64 x i8>, <64 x i8>)

declare <16 x i32> @llvm.x86.avx512.mask.compress.v16i32(<16 x i32>, <16 x i32>, <16 x i1>)

declare <32 x i16> @llvm.x86.avx512.mask.compress.v32i16(<32 x i16>, <32 x i16>, <32 x i1>)

declare <8 x i64> @llvm.x86.avx512.mask.compress.v8i64(<8 x i64>, <8 x i64>, <8 x i1>)

declare <64 x i8> @llvm.x86.avx512.mask.compress.v64i8(<64 x i8>, <64 x i8>, <64 x i1>)

declare void @llvm.masked.store.v16i32.p0(<16 x i32>, ptr, i32, <16 x i1>)

declare void @llvm.masked.store.v32i16.p0(<32 x i16>, ptr, i32, <32 x i1>)

declare void @llvm.masked.store.v8i64.p0(<8 x i64>, ptr, i32, <8 x i1>)

declare void @llvm.masked.store.v64i8.p0(<64 x i8>, ptr, i32, <64 x i1>)

@"static.33.0" = internal global [64 x i8] c"\01\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00\05\00\00\00\00\00\00\00\06\00\00\00\00\00\00\00\07\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", align 16

