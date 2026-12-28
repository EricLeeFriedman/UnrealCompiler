target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?copies@@3HA" = dso_local global i32 0, align 4

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v64 = alloca i32, align 4
  store i32 %a0, ptr %v64, align 4
  %t0 = load i32, ptr %v64, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$Create@V<lambda_1>@GDel@?A0x74C3D617@@@Del2@@SA?AU0@V<lambda_1>@GDel@?A0x74C3D617@@@Z"(i8 %t0)
  store i32 %t1, ptr @"?GDel@@3UDel2@@A", align 4
  ret void
}

@"?GDel@@3UDel2@@A" = internal global [4 x i8] zeroinitializer, align 4

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v72 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  %t0 = load i32, ptr %v72, align 4
  %t1 = mul nsw i32 %t0, 4
  ret i32 %t1
}

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"??$Create@V<lambda_1>@GVar2@?A0x74C3D617@@@Del2@@SA?AU0@V<lambda_1>@GVar2@?A0x74C3D617@@@Z"(i8 %t0)
  store i32 %t1, ptr %m0, align 4
  %t2 = load i32, ptr %m0, align 4
  %t3 = call ptr @"??0CVar@@QEAA@HUDel2@@@Z"(ptr @"?GVar2@@3UCVar@@A", i32 1, i32 %t2)
  ret void
}

@"?GVar2@@3UCVar@@A" = internal global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?copy_entries@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v26 = alloca [108 x i8], align 4
  %v27 = alloca [108 x i8], align 4
  %v28 = alloca [108 x i8], align 4
  %t0 = getelementptr inbounds i8, ptr %v26, i64 4
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %m0, align 8
  %t2 = icmp ult i64 %t1, 20
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = getelementptr inbounds [4 x i8], ptr %t0, i64 %t1
  %t4 = call ptr @"??0Item@@QEAA@XZ"(ptr %t3)
  %t5 = add i64 %t1, 1
  store i64 %t5, ptr %m0, align 8
  br label %L1
L3:
  %t6 = getelementptr inbounds i8, ptr %v26, i64 84
  %t7 = call ptr @"??0Item@@QEAA@XZ"(ptr %t6)
  %t8 = getelementptr inbounds i8, ptr %t6, i64 4
  %t9 = call ptr @"??0Item@@QEAA@XZ"(ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %t6, i64 8
  %t11 = call ptr @"??0Item@@QEAA@XZ"(ptr %t10)
  %t12 = getelementptr inbounds i8, ptr %t6, i64 12
  %t13 = call ptr @"??0Item@@QEAA@XZ"(ptr %t12)
  %t14 = getelementptr inbounds i8, ptr %t6, i64 16
  %t15 = call ptr @"??0Item@@QEAA@XZ"(ptr %t14)
  %t16 = getelementptr inbounds i8, ptr %t6, i64 20
  %t17 = call ptr @"??0Item@@QEAA@XZ"(ptr %t16)
  store i32 3, ptr %v26, align 4
  %t18 = getelementptr inbounds i8, ptr %v26, i64 4
  %t19 = sext i32 19 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  store i32 5, ptr %t21, align 4
  %t22 = load i32, ptr %v26, align 4
  store i32 %t22, ptr %v27, align 4
  %t23 = getelementptr inbounds i8, ptr %v27, i64 4
  %t24 = getelementptr inbounds i8, ptr %v26, i64 4
  store i64 0, ptr %m1, align 8
  br label %L4
L4:
  %t25 = load i64, ptr %m1, align 8
  %t26 = icmp ult i64 %t25, 20
  br i1 %t26, label %L5, label %L6
L5:
  %t27 = mul i64 %t25, 4
  %t28 = getelementptr inbounds i8, ptr %t23, i64 %t27
  %t29 = getelementptr inbounds i8, ptr %t24, i64 %t27
  %t30 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t28, ptr %t29)
  %t32 = load i64, ptr %m1, align 8
  %t31 = add i64 %t32, 1
  store i64 %t31, ptr %m1, align 8
  br label %L4
