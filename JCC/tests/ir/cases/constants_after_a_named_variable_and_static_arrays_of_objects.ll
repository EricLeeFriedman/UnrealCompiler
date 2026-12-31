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
  %t3 = call i32 @"?f@@YAHH@Z"(i32 3)
  store i32 %t3, ptr %v49, align 4
  store i32 5, ptr %v51, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 8, i1 false)
  %t4 = call i32 @"?f@@YAHH@Z"(i32 1)
  store i32 %t4, ptr %v52, align 4
  %t5 = getelementptr inbounds i8, ptr %v52, i64 4
  %t6 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t6, ptr %t5, align 4
  %t7 = load i32, ptr %v46, align 4
  %t8 = load i32, ptr %v47, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr %v48, align 4
  %t12 = mul nsw i32 %t11, 3
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr %v49, align 4
  %t15 = mul nsw i32 %t14, 5
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i32, ptr @"static.50.0", align 4
  %t18 = mul nsw i32 %t17, 7
  %t19 = add nsw i32 %t16, %t18
  %t20 = load i32, ptr %v51, align 4
  %t21 = mul nsw i32 %t20, 11
  %t22 = add nsw i32 %t19, %t21
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %v52, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 13
  %t28 = add nsw i32 %t22, %t27
  %t29 = sext i32 1 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %v52, i64 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 17
  %t34 = add nsw i32 %t28, %t33
  store i32 %t34, ptr %v45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v55, ptr align 4 @.const.3, i64 12, i1 false)
  store ptr %v55, ptr %v56, align 8
  %t35 = load i32, ptr %v45, align 4
  %t36 = mul nsw i32 %t35, 3
  %t37 = sext i32 1 to i64
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr @"static.53.1", i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = add nsw i32 %t36, %t40
  %t42 = sext i32 1 to i64
  %t43 = mul i64 %t42, 8
  %t44 = getelementptr inbounds i8, ptr @"static.54.2", i64 %t43
  %t45 = sext i32 1 to i64
  %t46 = mul i64 %t45, 4
  %t47 = getelementptr inbounds i8, ptr %t44, i64 %t46
  %t48 = load i32, ptr %t47, align 4
  %t49 = mul nsw i32 %t48, 5
  %t50 = add nsw i32 %t41, %t49
  %t51 = load ptr, ptr %v56, align 8
  %t52 = sext i32 2 to i64
  %t53 = mul i64 %t52, 4
  %t54 = getelementptr inbounds i8, ptr %t51, i64 %t53
  %t55 = load i32, ptr %t54, align 4
  %t56 = mul nsw i32 %t55, 7
  %t57 = add nsw i32 %t50, %t56
  store i32 %t57, ptr %v45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v57, ptr align 8 @.const.4, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v58, ptr align 8 @.const.5, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v59, ptr align 8 @.const.6, i64 16, i1 false)
  %t58 = insertvalue { ptr, i32 } zeroinitializer, ptr @"?one@S@@QEBAHXZ", 0
  %t59 = extractvalue { ptr, i32 } %t58, 0
  %t60 = extractvalue { ptr, i32 } %t58, 1
  %t61 = add i32 %t60, 4
  %t62 = insertvalue { ptr, i32 } %t58, i32 %t61, 1
  %t63 = icmp eq ptr %t59, null
  %t64 = select i1 %t63, { ptr, i32 } zeroinitializer, { ptr, i32 } %t62
  store { ptr, i32 } %t64, ptr %v60, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 4, i1 false)
  store i32 4, ptr %v61, align 4
  %t65 = getelementptr inbounds i8, ptr %v62, i64 4
  %t66 = getelementptr inbounds i8, ptr %v62, i64 4
  store i32 5, ptr %t66, align 4
  store ptr null, ptr @"?elsewhere@@3PEAVElsewhere@@EA", align 8
  %t67 = load i32, ptr %v45, align 4
  %t68 = mul nsw i32 %t67, 3
  %t69 = load ptr, ptr %v57, align 8
  %t70 = call i32 %t69(ptr %v61)
  %t71 = add nsw i32 %t68, %t70
  %t72 = load ptr, ptr %v58, align 8
  %t73 = icmp eq ptr %t72, null
  %t74 = zext i1 %t73 to i32
  %t75 = add nsw i32 %t71, %t74
  %t76 = getelementptr inbounds i8, ptr %v59, i64 8
  %t77 = load ptr, ptr %t76, align 8
  %t78 = call i32 %t77(ptr %v61)
  %t79 = add nsw i32 %t75, %t78
  %t80 = load { ptr, i32 }, ptr %v60, align 8
  %t81 = extractvalue { ptr, i32 } %t80, 0
  %t82 = extractvalue { ptr, i32 } %t80, 1
  %t83 = sext i32 %t82 to i64
  %t84 = getelementptr inbounds i8, ptr %v62, i64 %t83
  %t85 = call i32 %t81(ptr %t84)
  %t86 = add nsw i32 %t79, %t85
  %t87 = load ptr, ptr @"?elsewhere@@3PEAVElsewhere@@EA", align 8
  %t88 = icmp eq ptr %t87, null
  %t89 = zext i1 %t88 to i32
  %t90 = add nsw i32 %t86, %t89
  ret i32 %t90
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

