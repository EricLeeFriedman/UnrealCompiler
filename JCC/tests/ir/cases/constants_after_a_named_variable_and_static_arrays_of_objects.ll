target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?z@@3HA" = dso_local global i32 3, align 4

@"?vv@@3HC" = dso_local global i32 1, align 4

@"?pair@@3UPair@@A" = dso_local global [4 x i8] c"\01\00\00\00", align 4

@"?elsewhere@@3PEAVElsewhere@@EA" = dso_local global ptr null, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  %v51 = alloca i32, align 4
  %v52 = alloca [2 x i32], align 4
  %v55 = alloca [3 x [4 x i8]], align 4
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v59 = alloca [16 x i8], align 8
  %v60 = alloca { ptr, i32 }, align 8
  %v61 = alloca [4 x i8], align 4
  %v62 = alloca [8 x i8], align 4
  store i32 1, ptr %v44, align 4
  store i32 0, ptr %v45, align 4
  store i32 3, ptr %v46, align 4
  %t0 = load i32, ptr @"?z@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?z@@3HA", align 4
  %t2 = call i32 @"?f@@YAHH@Z"(i32 3)
  store i32 %t2, ptr %v47, align 4
  store i32 4, ptr %v48, align 4
  %t3 = load atomic volatile i32, ptr @"?vv@@3HC" acquire, align 4
  %t4 = call i32 @"?f@@YAHH@Z"(i32 3)
  store i32 %t4, ptr %v49, align 4
  store i32 5, ptr %v51, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 8, i1 false)
  %t5 = call i32 @"?f@@YAHH@Z"(i32 1)
  store i32 %t5, ptr %v52, align 4
  %t6 = getelementptr inbounds i8, ptr %v52, i64 4
  %t7 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t7, ptr %t6, align 4
  %t8 = load i32, ptr %v46, align 4
  %t9 = load i32, ptr %v47, align 4
  %t10 = mul nsw i32 %t9, 2
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr %v48, align 4
  %t13 = mul nsw i32 %t12, 3
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v49, align 4
  %t16 = mul nsw i32 %t15, 5
  %t17 = add nsw i32 %t14, %t16
  %t18 = load i32, ptr @"static.50.0", align 4
  %t19 = mul nsw i32 %t18, 7
  %t20 = add nsw i32 %t17, %t19
  %t21 = load i32, ptr %v51, align 4
  %t22 = mul nsw i32 %t21, 11
  %t23 = add nsw i32 %t20, %t22
  %t24 = sext i32 0 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %v52, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 13
  %t29 = add nsw i32 %t23, %t28
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %v52, i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 17
  %t35 = add nsw i32 %t29, %t34
  store i32 %t35, ptr %v45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v55, ptr align 4 @.const.3, i64 12, i1 false)
  store ptr %v55, ptr %v56, align 8
  %t36 = load i32, ptr %v45, align 4
  %t37 = mul nsw i32 %t36, 3
  %t38 = sext i32 1 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr @"static.53.1", i64 %t39
  %t41 = load i32, ptr %t40, align 4
  %t42 = add nsw i32 %t37, %t41
  %t43 = sext i32 1 to i64
  %t44 = mul i64 %t43, 8
  %t45 = getelementptr inbounds i8, ptr @"static.54.2", i64 %t44
  %t46 = sext i32 1 to i64
  %t47 = mul i64 %t46, 4
  %t48 = getelementptr inbounds i8, ptr %t45, i64 %t47
  %t49 = load i32, ptr %t48, align 4
  %t50 = mul nsw i32 %t49, 5
  %t51 = add nsw i32 %t42, %t50
  %t52 = load ptr, ptr %v56, align 8
  %t53 = sext i32 2 to i64
  %t54 = mul i64 %t53, 4
  %t55 = getelementptr inbounds i8, ptr %t52, i64 %t54
  %t56 = load i32, ptr %t55, align 4
  %t57 = mul nsw i32 %t56, 7
  %t58 = add nsw i32 %t51, %t57
  store i32 %t58, ptr %v45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v57, ptr align 8 @.const.4, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v58, ptr align 8 @.const.5, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v59, ptr align 8 @.const.6, i64 16, i1 false)
  store { ptr, i32 } { ptr @"?one@S@@QEBAHXZ", i32 4 }, ptr %v60, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 4, i1 false)
  store i32 4, ptr %v61, align 4
  %t59 = getelementptr inbounds i8, ptr %v62, i64 4
  %t60 = getelementptr inbounds i8, ptr %v62, i64 4
  store i32 5, ptr %t60, align 4
  store ptr null, ptr @"?elsewhere@@3PEAVElsewhere@@EA", align 8
  %t61 = load i32, ptr %v45, align 4
  %t62 = mul nsw i32 %t61, 3
  %t63 = load ptr, ptr %v57, align 8
  %t64 = call i32 %t63(ptr %v61)
  %t65 = add nsw i32 %t62, %t64
  %t66 = load ptr, ptr %v58, align 8
  %t67 = icmp eq ptr %t66, null
  %t68 = zext i1 %t67 to i32
  %t69 = add nsw i32 %t65, %t68
  %t70 = getelementptr inbounds i8, ptr %v59, i64 8
  %t71 = load ptr, ptr %t70, align 8
  %t72 = call i32 %t71(ptr %v61)
  %t73 = add nsw i32 %t69, %t72
  %t74 = load { ptr, i32 }, ptr %v60, align 8
  %t75 = extractvalue { ptr, i32 } %t74, 0
  %t76 = extractvalue { ptr, i32 } %t74, 1
  %t77 = sext i32 %t76 to i64
  %t78 = getelementptr inbounds i8, ptr %v62, i64 %t77
  %t79 = call i32 %t75(ptr %t78)
  %t80 = add nsw i32 %t73, %t79
  %t81 = load ptr, ptr @"?elsewhere@@3PEAVElsewhere@@EA", align 8
  %t82 = icmp eq ptr %t81, null
  %t83 = zext i1 %t82 to i32
  %t84 = add nsw i32 %t80, %t83
  ret i32 %t84
}

define linkonce_odr dso_local i32 @"?f@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  br i1 false, label %L1, label %L2
L1:
  %t0 = load i32, ptr %v11, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ %t0, %L1 ], [ 50, %L2 ]
  ret i32 %t1
}

$"?f@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?two@S@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"?two@S@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?one@S@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?one@S@@QEBAHXZ" = comdat any

@"static.50.0" = internal constant i32 6, align 4

@"static.53.1" = internal constant [8 x i8] c"\03\00\00\00\03\00\00\00", align 4

@"static.54.2" = internal global [16 x i8] c"\03\00\00\00\03\00\00\00\03\00\00\00\03\00\00\00", align 16

@.const.3 = private unnamed_addr constant [12 x i8] c"\03\00\00\00\03\00\00\00\03\00\00\00", align 4

@.const.4 = private unnamed_addr constant <{ ptr }> <{ ptr @"?two@S@@QEBAHXZ" }>, align 8

@.const.5 = private unnamed_addr constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@.const.6 = private unnamed_addr constant <{ [8 x i8], ptr }> <{ [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"?two@S@@QEBAHXZ" }>, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