L6:
  %t33 = getelementptr inbounds i8, ptr %v27, i64 84
  %t34 = getelementptr inbounds i8, ptr %v26, i64 84
  %t35 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t33, ptr %t34)
  %t36 = getelementptr inbounds i8, ptr %t33, i64 4
  %t37 = getelementptr inbounds i8, ptr %t34, i64 4
  %t38 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t36, ptr %t37)
  %t39 = getelementptr inbounds i8, ptr %t33, i64 8
  %t40 = getelementptr inbounds i8, ptr %t34, i64 8
  %t41 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t39, ptr %t40)
  %t42 = getelementptr inbounds i8, ptr %t33, i64 12
  %t43 = getelementptr inbounds i8, ptr %t34, i64 12
  %t44 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t42, ptr %t43)
  %t45 = getelementptr inbounds i8, ptr %t33, i64 16
  %t46 = getelementptr inbounds i8, ptr %t34, i64 16
  %t47 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t45, ptr %t46)
  %t48 = getelementptr inbounds i8, ptr %t33, i64 20
  %t49 = getelementptr inbounds i8, ptr %t34, i64 20
  %t50 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t48, ptr %t49)
  %t51 = getelementptr inbounds i8, ptr %v28, i64 4
  store i64 0, ptr %m2, align 8
  br label %L7
L7:
  %t52 = load i64, ptr %m2, align 8
  %t53 = icmp ult i64 %t52, 20
  br i1 %t53, label %L8, label %L9
L8:
  %t54 = getelementptr inbounds [4 x i8], ptr %t51, i64 %t52
  %t55 = call ptr @"??0Item@@QEAA@XZ"(ptr %t54)
  %t56 = add i64 %t52, 1
  store i64 %t56, ptr %m2, align 8
  br label %L7
L9:
  %t57 = getelementptr inbounds i8, ptr %v28, i64 84
  %t58 = call ptr @"??0Item@@QEAA@XZ"(ptr %t57)
  %t59 = getelementptr inbounds i8, ptr %t57, i64 4
  %t60 = call ptr @"??0Item@@QEAA@XZ"(ptr %t59)
  %t61 = getelementptr inbounds i8, ptr %t57, i64 8
  %t62 = call ptr @"??0Item@@QEAA@XZ"(ptr %t61)
  %t63 = getelementptr inbounds i8, ptr %t57, i64 12
  %t64 = call ptr @"??0Item@@QEAA@XZ"(ptr %t63)
  %t65 = getelementptr inbounds i8, ptr %t57, i64 16
  %t66 = call ptr @"??0Item@@QEAA@XZ"(ptr %t65)
  %t67 = getelementptr inbounds i8, ptr %t57, i64 20
  %t68 = call ptr @"??0Item@@QEAA@XZ"(ptr %t67)
  %t69 = load i32, ptr %v26, align 4
  store i32 %t69, ptr %v28, align 4
  %t70 = getelementptr inbounds i8, ptr %v28, i64 4
  %t71 = getelementptr inbounds i8, ptr %v26, i64 4
  store i64 0, ptr %m3, align 8
  br label %L10
L10:
  %t72 = load i64, ptr %m3, align 8
  %t73 = icmp ult i64 %t72, 20
  br i1 %t73, label %L11, label %L12
L11:
  %t74 = mul i64 %t72, 4
  %t75 = getelementptr inbounds i8, ptr %t70, i64 %t74
  %t76 = getelementptr inbounds i8, ptr %t71, i64 %t74
  %t77 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t75, ptr %t76)
  %t79 = load i64, ptr %m3, align 8
  %t78 = add i64 %t79, 1
  store i64 %t78, ptr %m3, align 8
  br label %L10
