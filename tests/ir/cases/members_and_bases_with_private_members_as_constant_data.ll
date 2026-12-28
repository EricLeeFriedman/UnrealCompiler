target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?q1@@3UQ@@A" = dso_local global <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [16 x i8] }> <{ ptr @"??_7P@@6B@", [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @"??_7P@@6B@", [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @"??_7P@@6B@", [16 x i8] c"\04\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 8

@"?q2@@3UQ@@A" = dso_local global <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [16 x i8] }> <{ ptr @"??_7P@@6B@", [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @"??_7P@@6B@", [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @"??_7P@@6B@", [16 x i8] c"\04\00\00\00\00\00\00\00\05\00\00\00\00\00\00\00" }>, align 8

@"?s1@@3US@@A" = dso_local global [8 x i8] c"\01\00\00\00\00\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?s2@@3US@@A" = dso_local global [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.1")
  ret void
}

@"?t1@@3UT@@A" = dso_local global [8 x i8] c"\01\00\00\00\00\00\00\00", align 4

define internal void @"global.init.2"() {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.2")
  ret void
}

@"?t2@@3UT@@A" = dso_local global [8 x i8] c"\01\00\00\00\07\00\00\00", align 4

define internal void @"global.init.3"() {
L0:
  %t0 = call i32 @atexit(ptr @"static.end.3")
  ret void
}

@"?v1@@3UV@@A" = dso_local global <{ ptr, [16 x i8] }> <{ ptr @"??_7V@@6B@", [16 x i8] c"\04\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?sum@@YAHXZ"() {
L0:
  %v45 = alloca [56 x i8], align 8
  %v46 = alloca [8 x i8], align 4
  %v47 = alloca [8 x i8], align 4
  %v49 = alloca [24 x i8], align 8
  %v50 = alloca ptr, align 8
  %t0 = load atomic i32, ptr @"static.44.1.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.44.1.guard")
  %t4 = load atomic i32, ptr @"static.44.1.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v44 = getelementptr inbounds i8, ptr @"static.44.1", i64 0
  %t6 = call i32 @atexit(ptr @"static.end.4")
  call void @_Init_thread_footer(ptr @"static.44.1.guard")
  br label %L3
L3:
  call void @llvm.memset.p0.i64(ptr align 8 %v45, i8 0, i64 56, i1 false)
  store ptr @"??_7P@@6B@", ptr %v45, align 8
  %t7 = getelementptr inbounds i8, ptr %v45, i64 8
  store i32 4, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v45, i64 16
  store ptr @"??_7P@@6B@", ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  store i32 4, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v45, i64 32
  store ptr @"??_7P@@6B@", ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  store i32 4, ptr %t11, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 4, i1 false)
  store i32 1, ptr %v46, align 4
  %t12 = getelementptr inbounds i8, ptr %v46, i64 4
  store i32 3, ptr %t12, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 4, i1 false)
  store i32 1, ptr %v47, align 4
  %t13 = getelementptr inbounds i8, ptr %v47, i64 4
  store i32 8, ptr %t13, align 4
  %t14 = load atomic i32, ptr @"static.48.2.guard" unordered, align 4
  %t15 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t16 = load i32, ptr %t15, align 4
  %t17 = icmp sgt i32 %t14, %t16
  br i1 %t17, label %L4, label %L6
L4:
  call void @_Init_thread_header(ptr @"static.48.2.guard")
  %t18 = load atomic i32, ptr @"static.48.2.guard" unordered, align 4
  %t19 = icmp eq i32 %t18, -1
  br i1 %t19, label %L5, label %L6
L5:
  %v48 = getelementptr inbounds i8, ptr @"static.48.2", i64 0
  %t20 = call i32 @atexit(ptr @"static.end.5")
  call void @_Init_thread_footer(ptr @"static.48.2.guard")
  br label %L6
L6:
  call void @llvm.memset.p0.i64(ptr align 8 %v49, i8 0, i64 24, i1 false)
  store ptr @"??_7P@@6B@", ptr %v49, align 8
  %t21 = getelementptr inbounds i8, ptr %v49, i64 8
  store i32 4, ptr %t21, align 4
  store ptr @"??_7V@@6B@", ptr %v49, align 8
  store ptr @"?v1@@3UV@@A", ptr %v50, align 8
  %t22 = sext i32 1 to i64
  %t23 = mul i64 %t22, 56
  %t24 = getelementptr inbounds i8, ptr @"static.43.0", i64 %t23
  %t25 = sext i32 1 to i64
  %t26 = mul i64 %t25, 16
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load ptr, ptr %t27, align 8
  %t29 = getelementptr inbounds ptr, ptr %t28, i64 0
  %t30 = load ptr, ptr %t29, align 8
  %t31 = call i32 %t30(ptr %t27)
  %t32 = sext i32 1 to i64
  %t33 = mul i64 %t32, 8
  %t34 = getelementptr inbounds i8, ptr @"static.44.1", i64 %t33
  %t35 = call i32 @"?get@R@@QEAAHXZ"(ptr %t34)
  %t36 = add nsw i32 %t31, %t35
  %t37 = getelementptr inbounds i8, ptr %v45, i64 32
  %t38 = load ptr, ptr %t37, align 8
  %t39 = getelementptr inbounds ptr, ptr %t38, i64 0
  %t40 = load ptr, ptr %t39, align 8
  %t41 = call i32 %t40(ptr %t37)
  %t42 = add nsw i32 %t36, %t41
  %t43 = getelementptr inbounds i8, ptr %v45, i64 32
  %t44 = getelementptr inbounds i8, ptr %t43, i64 8
  %t45 = load i32, ptr %t44, align 4
  %t46 = add nsw i32 %t42, %t45
  %t47 = call i32 @"?get@R@@QEAAHXZ"(ptr %v46)
  %t48 = add nsw i32 %t46, %t47
  %t49 = getelementptr inbounds i8, ptr %v46, i64 4
  %t50 = load i32, ptr %t49, align 4
  %t51 = add nsw i32 %t48, %t50
  %t52 = call i32 @"?get@R@@QEAAHXZ"(ptr %v47)
  %t53 = getelementptr inbounds i8, ptr %v47, i64 4
  %t54 = load i32, ptr %t53, align 4
  %t55 = mul nsw i32 %t52, %t54
  %t56 = add nsw i32 %t51, %t55
  %t57 = sext i32 1 to i64
  %t58 = mul i64 %t57, 8
  %t59 = getelementptr inbounds i8, ptr @"static.48.2", i64 %t58
  %t60 = getelementptr inbounds i8, ptr %t59, i64 4
  %t61 = load i32, ptr %t60, align 4
  %t62 = mul nsw i32 %t61, 100
  %t63 = add nsw i32 %t56, %t62
  %t64 = sext i32 1 to i64
  %t65 = mul i64 %t64, 8
  %t66 = getelementptr inbounds i8, ptr @"static.48.2", i64 %t65
  %t67 = call i32 @"?get@R@@QEAAHXZ"(ptr %t66)
  %t68 = add nsw i32 %t63, %t67
  %t69 = load ptr, ptr %v50, align 8
  %t70 = load ptr, ptr %t69, align 8
  %t71 = getelementptr inbounds ptr, ptr %t70, i64 0
  %t72 = load ptr, ptr %t71, align 8
  %t73 = call i32 %t72(ptr %t69)
  %t74 = add nsw i32 %t68, %t73
  %t75 = load ptr, ptr %v49, align 8
  %t76 = getelementptr inbounds ptr, ptr %t75, i64 0
  %t77 = load ptr, ptr %t76, align 8
  %t78 = call i32 %t77(ptr %v49)
  %t79 = add nsw i32 %t74, %t78
  %t80 = getelementptr inbounds i8, ptr %v49, i64 16
  %t81 = load i32, ptr %t80, align 4
  %t82 = add nsw i32 %t79, %t81
  call void @"??1R@@QEAA@XZ"(ptr %v47)
  call void @"??1R@@QEAA@XZ"(ptr %v46)
  ret i32 %t82
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca [10 x i32], align 4
  %v55 = alloca i32, align 4
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?q1@@3UQ@@A", i64 %t1
  store ptr %t2, ptr %v52, align 8
  store i32 0, ptr %v53, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 40, i1 false)
  %t3 = load ptr, ptr %v52, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds ptr, ptr %t4, i64 0
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call i32 %t6(ptr %t3)
  store i32 %t7, ptr %v54, align 4
  %t8 = getelementptr inbounds i8, ptr %v54, i64 4
  %t9 = load ptr, ptr %v52, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load i32, ptr %t10, align 4
  store i32 %t11, ptr %t8, align 4
  %t12 = getelementptr inbounds i8, ptr %v54, i64 8
  %t13 = getelementptr inbounds i8, ptr @"?q2@@3UQ@@A", i64 32
  %t14 = load ptr, ptr %t13, align 8
  %t15 = getelementptr inbounds ptr, ptr %t14, i64 0
  %t16 = load ptr, ptr %t15, align 8
  %t17 = call i32 %t16(ptr %t13)
  store i32 %t17, ptr %t12, align 4
  %t18 = getelementptr inbounds i8, ptr %v54, i64 12
  %t19 = getelementptr inbounds i8, ptr @"?q2@@3UQ@@A", i64 48
  %t20 = load i32, ptr %t19, align 4
  store i32 %t20, ptr %t18, align 4
  %t21 = getelementptr inbounds i8, ptr %v54, i64 16
  %t22 = call i32 @"?get@R@@QEAAHXZ"(ptr @"?s1@@3US@@A")
  store i32 %t22, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %v54, i64 20
  %t24 = call i32 @"?get@R@@QEAAHXZ"(ptr @"?s2@@3US@@A")
  store i32 %t24, ptr %t23, align 4
  %t25 = getelementptr inbounds i8, ptr %v54, i64 24
  %t26 = getelementptr inbounds i8, ptr @"?s2@@3US@@A", i64 4
  %t27 = load i32, ptr %t26, align 4
  store i32 %t27, ptr %t25, align 4
  %t28 = getelementptr inbounds i8, ptr %v54, i64 28
  %t29 = call i32 @"?sum@@YAHXZ"()
  store i32 %t29, ptr %t28, align 4
  %t30 = getelementptr inbounds i8, ptr %v54, i64 32
  %t31 = call i32 @"?get@R@@QEAAHXZ"(ptr @"?t1@@3UT@@A")
  store i32 %t31, ptr %t30, align 4
  %t32 = getelementptr inbounds i8, ptr %v54, i64 36
  %t33 = getelementptr inbounds i8, ptr @"?t2@@3UT@@A", i64 4
  %t34 = load i32, ptr %t33, align 4
  store i32 %t34, ptr %t32, align 4
  store ptr %v54, ptr %m0, align 8
  %t35 = getelementptr inbounds i8, ptr %v54, i64 40
  store ptr %t35, ptr %m1, align 8
  br label %L1
