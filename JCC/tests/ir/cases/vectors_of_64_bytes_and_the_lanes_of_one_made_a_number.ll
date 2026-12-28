target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?hash@@YA_JPEB_JE@Z"(ptr %a0, i8 %a1) noinline "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+avx512f,+avx512bw,+avx512vbmi" {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca i8, align 1
  %v20 = alloca <8 x i64>, align 64
  %v21 = alloca <8 x i64>, align 64
  %v22 = alloca <8 x i64>, align 64
  %v23 = alloca <8 x i64>, align 64
  %v24 = alloca i32, align 4
  %v25 = alloca i64, align 8
  store ptr %a0, ptr %v17, align 8
  store i8 %a1, ptr %v18, align 1
  store <8 x i64> zeroinitializer, ptr %v20, align 1
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load <8 x i64>, ptr %v20, align 1
  %t2 = load i8, ptr %v18, align 1
  %t4 = bitcast i8 %t2 to <8 x i1>
  %t3 = call <8 x i64> @llvm.masked.load.v8i64.p0(ptr %t0, i32 1, <8 x i1> %t4, <8 x i64> %t1)
  store <8 x i64> %t3, ptr %v21, align 1
  store <8 x i64> zeroinitializer, ptr %v22, align 1
  %t5 = sext i32 1 to i64
  store i64 %t5, ptr %v22, align 8
  %t6 = sext i32 2 to i64
  %t7 = getelementptr inbounds i8, ptr %v22, i64 8
  store i64 %t6, ptr %t7, align 8
  %t8 = sext i32 3 to i64
  %t9 = getelementptr inbounds i8, ptr %v22, i64 16
  store i64 %t8, ptr %t9, align 8
  %t10 = sext i32 4 to i64
  %t11 = getelementptr inbounds i8, ptr %v22, i64 24
  store i64 %t10, ptr %t11, align 8
  %t12 = sext i32 5 to i64
  %t13 = getelementptr inbounds i8, ptr %v22, i64 32
  store i64 %t12, ptr %t13, align 8
  %t14 = sext i32 6 to i64
  %t15 = getelementptr inbounds i8, ptr %v22, i64 40
  store i64 %t14, ptr %t15, align 8
  %t16 = sext i32 7 to i64
  %t17 = getelementptr inbounds i8, ptr %v22, i64 48
  store i64 %t16, ptr %t17, align 8
  %t18 = sext i32 8 to i64
  %t19 = getelementptr inbounds i8, ptr %v22, i64 56
  store i64 %t18, ptr %t19, align 8
  %t20 = load <8 x i64>, ptr %v21, align 1
  %t21 = load <8 x i64>, ptr %v22, align 1
  %t22 = call <8 x i64> @llvm.fshr.v8i64(<8 x i64> %t20, <8 x i64> %t20, <8 x i64> %t21)
  %t23 = load <8 x i64>, ptr %v21, align 1
  %t24 = bitcast <8 x i64> %t23 to <16 x i32>
  %t25 = load <8 x i64>, ptr %v22, align 1
  %t26 = bitcast <8 x i64> %t25 to <16 x i32>
  %t27 = call <16 x i32> @llvm.fshl.v16i32(<16 x i32> %t24, <16 x i32> %t24, <16 x i32> %t26)
  %t28 = bitcast <16 x i32> %t27 to <8 x i64>
  %t29 = add <8 x i64> %t22, %t28
  store <8 x i64> %t29, ptr %v23, align 1
  %t30 = load i8, ptr %v18, align 1
  %t31 = zext i8 %t30 to i32
  %t32 = ashr i32 %t31, 1
  %t33 = trunc i32 %t32 to i8
  %t34 = load <8 x i64>, ptr %v23, align 1
  %t35 = load <8 x i64>, ptr %v21, align 1
  %t37 = bitcast i8 %t33 to <8 x i1>
  %t36 = select <8 x i1> %t37, <8 x i64> %t34, <8 x i64> %t35
  store <8 x i64> %t36, ptr %v21, align 1
  %t38 = load <8 x i64>, ptr %v21, align 1
  %t39 = load <8 x i64>, ptr %v22, align 1
  %t41 = bitcast i8 255 to <8 x i1>
  %t42 = icmp slt <8 x i64> %t38, %t39
  %t43 = and <8 x i1> %t42, %t41
  %t40 = bitcast <8 x i1> %t43 to i8
  %t44 = zext i8 %t40 to i32
  store i32 %t44, ptr %v24, align 4
  %t45 = load <8 x i64>, ptr %v21, align 1
  %t46 = bitcast <8 x i64> %t45 to <64 x i8>
  %t47 = load <8 x i64>, ptr %v22, align 1
  %t48 = bitcast <8 x i64> %t47 to <64 x i8>
  %t50 = bitcast i64 18446744073709551615 to <64 x i1>
  %t51 = icmp ne <64 x i8> %t46, %t48
  %t52 = and <64 x i1> %t51, %t50
  %t49 = bitcast <64 x i1> %t52 to i64
  store i64 %t49, ptr %v25, align 8
  %t53 = load <8 x i64>, ptr %v21, align 1
  %t54 = bitcast <8 x i64> %t53 to <64 x i8>
  %t55 = load <8 x i64>, ptr %v22, align 1
  %t56 = bitcast <8 x i64> %t55 to <64 x i8>
  %t57 = load <8 x i64>, ptr %v23, align 1
  %t58 = bitcast <8 x i64> %t57 to <64 x i8>
  %t59 = call <64 x i8> @llvm.x86.avx512.vpermi2var.qi.512(<64 x i8> %t54, <64 x i8> %t56, <64 x i8> %t58)
  %t60 = bitcast <64 x i8> %t59 to <8 x i64>
  store <8 x i64> %t60, ptr %v21, align 1
  %t61 = load <8 x i64>, ptr %v21, align 1
  %t62 = call i64 @llvm.vector.reduce.add.v8i64(<8 x i64> %t61)
  %t63 = load i32, ptr %v24, align 4
  %t64 = zext i32 %t63 to i64
  %t65 = add nsw i64 %t62, %t64
  %t66 = load i64, ptr %v25, align 8
  %t67 = add nsw i64 %t65, %t66
  ret i64 %t67
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca <4 x i32>, align 16
  %v29 = alloca <4 x i32>, align 16
  %v30 = alloca <2 x i64>, align 16
  %v31 = alloca i32, align 4
  store <4 x i32> zeroinitializer, ptr %v28, align 1
  store i32 1, ptr %v28, align 4
  %t0 = getelementptr inbounds i8, ptr %v28, i64 4
  store i32 4294967280, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v28, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v28, i64 12
  store i32 4, ptr %t2, align 4
  store <4 x i32> zeroinitializer, ptr %v29, align 1
  store i32 1, ptr %v29, align 4
  %t3 = sub nsw i32 0, 5
  %t4 = getelementptr inbounds i8, ptr %v29, i64 4
  store i32 %t3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v29, i64 8
  store i32 3, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v29, i64 12
  store i32 4, ptr %t6, align 4
  store <2 x i64> zeroinitializer, ptr %v30, align 1
  %t7 = sext i32 5 to i64
  store i64 %t7, ptr %v30, align 8
  %t8 = sext i32 6 to i64
  %t9 = getelementptr inbounds i8, ptr %v30, i64 8
  store i64 %t8, ptr %t9, align 8
  %t10 = load <4 x i32>, ptr %v28, align 1
  %t11 = call i32 @llvm.vector.reduce.umax.v4i32(<4 x i32> %t10)
  %t12 = icmp eq i32 %t11, 4294967280
  %t13 = zext i1 %t12 to i32
  store i32 %t13, ptr %v31, align 4
  %t14 = load i32, ptr %v31, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = load <4 x i32>, ptr %v29, align 1
  %t17 = call i32 @llvm.vector.reduce.smax.v4i32(<4 x i32> %t16)
  %t18 = add nsw i32 %t15, %t17
  %t19 = load <4 x i32>, ptr %v29, align 1
  %t20 = call i32 @llvm.vector.reduce.smin.v4i32(<4 x i32> %t19)
  %t21 = add nsw i32 %t18, %t20
  %t22 = load <2 x i64>, ptr %v30, align 1
  %t23 = call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %t22)
  %t24 = trunc i64 %t23 to i32
  %t25 = add nsw i32 %t21, %t24
  store i32 %t25, ptr %v31, align 4
  %t26 = load i32, ptr %v31, align 4
  %t27 = mul nsw i32 %t26, 100
  %t28 = load <4 x i32>, ptr %v29, align 1
  %t29 = call i32 @llvm.vector.reduce.or.v4i32(<4 x i32> %t28)
  %t30 = add nsw i32 %t27, %t29
  %t31 = load <4 x i32>, ptr %v28, align 1
  %t32 = call i32 @llvm.vector.reduce.and.v4i32(<4 x i32> %t31)
  %t33 = add nsw i32 %t30, %t32
  store i32 %t33, ptr %v31, align 4
  %t34 = sext i32 0 to i64
  %t35 = mul i64 %t34, 8
  %t36 = getelementptr inbounds i8, ptr @"static.27.0", i64 %t35
  %t37 = load i64, ptr %t36, align 8
  %t38 = sext i32 9 to i64
  %t39 = icmp eq i64 %t37, %t38
  br i1 %t39, label %L1, label %L2
