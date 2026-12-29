target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?lists@@3QBHB" = internal constant [31 x i32] [i32 22112, i32 22102, i32 22100, i32 22100, i32 20100, i32 20100, i32 20100, i32 11101, i32 20100, i32 20100, i32 11101, i32 22002, i32 22102, i32 22102, i32 22102, i32 22102, i32 20102, i32 22112, i32 22112, i32 22112, i32 20100, i32 22102, i32 20000, i32 0, i32 0, i32 22000, i32 0, i32 20100, i32 20100, i32 20000, i32 20102], align 16

@"?of_fields@@3QBHB" = internal constant [8 x i32] [i32 3, i32 0, i32 1, i32 1, i32 1, i32 0, i32 0, i32 3], align 16

@"?by_the_best@@3QBHB" = internal constant [6 x i32] [i32 5, i32 5, i32 5, i32 5, i32 4, i32 4], align 16

define dso_local void @"?takes@@YAXP6AXXZ@Z"(ptr %a0) {
L0:
  %v106 = alloca ptr, align 8
  store ptr %a0, ptr %v106, align 8
  ret void
}

define dso_local void @"?takes_any@@YAXPEBX@Z"(ptr %a0) {
L0:
  %v108 = alloca ptr, align 8
  store ptr %a0, ptr %v108, align 8
  ret void
}

define dso_local i32 @"?which@@YAHP6AHH@Z@Z"(ptr %a0) {
L0:
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  ret i32 1
}

define dso_local i32 @"?which@@YAHP6AXXZ@Z"(ptr %a0) {
L0:
  %v113 = alloca ptr, align 8
  store ptr %a0, ptr %v113, align 8
  ret i32 2
}

define dso_local i32 @"?holds@@YAHUHolds@@@Z"(ptr %a0) {
L0:
  %v119 = alloca ptr, align 8
  store ptr %a0, ptr %v119, align 8
  %t0 = load ptr, ptr %v119, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?makes@@YAHUMade@@@Z"(i8 %a0) {
L0:
  %v125 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v125, align 1
  ret i32 3
}

