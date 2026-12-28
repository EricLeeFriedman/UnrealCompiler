target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?number@@3HA" = dso_local global i32 9, align 4

@"?row@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

@"?pairs@@3PAUPair@@A" = dso_local global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 16

@"?nested@@3PAUNested@@A" = dso_local global [64 x i8] c"\01\00\00\00\02\00\00\00\03\00\04\00\05\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00\0B\00\00\00\0C\00\00\00\0D\00\0E\00\0F\00\00\00\10\00\00\00\11\00\00\00\12\00\00\00\13\00\00\00", align 16

define dso_local i32 @"?one@@YAHXZ"() {
L0:
  ret i32 10
}

define dso_local i32 @"?two@@YAHXZ"() {
L0:
  ret i32 20
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v42 = alloca i32, align 4
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca i64, align 8
  %v53 = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store i32 0, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v43, ptr align 8 @.const.0, i64 8, i1 false)
  %t0 = load i32, ptr %v42, align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v44, ptr align 8 @.const.1, i64 8, i1 false)
  %t5 = load i32, ptr %v42, align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = load ptr, ptr %v44, align 8
  %t8 = icmp eq ptr %t7, null
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  store i32 %t10, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v45, ptr align 8 @.const.2, i64 8, i1 false)
  %t11 = load i32, ptr %v42, align 4
  %t12 = mul nsw i32 %t11, 3
  %t13 = load ptr, ptr %v45, align 8
  %t14 = call i32 %t13()
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v47, ptr align 8 @.const.4, i64 8, i1 false)
  %t16 = load i32, ptr %v42, align 4
  %t17 = mul nsw i32 %t16, 3
  %t18 = load ptr, ptr %v47, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t17, %t19
  store i32 %t20, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v48, ptr align 8 @.const.5, i64 8, i1 false)
  %t21 = load i32, ptr %v42, align 4
  %t22 = mul nsw i32 %t21, 3
  %t23 = load ptr, ptr %v48, align 8
  %t24 = sext i32 0 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t22, %t27
  %t29 = load ptr, ptr %v48, align 8
  %t30 = sub nsw i32 0, 1
  %t31 = sext i32 %t30 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr %t29, i64 %t32
  %t34 = load i32, ptr %t33, align 4
  %t35 = add nsw i32 %t28, %t34
  store i32 %t35, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v49, ptr align 8 @.const.6, i64 8, i1 false)
  %t36 = load i32, ptr %v42, align 4
  %t37 = mul nsw i32 %t36, 3
  %t38 = load ptr, ptr %v49, align 8
  %t39 = getelementptr inbounds i8, ptr %t38, i64 4
  %t40 = load i32, ptr %t39, align 4
  %t41 = add nsw i32 %t37, %t40
  %t42 = load ptr, ptr %v49, align 8
  %t43 = sext i32 1 to i64
  %t44 = mul i64 %t43, 8
  %t45 = getelementptr inbounds i8, ptr %t42, i64 %t44
  %t46 = load i32, ptr %t45, align 4
  %t47 = add nsw i32 %t41, %t46
  store i32 %t47, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v50, ptr align 8 @.const.7, i64 8, i1 false)
  %t48 = load i32, ptr %v42, align 4
  %t49 = mul nsw i32 %t48, 3
  %t50 = load ptr, ptr %v50, align 8
  %t51 = sext i32 3 to i64
  %t52 = mul i64 %t51, 4
  %t53 = getelementptr inbounds i8, ptr %t50, i64 %t52
  %t54 = load i32, ptr %t53, align 4
  %t55 = add nsw i32 %t49, %t54
  store i32 %t55, ptr %v42, align 4
  store i64 4, ptr %v51, align 8
  %t56 = load i32, ptr %v42, align 4
  %t57 = mul nsw i32 %t56, 3
  %t58 = load i64, ptr %v51, align 8
  %t59 = trunc i64 %t58 to i32
  %t60 = add nsw i32 %t57, %t59
  store i32 %t60, ptr %v42, align 4
  %t61 = load i32, ptr %v42, align 4
  %t62 = mul nsw i32 %t61, 3
  %t63 = load ptr, ptr @"static.52.1", align 8
  %t64 = call i32 %t63()
  %t65 = add nsw i32 %t62, %t64
  store i32 %t65, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v53, ptr align 8 @.const.9, i64 8, i1 false)
  %t66 = load i32, ptr %v42, align 4
  %t67 = mul nsw i32 %t66, 3
  %t68 = load ptr, ptr %v53, align 8
  %t69 = load i32, ptr %t68, align 4
  %t70 = add nsw i32 %t67, %t69
  store i32 %t70, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v54, ptr align 8 @.const.10, i64 8, i1 false)
  %t71 = load i32, ptr %v42, align 4
  %t72 = mul nsw i32 %t71, 3
  %t73 = load ptr, ptr %v54, align 8
  %t74 = load i16, ptr %t73, align 2
  %t75 = sext i16 %t74 to i32
  %t76 = add nsw i32 %t72, %t75
  %t77 = load ptr, ptr %v54, align 8
  %t78 = sub nsw i32 0, 1
  %t79 = sext i32 %t78 to i64
  %t80 = mul i64 %t79, 2
  %t81 = getelementptr inbounds i8, ptr %t77, i64 %t80
  %t82 = load i16, ptr %t81, align 2
  %t83 = sext i16 %t82 to i32
  %t84 = add nsw i32 %t76, %t83
  store i32 %t84, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v55, ptr align 8 @.const.11, i64 8, i1 false)
  %t85 = load i32, ptr %v42, align 4
  %t86 = mul nsw i32 %t85, 3
  %t87 = load ptr, ptr %v55, align 8
  %t88 = getelementptr inbounds i8, ptr %t87, i64 4
  %t89 = load i32, ptr %t88, align 4
  %t90 = add nsw i32 %t86, %t89
  store i32 %t90, ptr %v42, align 4
  %t91 = load i32, ptr %v42, align 4
  ret i32 %t91
}

@.const.0 = private unnamed_addr constant <{ ptr }> <{ ptr @"?number@@3HA" }>, align 8

@.const.1 = private unnamed_addr constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@.const.2 = private unnamed_addr constant <{ ptr }> <{ ptr @"?one@@YAHXZ" }>, align 8

@"static.46.0" = internal global i32 4, align 4

@.const.4 = private unnamed_addr constant <{ ptr }> <{ ptr @"static.46.0" }>, align 8

@.const.5 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?row@@3PAHA", i64 8) }>, align 8

@.const.6 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?pairs@@3PAUPair@@A", i64 8) }>, align 8

@.const.7 = private unnamed_addr constant <{ ptr }> <{ ptr @"?row@@3PAHA" }>, align 8

@"static.52.1" = internal constant <{ ptr }> <{ ptr @"?one@@YAHXZ" }>, align 8

@.const.9 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?nested@@3PAUNested@@A", i64 60) }>, align 8

@.const.10 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?nested@@3PAUNested@@A", i64 44) }>, align 8

@.const.11 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?nested@@3PAUNested@@A", i64 32) }>, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

