target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?points@@YAHAEBUPoint@@@Z"(ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  %v54 = alloca [8 x i8], align 4
  %v55 = alloca [8 x i8], align 4
  %v56 = alloca [3 x [8 x i8]], align 4
  store ptr %a0, ptr %v52, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 1 to float
  store float %t0, ptr %v54, align 4
  %t1 = getelementptr inbounds i8, ptr %v54, i64 4
  %t2 = sitofp i32 2 to float
  store float %t2, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 8, i1 false)
  %t3 = sitofp i32 3 to float
  store float %t3, ptr %v55, align 4
  %t4 = getelementptr inbounds i8, ptr %v55, i64 4
  %t5 = sitofp i32 4 to float
  store float %t5, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 24, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v56, ptr align 4 %v54, i64 8, i1 false)
  %t6 = getelementptr inbounds i8, ptr %v56, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t6, ptr align 4 %v55, i64 8, i1 false)
  %t7 = getelementptr inbounds i8, ptr %v56, i64 16
  %t8 = load ptr, ptr %v52, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t7, ptr align 4 %t8, i64 8, i1 false)
  %t9 = sext i32 2 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %v56, i64 %t10
  %t12 = load float, ptr %t11, align 4
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %v56, i64 %t14
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = load float, ptr %t16, align 4
  %t18 = fadd float %t12, %t17
  %t19 = fptosi float %t18 to i32
  %t20 = udiv i64 24, 8
  %t21 = sext i32 %t19 to i64
  %t22 = add i64 %t21, %t20
  %t23 = trunc i64 %t22 to i32
  ret i32 %t23
}

define dso_local i32 @"?more@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = sitofp i32 5 to float
  store float %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = sitofp i32 6 to float
  store float %t2, ptr %t1, align 4
  %t3 = call i32 @"?points@@YAHAEBUPoint@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v59 = alloca [2 x [16 x i8]], align 8
  %v60 = alloca [3 x [16 x i8]], align 8
  %v61 = alloca [2 x [16 x i8]], align 8
  %v63 = alloca [3 x [2 x i8]], align 2
  %v64 = alloca [3 x [4 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 32, i1 false)
  %t0 = call ptr @"??0V@@QEAA@PEBD@Z"(ptr %v59, ptr @.str.0)
  %t1 = getelementptr inbounds i8, ptr %v59, i64 16
  %t2 = call ptr @"??0V@@QEAA@PEBD@Z"(ptr %t1, ptr @.str.1)
  call void @llvm.memset.p0.i64(ptr align 8 %v60, i8 0, i64 48, i1 false)
  %t3 = call ptr @"??0?$TV@D@@QEAA@PEBD@Z"(ptr %v60, ptr @.str.2)
  %t4 = getelementptr inbounds i8, ptr %v60, i64 16
  %t5 = call ptr @"??0?$TV@D@@QEAA@PEBD@Z"(ptr %t4, ptr @.str.3)
  %t6 = getelementptr inbounds i8, ptr %v60, i64 32
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 16
  %t9 = getelementptr inbounds i8, ptr %v59, i64 %t8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call ptr @"??0?$TV@D@@QEAA@PEBD@Z"(ptr %t6, ptr %t10)
  call void @llvm.memset.p0.i64(ptr align 8 %v61, i8 0, i64 32, i1 false)
  %t12 = call ptr @"??0?$TV@D@@QEAA@PEBD@Z"(ptr %v61, ptr @.str.4)
  %t13 = getelementptr inbounds i8, ptr %v61, i64 16
  %t14 = call ptr @"??0?$TV@D@@QEAA@PEBD@Z"(ptr %t13, ptr @.str.5)
  %t15 = load atomic i32, ptr @"static.62.0.guard" unordered, align 4
  %t16 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp sgt i32 %t15, %t17
  br i1 %t18, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.62.0.guard")
  %t19 = load atomic i32, ptr @"static.62.0.guard" unordered, align 4
  %t20 = icmp eq i32 %t19, -1
  br i1 %t20, label %L2, label %L3
L2:
  %v62 = getelementptr inbounds i8, ptr @"static.62.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v62, i8 0, i64 48, i1 false)
  %t21 = call ptr @"??0?$TV@D@@QEAA@PEBD@Z"(ptr %v62, ptr @.str.6)
  %t22 = getelementptr inbounds i8, ptr %v62, i64 16
  %t23 = call ptr @"??0?$TV@D@@QEAA@PEBD@Z"(ptr %t22, ptr @.str.7)
  %t24 = getelementptr inbounds i8, ptr %v62, i64 32
  %t25 = call ptr @"??0?$TV@D@@QEAA@PEBD@Z"(ptr %t24, ptr @.str.8)
  call void @_Init_thread_footer(ptr @"static.62.0.guard")
  br label %L3
L3:
  call void @llvm.memset.p0.i64(ptr align 2 %v63, i8 0, i64 6, i1 false)
  call void @"?From@Declared@@SA?AU1@H@Z"(ptr sret([2 x i8]) align 2 %v63, i32 1)
  %t26 = getelementptr inbounds i8, ptr %v63, i64 2
  call void @"?From@Declared@@SA?AU1@H@Z"(ptr sret([2 x i8]) align 2 %t26, i32 2)
  %t27 = getelementptr inbounds i8, ptr %v63, i64 4
  %t28 = call ptr @"??0Declared@@QEAA@XZ"(ptr %t27)
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 4, i1 false)
  store i32 1, ptr %v64, align 4
  %t29 = getelementptr inbounds i8, ptr %v64, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t29, i8 0, i64 4, i1 false)
  store i32 2, ptr %t29, align 4
  %t30 = getelementptr inbounds i8, ptr %v64, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t30, i8 0, i64 4, i1 false)
  store i32 3, ptr %t30, align 4
  %t31 = call i32 @"?more@@YAHXZ"()
  %t32 = sext i32 1 to i64
  %t33 = mul i64 %t32, 16
  %t34 = getelementptr inbounds i8, ptr %v59, i64 %t33
  %t35 = getelementptr inbounds i8, ptr %t34, i64 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = add nsw i32 %t31, %t36
  %t38 = sext i32 2 to i64
  %t39 = mul i64 %t38, 16
  %t40 = getelementptr inbounds i8, ptr %v60, i64 %t39
  %t41 = getelementptr inbounds i8, ptr %t40, i64 8
  %t42 = load i32, ptr %t41, align 4
  %t43 = add nsw i32 %t37, %t42
  %t44 = sext i32 2 to i64
  %t45 = mul i64 %t44, 4
  %t46 = getelementptr inbounds i8, ptr %v64, i64 %t45
  %t47 = load i32, ptr %t46, align 4
  %t48 = add nsw i32 %t43, %t47
  %t49 = call i32 @"??$names@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 3)
  %t50 = add nsw i32 %t48, %t49
  %t51 = sext i32 %t50 to i64
  %t52 = add i64 %t51, 48
  %t53 = sext i32 0 to i64
  %t54 = mul i64 %t53, 16
  %t55 = getelementptr inbounds i8, ptr %v61, i64 %t54
  %t56 = getelementptr inbounds i8, ptr %t55, i64 8
  %t57 = load i32, ptr %t56, align 4
  %t58 = sext i32 %t57 to i64
  %t59 = add i64 %t52, %t58
  %t60 = add i64 %t59, 32
  %t61 = sext i32 2 to i64
  %t62 = mul i64 %t61, 16
  %t63 = getelementptr inbounds i8, ptr @"static.62.0", i64 %t62
  %t64 = getelementptr inbounds i8, ptr %t63, i64 8
  %t65 = load i32, ptr %t64, align 4
  %t66 = sext i32 %t65 to i64
  %t67 = add i64 %t60, %t66
  %t68 = sext i32 1 to i64
  %t69 = mul i64 %t68, 2
  %t70 = getelementptr inbounds i8, ptr %v63, i64 %t69
  %t71 = load i16, ptr %t70, align 2
  %t72 = zext i16 %t71 to i64
  %t73 = add i64 %t67, %t72
  %t74 = add i64 %t73, 6
  %t75 = trunc i64 %t74 to i32
  ret i32 %t75
}

