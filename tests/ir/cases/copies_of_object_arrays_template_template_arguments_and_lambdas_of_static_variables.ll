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
  %t3 = mul i64 %t1, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t6 = call ptr @"??0Item@@QEAA@XZ"(ptr %t4)
  %t5 = add i64 %t1, 1
  store i64 %t5, ptr %m0, align 8
  br label %L1
L3:
  %t7 = getelementptr inbounds i8, ptr %v26, i64 84
  %t8 = call ptr @"??0Item@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t7, i64 4
  %t10 = call ptr @"??0Item@@QEAA@XZ"(ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %t7, i64 8
  %t12 = call ptr @"??0Item@@QEAA@XZ"(ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %t7, i64 12
  %t14 = call ptr @"??0Item@@QEAA@XZ"(ptr %t13)
  %t15 = getelementptr inbounds i8, ptr %t7, i64 16
  %t16 = call ptr @"??0Item@@QEAA@XZ"(ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %t7, i64 20
  %t18 = call ptr @"??0Item@@QEAA@XZ"(ptr %t17)
  store i32 3, ptr %v26, align 4
  %t19 = getelementptr inbounds i8, ptr %v26, i64 4
  %t20 = sext i32 19 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  store i32 5, ptr %t22, align 4
  %t23 = load i32, ptr %v26, align 4
  store i32 %t23, ptr %v27, align 4
  %t24 = getelementptr inbounds i8, ptr %v27, i64 4
  %t25 = getelementptr inbounds i8, ptr %v26, i64 4
  store i64 0, ptr %m1, align 8
  br label %L4
L4:
  %t26 = load i64, ptr %m1, align 8
  %t27 = icmp ult i64 %t26, 20
  br i1 %t27, label %L5, label %L6
L5:
  %t28 = mul i64 %t26, 4
  %t29 = getelementptr inbounds i8, ptr %t24, i64 %t28
  %t30 = getelementptr inbounds i8, ptr %t25, i64 %t28
  %t31 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t29, ptr %t30)
  %t33 = load i64, ptr %m1, align 8
  %t32 = add i64 %t33, 1
  store i64 %t32, ptr %m1, align 8
  br label %L4
L6:
  %t34 = getelementptr inbounds i8, ptr %v27, i64 84
  %t35 = getelementptr inbounds i8, ptr %v26, i64 84
  %t36 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t34, ptr %t35)
  %t37 = getelementptr inbounds i8, ptr %t34, i64 4
  %t38 = getelementptr inbounds i8, ptr %t35, i64 4
  %t39 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t37, ptr %t38)
  %t40 = getelementptr inbounds i8, ptr %t34, i64 8
  %t41 = getelementptr inbounds i8, ptr %t35, i64 8
  %t42 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t40, ptr %t41)
  %t43 = getelementptr inbounds i8, ptr %t34, i64 12
  %t44 = getelementptr inbounds i8, ptr %t35, i64 12
  %t45 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t43, ptr %t44)
  %t46 = getelementptr inbounds i8, ptr %t34, i64 16
  %t47 = getelementptr inbounds i8, ptr %t35, i64 16
  %t48 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t46, ptr %t47)
  %t49 = getelementptr inbounds i8, ptr %t34, i64 20
  %t50 = getelementptr inbounds i8, ptr %t35, i64 20
  %t51 = call ptr @"??0Item@@QEAA@AEBU0@@Z"(ptr %t49, ptr %t50)
  %t52 = getelementptr inbounds i8, ptr %v28, i64 4
  store i64 0, ptr %m2, align 8
  br label %L7
L7:
  %t53 = load i64, ptr %m2, align 8
  %t54 = icmp ult i64 %t53, 20
  br i1 %t54, label %L8, label %L9
L8:
  %t55 = mul i64 %t53, 4
  %t56 = getelementptr inbounds i8, ptr %t52, i64 %t55
  %t58 = call ptr @"??0Item@@QEAA@XZ"(ptr %t56)
  %t57 = add i64 %t53, 1
  store i64 %t57, ptr %m2, align 8
  br label %L7