L1:
  %t36 = load ptr, ptr %m0, align 8
  %t37 = load ptr, ptr %m1, align 8
  %t38 = icmp ne ptr %t36, %t37
  br i1 %t38, label %L2, label %L4
L2:
  %t39 = load ptr, ptr %m0, align 8
  %t40 = load i32, ptr %t39, align 4
  store i32 %t40, ptr %v55, align 4
  %t41 = load i32, ptr %v53, align 4
  %t42 = mul nsw i32 %t41, 7
  %t43 = load i32, ptr %v55, align 4
  %t44 = add nsw i32 %t42, %t43
  store i32 %t44, ptr %v53, align 4
  br label %L3
L3:
  %t45 = load ptr, ptr %m0, align 8
  %t46 = getelementptr inbounds i8, ptr %t45, i64 4
  store ptr %t46, ptr %m0, align 8
  br label %L1
L4:
  %t47 = load i32, ptr %v53, align 4
  ret i32 %t47
}

define internal void @"static.end.0"() {
L0:
  call void @"??1R@@QEAA@XZ"(ptr @"?s1@@3US@@A")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1R@@QEAA@XZ"(ptr @"?s2@@3US@@A")
  ret void
}

define internal void @"static.end.2"() {
L0:
  call void @"??1R@@QEAA@XZ"(ptr @"?t1@@3UT@@A")
  ret void
}