define linkonce_odr dso_local ptr @"??0V@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %v15, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = icmp ne i8 %t10, 0
  br i1 %t11, label %L2, label %L3
L2:
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %t13, align 4
  br label %L1
L3:
  %t16 = load ptr, ptr %this.addr, align 8
  ret ptr %t16
}

$"??0V@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TV@D@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %v23, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = icmp ne i8 %t10, 0
  br i1 %t11, label %L2, label %L3
L2:
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %t13, align 4
  br label %L1
L3:
  %t16 = load ptr, ptr %this.addr, align 8
  ret ptr %t16
}

$"??0?$TV@D@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local void @"?From@Declared@@SA?AU1@H@Z"(ptr sret([2 x i8]) align 2 %ret, i32 %a0) comdat {
L0:
  %v35 = alloca i32, align 4
  %v37 = alloca [2 x i8], align 2
  store i32 %a0, ptr %v35, align 4
  %t0 = call ptr @"??0Declared@@QEAA@XZ"(ptr %v37)
  %t1 = load i32, ptr %v35, align 4
  %t2 = trunc i32 %t1 to i16
  store i16 %t2, ptr %v37, align 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %ret, ptr align 2 %v37, i64 2, i1 false)
  ret void
}

$"?From@Declared@@SA?AU1@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Declared@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i32 0 to i16
  store i16 %t2, ptr %t1, align 2
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Declared@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$names@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  %v47 = alloca [3 x [4 x i8]], align 4
  store i32 %a0, ptr %v66, align 4
  store i32 %a1, ptr %v67, align 4
  store i32 %a2, ptr %v68, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 12, i1 false)
  %t0 = load i32, ptr %v66, align 4
  %t1 = call ptr @"??0Name@@QEAA@H@Z"(ptr %v47, i32 %t0)
  %t2 = getelementptr inbounds i8, ptr %v47, i64 4
  %t3 = load i32, ptr %v67, align 4
  %t4 = call ptr @"??0Name@@QEAA@H@Z"(ptr %t2, i32 %t3)
  %t5 = getelementptr inbounds i8, ptr %v47, i64 8
  %t6 = load i32, ptr %v68, align 4
  %t7 = call ptr @"??0Name@@QEAA@H@Z"(ptr %t5, i32 %t6)
  %t8 = udiv i64 12, 4
  %t9 = sext i32 2 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v47, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = add i64 %t8, %t13
  %t15 = trunc i64 %t14 to i32
  ret i32 %t15
}

$"??$names@HHH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Name@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v41, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Name@@QEAA@H@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"cde\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"yz\00", align 1

@.str.4 = private unnamed_addr constant [5 x i8] c"abcd\00", align 1

@.str.5 = private unnamed_addr constant [2 x i8] c"e\00", align 1

@.str.6 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.7 = private unnamed_addr constant [3 x i8] c"yy\00", align 1

@.str.8 = private unnamed_addr constant [4 x i8] c"zzz\00", align 1

@"static.62.0" = internal global [48 x i8] zeroinitializer, align 8

@"static.62.0.guard" = internal global i32 0, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