L12:
  %t80 = getelementptr inbounds i8, ptr %v28, i64 84
  %t81 = getelementptr inbounds i8, ptr %v26, i64 84
  %t82 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t80, ptr %t81)
  %t83 = getelementptr inbounds i8, ptr %t80, i64 4
  %t84 = getelementptr inbounds i8, ptr %t81, i64 4
  %t85 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t83, ptr %t84)
  %t86 = getelementptr inbounds i8, ptr %t80, i64 8
  %t87 = getelementptr inbounds i8, ptr %t81, i64 8
  %t88 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t86, ptr %t87)
  %t89 = getelementptr inbounds i8, ptr %t80, i64 12
  %t90 = getelementptr inbounds i8, ptr %t81, i64 12
  %t91 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t89, ptr %t90)
  %t92 = getelementptr inbounds i8, ptr %t80, i64 16
  %t93 = getelementptr inbounds i8, ptr %t81, i64 16
  %t94 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t92, ptr %t93)
  %t95 = getelementptr inbounds i8, ptr %t80, i64 20
  %t96 = getelementptr inbounds i8, ptr %t81, i64 20
  %t97 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t95, ptr %t96)
  %t98 = getelementptr inbounds i8, ptr %v27, i64 4
  %t99 = sext i32 19 to i64
  %t100 = mul i64 %t99, 4
  %t101 = getelementptr inbounds i8, ptr %t98, i64 %t100
  %t102 = load i32, ptr %t101, align 4
  %t103 = mul nsw i32 %t102, 1000
  %t104 = getelementptr inbounds i8, ptr %v28, i64 4
  %t105 = sext i32 19 to i64
  %t106 = mul i64 %t105, 4
  %t107 = getelementptr inbounds i8, ptr %t104, i64 %t106
  %t108 = load i32, ptr %t107, align 4
  %t109 = mul nsw i32 %t108, 10
  %t110 = add nsw i32 %t103, %t109
  %t111 = load i32, ptr @"?copies@@3HA", align 4
  %t112 = add nsw i32 %t110, %t111
  ret i32 %t112
}

define dso_local i32 @"?list_it@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v54 = alloca i32, align 4
  %v55 = alloca [16 x i8], align 8
  store i32 4, ptr %v54, align 4
  store ptr %v54, ptr %m0, align 8
  %t0 = call ptr @"??0?$List@PEAH@@QEAA@AEBQEAH@Z"(ptr %v55, ptr %m0)
  %t1 = getelementptr inbounds i8, ptr %v55, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr %v55, align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?static_lambdas@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?GDel@@3UDel2@@A", align 4
  %t1 = load i32, ptr @"?GVar2@@3UCVar@@A", align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?copy_entries@@YAHXZ"()
  %t1 = call i32 @"?list_it@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100000
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?static_lambdas@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 1000000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"??$Create@V<lambda_1>@GDel@?A0x74C3D617@@@Del2@@SA?AU0@V<lambda_1>@GDel@?A0x74C3D617@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v60 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v60, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"lambda.0"(ptr %v60, i32 2)
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define internal i32 @"??$Create@V<lambda_1>@GVar2@?A0x74C3D617@@@Del2@@SA?AU0@V<lambda_1>@GVar2@?A0x74C3D617@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v60 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v60, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %v60, i32 2)
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0CVar@@QEAA@HUDel2@@@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %v69 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v68, align 4
  store i32 %a1, ptr %v69, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v68, align 4
  %t3 = load i32, ptr %v69, align 4
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0CVar@@QEAA@HUDel2@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Item@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Item@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load i32, ptr @"?copies@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?copies@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Item@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load i32, ptr @"?copies@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?copies@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4Item@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$List@PEAH@@QEAA@AEBQEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$Base@U?$List@PEAH@@PEAHUIt@@@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %v51, align 8
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %t3, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$List@PEAH@@QEAA@AEBQEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Base@U?$List@PEAH@@PEAHUIt@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Base@U?$List@PEAH@@PEAHUIt@@@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

