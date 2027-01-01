target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?c_a@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?n@In@Y@@QEAAHXZ"(ptr %m0)
  %t1 = call i32 @"?f@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_b@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?n@In@?$X@H@@QEAAHXZ"(ptr %m0)
  %t1 = call i32 @"?f@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_c@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?n@In@?$X@H@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?c_d@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?n@In@?$X@H@@QEAAHXZ"(ptr %m0)
  %t1 = call i32 @"?f@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_e@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?n@In@?$X@H@@QEAAHXZ"(ptr %m0)
  %t1 = call i32 @"?f@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_g@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?n@In@?$X@H@@QEAAHXZ"(ptr %m0)
  %t1 = call i32 @"?f@@YAHH@Z"(i32 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_h@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"?n@In@?$X@H@@QEAAHXZ"(ptr %m0)
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?c_i@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$t1@UY@@@@YAHUY@@@Z"(i8 %t0)
  ret i32 %t1
}

define dso_local i32 @"?c_j@@YAHXZ"() {
L0:
  %v74 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$r1@H@@YAHH@Z"(i32 1)
  %t1 = call i32 @"?m@?$RR@H@@QEAAHXZ"(ptr %v74)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?k@?$RR@H@@QEAAHXZ"(ptr %v74)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?j@?$RR@H@@QEAAHXZ"(ptr %v74)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v77 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  ret i32 1
}

define dso_local i32 @"?c_k@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v76 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v76, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %v76, i32 1)
  ret i32 %t0
}

define dso_local i32 @"?c_l@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v79 = alloca i32, align 4
  %v80 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  store i32 %t0, ptr %v79, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t1 = call i32 @"?n@In@?$X@H@@QEAAHXZ"(ptr %m1)
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ @.str.0, %L1 ], [ @.str.1, %L2 ]
  store ptr %t3, ptr %m2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 3
  store ptr %t4, ptr %m3, align 8
  br label %L4
L4:
  %t5 = load ptr, ptr %m2, align 8
  %t6 = load ptr, ptr %m3, align 8
  %t7 = icmp ne ptr %t5, %t6
  br i1 %t7, label %L5, label %L7
L5:
  %t8 = load ptr, ptr %m2, align 8
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  store i32 %t10, ptr %v80, align 4
  %t11 = load i32, ptr %v80, align 4
  %t12 = load i32, ptr %v79, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v79, align 4
  br label %L6
L6:
  %t14 = load ptr, ptr %m2, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 1
  store ptr %t15, ptr %m2, align 8
  br label %L4
L7:
  %t16 = load i32, ptr %v79, align 4
  ret i32 %t16
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v82 = alloca i32, align 4
  store i32 0, ptr %v82, align 4
  %t0 = load i32, ptr %v82, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v82, align 4
  %t4 = load i32, ptr %v82, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v82, align 4
  %t8 = load i32, ptr %v82, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v82, align 4
  %t12 = load i32, ptr %v82, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v82, align 4
  %t16 = load i32, ptr %v82, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v82, align 4
  %t20 = load i32, ptr %v82, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_g@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v82, align 4
  %t24 = load i32, ptr %v82, align 4
  %t25 = mul i32 %t24, 31
  %t26 = call i32 @"?c_h@@YAHXZ"()
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v82, align 4
  %t28 = load i32, ptr %v82, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?c_i@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v82, align 4
  %t32 = load i32, ptr %v82, align 4
  %t33 = mul i32 %t32, 31
  %t34 = call i32 @"?c_j@@YAHXZ"()
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v82, align 4
  %t36 = load i32, ptr %v82, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?c_k@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v82, align 4
  %t40 = load i32, ptr %v82, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?c_l@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v82, align 4
  %t44 = load i32, ptr %v82, align 4
  %t45 = and i32 %t44, 2147483647
  ret i32 %t45
}

define linkonce_odr dso_local i32 @"?n@In@Y@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?n@In@Y@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?n@In@?$X@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?n@In@?$X@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$t1@UY@@@@YAHUY@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v50 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v50, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  %t0 = call i32 @"?n@In@Y@@QEAAHXZ"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 3, ptr %m1, align 4
  %t1 = call i32 @"?n@In@Y@@QEAAHXZ"(ptr %m1)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$t1@UY@@@@YAHUY@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$r1@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  ret i32 1
}

$"??$r1@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@?$RR@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?m@?$RR@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?k@?$RR@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?k@?$RR@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?j@?$RR@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?j@?$RR@H@@QEAAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

