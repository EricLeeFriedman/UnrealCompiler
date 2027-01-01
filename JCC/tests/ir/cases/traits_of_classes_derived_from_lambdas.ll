target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v48 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  ret i32 1
}

define internal i32 @"lambda.1"(ptr %closure, i8 %a0) {
L0:
  %v49 = alloca i8, align 1
  store i8 %a0, ptr %v49, align 1
  ret i32 2
}

define dso_local i32 @"?u_a@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v47 = alloca [1 x i8], align 1
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = shl i32 %t25, 9
  %t27 = or i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = shl i32 %t28, 10
  %t30 = or i32 %t27, %t29
  %t31 = zext i1 true to i32
  %t32 = shl i32 %t31, 11
  %t33 = or i32 %t30, %t32
  ret i32 %t33
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v52 = alloca ptr, align 8
  %v54 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v52, align 8
  store i32 %a0, ptr %v54, align 4
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, i8 %a0) {
L0:
  %v55 = alloca i8, align 1
  store i8 %a0, ptr %v55, align 1
  ret i32 2
}

define dso_local i32 @"?u_b@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v52 = alloca i32, align 4
  %v53 = alloca [4 x i8], align 4
  store i32 0, ptr %v52, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v52, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v53, ptr align 1 %m0, i64 4, i1 false)
  %t1 = zext i1 false to i32
  %t2 = shl i32 %t1, 1
  %t3 = zext i1 false to i32
  %t4 = or i32 %t3, %t2
  %t5 = zext i1 false to i32
  %t6 = shl i32 %t5, 2
  %t7 = or i32 %t4, %t6
  %t8 = zext i1 false to i32
  %t9 = shl i32 %t8, 3
  %t10 = or i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = shl i32 %t11, 4
  %t13 = or i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = shl i32 %t14, 5
  %t16 = or i32 %t13, %t15
  %t17 = zext i1 true to i32
  %t18 = shl i32 %t17, 6
  %t19 = or i32 %t16, %t18
  %t20 = zext i1 true to i32
  %t21 = shl i32 %t20, 7
  %t22 = or i32 %t19, %t21
  %t23 = zext i1 true to i32
  %t24 = shl i32 %t23, 8
  %t25 = or i32 %t22, %t24
  %t26 = zext i1 true to i32
  %t27 = shl i32 %t26, 9
  %t28 = or i32 %t25, %t27
  %t29 = zext i1 true to i32
  %t30 = shl i32 %t29, 10
  %t31 = or i32 %t28, %t30
  %t32 = zext i1 true to i32
  %t33 = shl i32 %t32, 11
  %t34 = or i32 %t31, %t33
  ret i32 %t34
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  ret i32 1
}

define dso_local i32 @"?u_c@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v58 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v58, i64 4
  store i32 1, ptr %t0, align 4
  %t1 = zext i1 true to i32
  %t2 = shl i32 %t1, 1
  %t3 = zext i1 true to i32
  %t4 = or i32 %t3, %t2
  %t5 = zext i1 true to i32
  %t6 = shl i32 %t5, 2
  %t7 = or i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = shl i32 %t8, 3
  %t10 = or i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = shl i32 %t11, 4
  %t13 = or i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = shl i32 %t14, 5
  %t16 = or i32 %t13, %t15
  %t17 = zext i1 true to i32
  %t18 = shl i32 %t17, 6
  %t19 = or i32 %t16, %t18
  %t20 = zext i1 true to i32
  %t21 = shl i32 %t20, 7
  %t22 = or i32 %t19, %t21
  %t23 = zext i1 true to i32
  %t24 = shl i32 %t23, 8
  %t25 = or i32 %t22, %t24
  %t26 = zext i1 false to i32
  %t27 = shl i32 %t26, 9
  %t28 = or i32 %t25, %t27
  %t29 = zext i1 true to i32
  %t30 = shl i32 %t29, 10
  %t31 = or i32 %t28, %t30
  %t32 = zext i1 false to i32
  %t33 = shl i32 %t32, 11
  %t34 = or i32 %t31, %t33
  ret i32 %t34
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  ret i32 1
}

define dso_local i32 @"?u_d@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v62 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v62, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 true to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 true to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 true to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = shl i32 %t25, 9
  %t27 = or i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = shl i32 %t28, 10
  %t30 = or i32 %t27, %t29
  %t31 = zext i1 true to i32
  %t32 = shl i32 %t31, 11
  %t33 = or i32 %t30, %t32
  ret i32 %t33
}