define internal void @"static.end.3"() {
L0:
  call void @"??1R@@QEAA@XZ"(ptr @"?t2@@3UT@@A")
  ret void
}

define internal void @"static.end.4"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.44.1", i64 8
  call void @"??1R@@QEAA@XZ"(ptr %t0)
  call void @"??1R@@QEAA@XZ"(ptr @"static.44.1")
  ret void
}

define internal void @"static.end.5"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"static.48.2", i64 8
  call void @"??1R@@QEAA@XZ"(ptr %t0)
  call void @"??1R@@QEAA@XZ"(ptr @"static.48.2")
  ret void
}

define linkonce_odr dso_local i32 @"?get@R@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@R@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??1R@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1R@@QEAA@XZ" = comdat any

@"??_7P@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@P@@UEAAHXZ"], comdat, align 8

$"??_7P@@6B@" = comdat any

@"??_7V@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@P@@UEAAHXZ"], comdat, align 8

$"??_7V@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@P@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?f@P@@UEAAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.43.0" = internal global <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [16 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [16 x i8] }> <{ ptr @"??_7P@@6B@", [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @"??_7P@@6B@", [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @"??_7P@@6B@", [16 x i8] c"\04\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr @"??_7P@@6B@", [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @"??_7P@@6B@", [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @"??_7P@@6B@", [16 x i8] c"\04\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 8

@"static.44.1" = internal global [16 x i8] c"\01\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", align 4

@"static.44.1.guard" = internal global i32 0, align 4

@"static.48.2" = internal global [16 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\02\00\00\00", align 4

@"static.48.2.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