L1:
  %t40 = trunc i32 90 to i8
  %t41 = call i64 @"?hash@@YA_JPEB_JE@Z"(ptr @"static.27.0", i8 %t40)
  %t42 = trunc i64 %t41 to i32
  %t43 = load i32, ptr %v31, align 4
  %t44 = add nsw i32 %t43, %t42
  store i32 %t44, ptr %v31, align 4
  br label %L2
L2:
  %t45 = load i32, ptr %v31, align 4
  ret i32 %t45
}

declare <8 x i64> @llvm.masked.load.v8i64.p0(ptr, i32, <8 x i1>, <8 x i64>)

declare <8 x i64> @llvm.fshr.v8i64(<8 x i64>, <8 x i64>, <8 x i64>)

declare <16 x i32> @llvm.fshl.v16i32(<16 x i32>, <16 x i32>, <16 x i32>)

declare <64 x i8> @llvm.x86.avx512.vpermi2var.qi.512(<64 x i8>, <64 x i8>, <64 x i8>)

declare i64 @llvm.vector.reduce.add.v8i64(<8 x i64>)

declare i32 @llvm.vector.reduce.umax.v4i32(<4 x i32>)

declare i32 @llvm.vector.reduce.smax.v4i32(<4 x i32>)

declare i32 @llvm.vector.reduce.smin.v4i32(<4 x i32>)

declare i64 @llvm.vector.reduce.add.v2i64(<2 x i64>)

declare i32 @llvm.vector.reduce.or.v4i32(<4 x i32>)

declare i32 @llvm.vector.reduce.and.v4i32(<4 x i32>)

@"static.27.0" = internal global [64 x i8] c"\01\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00\05\00\00\00\00\00\00\00\06\00\00\00\00\00\00\00\07\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", align 16