L9:
  %t59 = getelementptr inbounds i8, ptr %v28, i64 84
  %t60 = call ptr @"??0Item@@QEAA@XZ"(ptr %t59)
  %t61 = getelementptr inbounds i8, ptr %t59, i64 4
  %t62 = call ptr @"??0Item@@QEAA@XZ"(ptr %t61)
  %t63 = getelementptr inbounds i8, ptr %t59, i64 8
  %t64 = call ptr @"??0Item@@QEAA@XZ"(ptr %t63)
  %t65 = getelementptr inbounds i8, ptr %t59, i64 12
  %t66 = call ptr @"??0Item@@QEAA@XZ"(ptr %t65)
  %t67 = getelementptr inbounds i8, ptr %t59, i64 16
  %t68 = call ptr @"??0Item@@QEAA@XZ"(ptr %t67)
  %t69 = getelementptr inbounds i8, ptr %t59, i64 20
  %t70 = call ptr @"??0Item@@QEAA@XZ"(ptr %t69)
  %t71 = load i32, ptr %v26, align 4
  store i32 %t71, ptr %v28, align 4
  %t72 = getelementptr inbounds i8, ptr %v28, i64 4
  %t73 = getelementptr inbounds i8, ptr %v26, i64 4
  store i64 0, ptr %m3, align 8
  br label %L10
L10:
  %t74 = load i64, ptr %m3, align 8
  %t75 = icmp ult i64 %t74, 20
  br i1 %t75, label %L11, label %L12
L11:
  %t76 = mul i64 %t74, 4
  %t77 = getelementptr inbounds i8, ptr %t72, i64 %t76
  %t78 = getelementptr inbounds i8, ptr %t73, i64 %t76
  %t79 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t77, ptr %t78)
  %t81 = load i64, ptr %m3, align 8
  %t80 = add i64 %t81, 1
  store i64 %t80, ptr %m3, align 8
  br label %L10
L12:
  %t82 = getelementptr inbounds i8, ptr %v28, i64 84
  %t83 = getelementptr inbounds i8, ptr %v26, i64 84
  %t84 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t82, ptr %t83)
  %t85 = getelementptr inbounds i8, ptr %t82, i64 4
  %t86 = getelementptr inbounds i8, ptr %t83, i64 4
  %t87 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t85, ptr %t86)
  %t88 = getelementptr inbounds i8, ptr %t82, i64 8
  %t89 = getelementptr inbounds i8, ptr %t83, i64 8
  %t90 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t88, ptr %t89)
  %t91 = getelementptr inbounds i8, ptr %t82, i64 12
  %t92 = getelementptr inbounds i8, ptr %t83, i64 12
  %t93 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t91, ptr %t92)
  %t94 = getelementptr inbounds i8, ptr %t82, i64 16
  %t95 = getelementptr inbounds i8, ptr %t83, i64 16
  %t96 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t94, ptr %t95)
  %t97 = getelementptr inbounds i8, ptr %t82, i64 20
  %t98 = getelementptr inbounds i8, ptr %t83, i64 20
  %t99 = call ptr @"??4Item@@QEAAAEAU0@AEBU0@@Z"(ptr %t97, ptr %t98)
  %t100 = getelementptr inbounds i8, ptr %v27, i64 4
  %t101 = sext i32 19 to i64
  %t102 = mul i64 %t101, 4
  %t103 = getelementptr inbounds i8, ptr %t100, i64 %t102
  %t104 = load i32, ptr %t103, align 4
  %t105 = mul nsw i32 %t104, 1000
  %t106 = getelementptr inbounds i8, ptr %v28, i64 4
  %t107 = sext i32 19 to i64
  %t108 = mul i64 %t107, 4
  %t109 = getelementptr inbounds i8, ptr %t106, i64 %t108
  %t110 = load i32, ptr %t109, align 4
  %t111 = mul nsw i32 %t110, 10
  %t112 = add nsw i32 %t105, %t111
  %t113 = load i32, ptr @"?copies@@3HA", align 4
  %t114 = add nsw i32 %t112, %t113
  ret i32 %t114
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