define internal i32 @"lambda.6"(ptr %closure, i32 %a0) {
L0:
  %v66 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v66, align 8
  store i32 %a0, ptr %v68, align 4
  ret i32 1
}

define dso_local i32 @"?u_e@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v66 = alloca i32, align 4
  %v67 = alloca [8 x i8], align 8
  store i32 0, ptr %v66, align 4
  store ptr %v66, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v67, ptr align 8 %m0, i64 8, i1 false)
  %t0 = zext i1 false to i32
  %t1 = shl i32 %t0, 1
  %t2 = zext i1 false to i32
  %t3 = or i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = shl i32 %t4, 2
  %t6 = or i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = shl i32 %t10, 4
  %t12 = or i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = shl i32 %t13, 5
  %t15 = or i32 %t12, %t14
  %t16 = zext i1 true to i32
  %t17 = shl i32 %t16, 6
  %t18 = or i32 %t15, %t17
  %t19 = zext i1 true to i32
  %t20 = shl i32 %t19, 7
  %t21 = or i32 %t18, %t20
  %t22 = zext i1 true to i32
  %t23 = shl i32 %t22, 8
  %t24 = or i32 %t21, %t23
  %t25 = zext i1 true to i32
  %t26 = shl i32 %t25, 9
  %t27 = or i32 %t24, %t26
  %t28 = zext i1 true to i32
  %t29 = shl i32 %t28, 10
  %t30 = or i32 %t27, %t29
  %t31 = zext i1 true to i32
  %t32 = shl i32 %t31, 11
  %t33 = or i32 %t30, %t32
  ret i32 %t33
}

define internal i32 @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v80 = alloca ptr, align 8
  %v81 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v80, align 8
  store i32 %a0, ptr %v81, align 4
  ret i32 1
}

define dso_local i32 @"?u_f@@YAHXZ"() {
L0:
  %v78 = alloca [1 x i8], align 1
  %v79 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0M@@QEAA@XZ"(ptr %v78)
  %t1 = call ptr @"??0M@@QEAA@$$QEAU0@@Z"(ptr %v79, ptr %v78)
  %t2 = zext i1 false to i32
  %t3 = shl i32 %t2, 1
  %t4 = zext i1 false to i32
  %t5 = or i32 %t4, %t3
  %t6 = zext i1 false to i32
  %t7 = shl i32 %t6, 2
  %t8 = or i32 %t5, %t7
  %t9 = zext i1 false to i32
  %t10 = shl i32 %t9, 3
  %t11 = or i32 %t8, %t10
  %t12 = zext i1 false to i32
  %t13 = shl i32 %t12, 4
  %t14 = or i32 %t11, %t13
  %t15 = zext i1 true to i32
  %t16 = shl i32 %t15, 5
  %t17 = or i32 %t14, %t16
  %t18 = zext i1 false to i32
  %t19 = shl i32 %t18, 6
  %t20 = or i32 %t17, %t19
  %t21 = zext i1 false to i32
  %t22 = shl i32 %t21, 7
  %t23 = or i32 %t20, %t22
  %t24 = zext i1 true to i32
  %t25 = shl i32 %t24, 8
  %t26 = or i32 %t23, %t25
  %t27 = zext i1 true to i32
  %t28 = shl i32 %t27, 9
  %t29 = or i32 %t26, %t28
  %t30 = zext i1 true to i32
  %t31 = shl i32 %t30, 10
  %t32 = or i32 %t29, %t31
  %t33 = zext i1 false to i32
  %t34 = shl i32 %t33, 11
  %t35 = or i32 %t32, %t34
  ret i32 %t35
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v84 = alloca i32, align 4
  store i32 0, ptr %v84, align 4
  %t0 = load i32, ptr %v84, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?u_a@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v84, align 4
  %t4 = load i32, ptr %v84, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?u_b@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v84, align 4
  %t8 = load i32, ptr %v84, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?u_c@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v84, align 4
  %t12 = load i32, ptr %v84, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?u_d@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v84, align 4
  %t16 = load i32, ptr %v84, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?u_e@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v84, align 4
  %t20 = load i32, ptr %v84, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?u_f@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v84, align 4
  %t24 = load i32, ptr %v84, align 4
  %t25 = and i32 %t24, 2147483647
  ret i32 %t25
}

define linkonce_odr dso_local ptr @"??0M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M@@QEAA@$$QEAU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