define dso_local i32 @"?outer@@YAHUOuter@@@Z"(ptr %a0) {
L0:
  %v127 = alloca ptr, align 8
  store ptr %a0, ptr %v127, align 8
  %t0 = load ptr, ptr %v127, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  ret void
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  ret void
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v139 = alloca i32, align 4
  store i32 %a0, ptr %v139, align 4
  %t0 = load i32, ptr %v139, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [24 x i8], align 8
  %m12 = alloca [1 x i8], align 1
  %m13 = alloca [1 x i8], align 1
  %v134 = alloca i32, align 4
  %v135 = alloca i32, align 4
  %v136 = alloca i32, align 4
  %v137 = alloca i32, align 4
  %v138 = alloca [1 x i8], align 1
  store i32 0, ptr %v134, align 4
  store ptr @"?lists@@3QBHB", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr @"?lists@@3QBHB", i64 124
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v135, align 4
  %t6 = load i32, ptr %v134, align 4
  %t7 = mul i32 %t6, 31
  %t8 = load i32, ptr %v135, align 4
  %t9 = add i32 %t7, %t8
  store i32 %t9, ptr %v134, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  store ptr @"?of_fields@@3QBHB", ptr %m2, align 8
  %t12 = getelementptr inbounds i8, ptr @"?of_fields@@3QBHB", i64 32
  store ptr %t12, ptr %m3, align 8
  br label %L5
L5:
  %t13 = load ptr, ptr %m2, align 8
  %t14 = load ptr, ptr %m3, align 8
  %t15 = icmp ne ptr %t13, %t14
  br i1 %t15, label %L6, label %L8
L6:
  %t16 = load ptr, ptr %m2, align 8
  %t17 = load i32, ptr %t16, align 4
  store i32 %t17, ptr %v136, align 4
  %t18 = load i32, ptr %v134, align 4
  %t19 = mul i32 %t18, 31
  %t20 = load i32, ptr %v136, align 4
  %t21 = add i32 %t19, %t20
  store i32 %t21, ptr %v134, align 4
  br label %L7
L7:
  %t22 = load ptr, ptr %m2, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  store ptr %t23, ptr %m2, align 8
  br label %L5
L8:
  store ptr @"?by_the_best@@3QBHB", ptr %m4, align 8
  %t24 = getelementptr inbounds i8, ptr @"?by_the_best@@3QBHB", i64 24
  store ptr %t24, ptr %m5, align 8
  br label %L9
L9:
  %t25 = load ptr, ptr %m4, align 8
  %t26 = load ptr, ptr %m5, align 8
  %t27 = icmp ne ptr %t25, %t26
  br i1 %t27, label %L10, label %L12
L10:
  %t28 = load ptr, ptr %m4, align 8
  %t29 = load i32, ptr %t28, align 4
  store i32 %t29, ptr %v137, align 4
  %t30 = load i32, ptr %v134, align 4
  %t31 = mul i32 %t30, 31
  %t32 = load i32, ptr %v137, align 4
  %t33 = add i32 %t31, %t32
  store i32 %t33, ptr %v134, align 4
  br label %L11
L11:
  %t34 = load ptr, ptr %m4, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 4
  store ptr %t35, ptr %m4, align 8
  br label %L9
L12:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v138, ptr align 1 %m6, i64 1, i1 false)
  call void @"?takes@@YAXP6AXXZ@Z"(ptr @"lambda.1.invoke")
  call void @"?takes@@YAXP6AXXZ@Z"(ptr @"lambda.0.invoke")
  call void @"?takes_any@@YAXPEBX@Z"(ptr @"lambda.0.invoke")
  %t36 = load i32, ptr %v134, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?which@@YAHP6AHH@Z@Z"(ptr @"lambda.2.invoke")
  %t39 = mul nsw i32 %t38, 4
  %t40 = add i32 %t37, %t39
  %t41 = call i32 @"?which@@YAHP6AXXZ@Z"(ptr @"lambda.0.invoke")
  %t42 = add i32 %t40, %t41
  store i32 %t42, ptr %v134, align 4
  %t43 = load i32, ptr %v134, align 4
  %t44 = mul i32 %t43, 31
  call void @llvm.memset.p0.i64(ptr align 8 %m9, i8 0, i64 16, i1 false)
  store ptr @"lambda.0.invoke", ptr %m9, align 8
  %t45 = getelementptr inbounds i8, ptr %m9, i64 8
  store i32 2, ptr %t45, align 4
  %t46 = call i32 @"?holds@@YAHUHolds@@@Z"(ptr %m9)
  %t47 = mul nsw i32 %t46, 8
  %t48 = add i32 %t44, %t47
  %t49 = call ptr @"??0Made@@QEAA@P6AXXZ@Z"(ptr %m10, ptr @"lambda.0.invoke")
  %t50 = load i8, ptr %m10, align 1
  %t51 = call i32 @"?makes@@YAHUMade@@@Z"(i8 %t50)
  %t52 = add i32 %t48, %t51
  store i32 %t52, ptr %v134, align 4
  %t53 = load i32, ptr %v134, align 4
  %t54 = mul i32 %t53, 31
  call void @llvm.memset.p0.i64(ptr align 8 %m11, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m11, i8 0, i64 16, i1 false)
  %t55 = call ptr @"??0Number@@QEAA@H@Z"(ptr %m12, i32 1)
  %t56 = call i32 @"??BNumber@@QEBAHXZ"(ptr %m12)
  store i32 %t56, ptr %m11, align 4
  %t57 = call i32 @"?outer@@YAHUOuter@@@Z"(ptr %m11)
  %t58 = mul nsw i32 %t57, 4
  %t59 = add i32 %t54, %t58
  %t60 = call ptr @"??0Number@@QEAA@H@Z"(ptr %m13, i32 1)
  %t61 = load i8, ptr %m13, align 1
  %t62 = call i32 @"??$asks_outer@UNumber@@@@YAHUNumber@@@Z"(i8 %t61)
  %t63 = add i32 %t59, %t62
  store i32 %t63, ptr %v134, align 4
  %t64 = load i32, ptr %v134, align 4
  %t65 = mul i32 %t64, 31
  %t66 = mul nsw i32 2, 128
  %t67 = add i32 %t65, %t66
  %t68 = add i32 %t67, 12
  %t69 = and i32 %t68, 2147483647
  ret i32 %t69
}

define linkonce_odr dso_local ptr @"??0Made@@QEAA@P6AXXZ@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v123 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v123, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Made@@QEAA@P6AXXZ@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Number@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Number@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??BNumber@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??BNumber@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$asks_outer@UNumber@@@@YAHUNumber@@@Z"(i8 %a0) comdat {
L0:
  %v130 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v130, align 1
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$asks_outer@UNumber@@@@YAHUNumber@@@Z" = comdat any

define internal void @"lambda.1.invoke"() {
L0:
  call void @"lambda.1"(ptr null)
  ret void
}

define internal void @"lambda.0.invoke"() {
L0:
  call void @"lambda.0"(ptr null)
  ret void
}

define internal i32 @"lambda.2.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.2"(ptr null, i32 %a0)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

