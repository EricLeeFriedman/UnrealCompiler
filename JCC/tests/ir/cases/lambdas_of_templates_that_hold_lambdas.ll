target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v77 = alloca i32, align 4
  store i32 %a0, ptr %v77, align 4
  %t0 = load i32, ptr %v77, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  %v82 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v82, align 8
  %t0 = load ptr, ptr %v82, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

define dso_local i32 @"?t3@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v82 = alloca i32, align 4
  %v83 = alloca [8 x i8], align 8
  store i32 0, ptr %v82, align 4
  store ptr %v82, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  call void @"??$fin@V<lambda_1>@?2??t3@@YAHXZ@@@YA?A_PV<lambda_1>@?2??t3@@YAHXZ@@Z"(ptr sret([8 x i8]) align 8 %v83, i64 %t0)
  call void @"??1?$Fin@V<lambda_1>@?2??t3@@YAHXZ@@@QEAA@XZ"(ptr %v83)
  %t1 = load i32, ptr %v82, align 4
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure) {
L0:
  %v85 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v85, align 8
  %t0 = load ptr, ptr %v85, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

define internal i32 @"lambda.9"(ptr %closure, i32 %a0) {
L0:
  %v97 = alloca ptr, align 8
  %v99 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v97, align 8
  store i32 %a0, ptr %v99, align 4
  %t0 = load ptr, ptr %v97, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v99, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define internal i32 @"lambda.10"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v102 = alloca i32, align 4
  %v103 = alloca i32, align 4
  store i32 %a0, ptr %v102, align 4
  store i32 %a1, ptr %v103, align 4
  %t0 = load i32, ptr %v102, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v103, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.11"(ptr %closure) {
L0:
  %v106 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v106, align 8
  %t0 = load ptr, ptr %v106, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.13"(ptr %closure) {
L0:
  %v111 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v111, align 8
  %t0 = load ptr, ptr %v111, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  %v115 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v115, align 8
  %t0 = load ptr, ptr %v115, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.15"(ptr %closure) {
L0:
  %v120 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v120, align 8
  %t0 = load ptr, ptr %v120, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?t40@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = call i32 @"?h@M@@QEAAHXZ"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.20"(ptr %closure) {
L0:
  ret i32 2
}

define internal i32 @"lambda.23"(ptr %closure) {
L0:
  %v155 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v155, align 8
  %t0 = load ptr, ptr %v155, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.25"(ptr %closure) {
L0:
  ret i32 1
}

define internal i32 @"lambda.26"(ptr %closure) {
L0:
  %v163 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v163, align 8
  %t0 = load ptr, ptr %v163, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?t0@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 11
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t2 = call i32 @"?t1@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 18
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"?t2@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 34
  br i1 %t5, label %L5, label %L6
L5:
  ret i32 3
L6:
  %t6 = call i32 @"?t3@@YAHXZ"()
  %t7 = icmp ne i32 %t6, 1
  br i1 %t7, label %L7, label %L8
L7:
  ret i32 4
L8:
  %t8 = call i32 @"?t4@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 78
  br i1 %t9, label %L9, label %L10
L9:
  ret i32 5
L10:
  %t10 = call i32 @"?t5@@YAHXZ"()
  %t11 = icmp ne i32 %t10, 9
  br i1 %t11, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t12 = call i32 @"?t6@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 17
  br i1 %t13, label %L13, label %L14
L13:
  ret i32 7
L14:
  %t14 = call i32 @"?t7@@YAHXZ"()
  %t15 = icmp ne i32 %t14, 10
  br i1 %t15, label %L15, label %L16
L15:
  ret i32 8
L16:
  %t16 = call i32 @"?t8@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 19
  br i1 %t17, label %L17, label %L18
L17:
  ret i32 9
L18:
  %t18 = call i32 @"?t9@@YAHXZ"()
  %t19 = icmp ne i32 %t18, 70
  br i1 %t19, label %L19, label %L20
L19:
  ret i32 10
L20:
  %t20 = call i32 @"?t10@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 25
  br i1 %t21, label %L21, label %L22
L21:
  ret i32 11
L22:
  %t22 = call i32 @"?t20@@YAHXZ"()
  %t23 = icmp ne i32 %t22, 1004
  br i1 %t23, label %L23, label %L24
L23:
  ret i32 12
L24:
  %t24 = call i32 @"?t21@@YAHXZ"()
  %t25 = icmp ne i32 %t24, 1004
  br i1 %t25, label %L25, label %L26
L25:
  ret i32 13
L26:
  %t26 = call i32 @"?t22@@YAHXZ"()
  %t27 = icmp ne i32 %t26, 1004
  br i1 %t27, label %L27, label %L28
L27:
  ret i32 14
L28:
  %t28 = call i32 @"?t23@@YAHXZ"()
  %t29 = icmp ne i32 %t28, 2004
  br i1 %t29, label %L29, label %L30
L29:
  ret i32 15
L30:
  %t30 = call i32 @"?t24@@YAHXZ"()
  %t31 = icmp ne i32 %t30, 2004
  br i1 %t31, label %L31, label %L32
L31:
  ret i32 16
L32:
  %t32 = call i32 @"?t25@@YAHXZ"()
  %t33 = icmp ne i32 %t32, 1003
  br i1 %t33, label %L33, label %L34
L33:
  ret i32 17
L34:
  %t34 = call i32 @"?t40@@YAHXZ"()
  %t35 = icmp ne i32 %t34, 1003
  br i1 %t35, label %L35, label %L36
L35:
  ret i32 18
L36:
  %t36 = call i32 @"?t41@@YAHXZ"()
  %t37 = icmp ne i32 %t36, 1004
  br i1 %t37, label %L37, label %L38
L37:
  ret i32 19
L38:
  %t38 = call i32 @"?t43@@YAHXZ"()
  %t39 = icmp ne i32 %t38, 51010
  br i1 %t39, label %L39, label %L40
L39:
  ret i32 20
L40:
  %t40 = call i32 @"?t45@@YAHXZ"()
  %t41 = icmp ne i32 %t40, 1003
  br i1 %t41, label %L41, label %L42
L41:
  ret i32 21
L42:
  %t42 = call i32 @"?t46@@YAHXZ"()
  %t43 = icmp ne i32 %t42, 1002
  br i1 %t43, label %L43, label %L44
L43:
  ret i32 22
L44:
  %t44 = call i32 @"?t47@@YAHXZ"()
  %t45 = icmp ne i32 %t44, 2010
  br i1 %t45, label %L45, label %L46
L45:
  ret i32 23
L46:
  %t46 = call i32 @"?t48@@YAHXZ"()
  %t47 = icmp ne i32 %t46, 2001
  br i1 %t47, label %L47, label %L48
L47:
  ret i32 24
L48:
  %t48 = call i32 @"?t49@@YAHXZ"()
  %t49 = icmp ne i32 %t48, 1005
  br i1 %t49, label %L49, label %L50
L49:
  ret i32 25
L50:
  %t50 = call i32 @"?t50@@YAHXZ"()
  %t51 = icmp ne i32 %t50, 3003
  br i1 %t51, label %L51, label %L52
L51:
  ret i32 26
L52:
  ret i32 0
}

define linkonce_odr dso_local void @"??$compose@V<lambda_1>@?1??t0@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@YA?A_PV<lambda_1>@?1??t0@@YAHXZ@V<lambda_2>@?1??1@YAHXZ@@Z"(ptr sret([2 x i8]) align 1 %ret, i8 %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [2 x i8], align 1
  %v24 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v24, align 1
  store i8 %a1, ptr %v25, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v24, i64 1, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v25, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 2, i1 false)
  ret void
}

$"??$compose@V<lambda_1>@?1??t0@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@YA?A_PV<lambda_1>@?1??t0@@YAHXZ@V<lambda_2>@?1??1@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.28"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v30, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v30, align 8
  %t2 = load i32, ptr %v33, align 4
  %t3 = call i32 @"lambda.2"(ptr %t1, i32 %t2)
  %t4 = call i32 @"lambda.2"(ptr %t0, i32 %t3)
  ret i32 %t4
}

define linkonce_odr dso_local void @"??$twice@V<lambda_1>@?1??t1@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t1@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v30, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v30, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"??$twice@V<lambda_1>@?1??t1@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t1@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$fin@V<lambda_1>@?2??t3@@YAHXZ@@@YA?A_PV<lambda_1>@?2??t3@@YAHXZ@@Z"(ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %v47 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v47, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %v47, i64 8, i1 false)
  ret void
}

$"??$fin@V<lambda_1>@?2??t3@@YAHXZ@@@YA?A_PV<lambda_1>@?2??t3@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Fin@V<lambda_1>@?2??t3@@YAHXZ@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"lambda.4"(ptr %t0)
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Fin@V<lambda_1>@?2??t3@@YAHXZ@@@QEAA@XZ" = comdat any

define internal i32 @"lambda.31"(ptr %closure) {
L0:
  %v51 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = call i32 @"lambda.5"(ptr %t0)
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$byref@V<lambda_1>@?1??t4@@YAHXZ@@@YA?A_PAEAV<lambda_1>@?1??t4@@YAHXZ@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

$"??$byref@V<lambda_1>@?1??t4@@YAHXZ@@@YA?A_PAEAV<lambda_1>@?1??t4@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.33"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v30, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v30, align 8
  %t2 = load i32, ptr %v33, align 4
  %t3 = call i32 @"lambda.9"(ptr %t1, i32 %t2)
  %t4 = call i32 @"lambda.9"(ptr %t0, i32 %t3)
  ret i32 %t4
}

define linkonce_odr dso_local void @"??$twice@V<lambda_1>@?2??t9@@YAHXZ@@@YA?A_PV<lambda_1>@?2??t9@@YAHXZ@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  call void @"??1R@@QEAA@XZ"(ptr %a0)
  ret void
}

$"??$twice@V<lambda_1>@?2??t9@@YAHXZ@@@YA?A_PV<lambda_1>@?2??t9@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.35"(ptr %closure, i32 %a0) {
L0:
  %v35 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v35, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v38, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %v39, align 4
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"lambda.10"(ptr %t0, i32 %t3, i32 %t1)
  ret i32 %t4
}

define internal void @"lambda.34"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v35 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v35, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load ptr, ptr %v35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 1, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v38, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

define linkonce_odr dso_local void @"??$curry@V<lambda_1>@?1??t10@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t10@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v35, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v35, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"??$curry@V<lambda_1>@?1??t10@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t10@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.36"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.11"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1??t20@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t20@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v69, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1??t20@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t20@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.38"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.13"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1??t22@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t22@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v69, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1??t22@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t22@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.39"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.14"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1??t23@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t23@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v69, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1??t23@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t23@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.41"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"?get@?$Q@H@@QEAA@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

$"?get@?$Q@H@@QEAA@XZ" = comdat any

define internal i32 @"lambda.43"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.20"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_2>@?1??t46@@YAHXZ@@@YA?A_PV<lambda_2>@?1??t46@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v69 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v69, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"??$wrap@V<lambda_2>@?1??t46@@YAHXZ@@@YA?A_PV<lambda_2>@?1??t46@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.44"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.23"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_2>@?1??t47@@YAHXZ@@@YA?A_PV<lambda_2>@?1??t47@@YAHXZ@@Z"(ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v69 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v69, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

$"??$wrap@V<lambda_2>@?1??t47@@YAHXZ@@@YA?A_PV<lambda_2>@?1??t47@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.45"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.26"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?3??t50@@YAHXZ@@@YA?A_PV<lambda_1>@?3??t50@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v69, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?3??t50@@YAHXZ@@@YA?A_PV<lambda_1>@?3??t50@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.46"(ptr %closure, i32 %a0) {
L0:
  %v55 = alloca ptr, align 8
  %v58 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v55, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  %t1 = load ptr, ptr %v55, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"??$adder@H@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v55 = alloca i32, align 4
  store i32 %a0, ptr %v55, align 4
  %t0 = load i32, ptr %v55, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$adder@H@@YA?A_PH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v17, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t4, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %t10, align 4
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0R@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1R@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, -1
  store i32 %t3, ptr %t1, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1R@@QEAA@XZ" = comdat any

define internal i32 @"lambda.47"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.15"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1??t24@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t24@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v69, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1??t24@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t24@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.48"(ptr %closure) {
L0:
  ret i32 4
}

define internal i32 @"lambda.49"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.25"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t48@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v69 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v69, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t48@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.50"(ptr %closure) {
L0:
  ret i32 5
}

define internal i32 @"lambda.51"(ptr %closure) {
L0:
  %this.addr = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v74 = alloca i32, align 4
  store i32 %a0, ptr %v74, align 4
  %t0 = load i32, ptr %v74, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
  %t0 = load i32, ptr %v73, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.52"(ptr %closure, i32 %a0) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v24, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 1
  store ptr %c1, ptr %v25, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = load i32, ptr %v28, align 4
  %t3 = call i32 @"lambda.1"(ptr %t1, i32 %t2)
  %t4 = call i32 @"lambda.0"(ptr %t0, i32 %t3)
  ret i32 %t4
}

define dso_local i32 @"?t0@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [2 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t1 = load i8, ptr %m2, align 1
  call void @"??$compose@V<lambda_1>@?1??t0@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@@@YA?A_PV<lambda_1>@?1??t0@@YAHXZ@V<lambda_2>@?1??1@YAHXZ@@Z"(ptr sret([2 x i8]) align 1 %m4, i8 %t1, i8 %t0)
  %t2 = call i32 @"lambda.52"(ptr %m4, i32 5)
  ret i32 %t2
}

define dso_local i32 @"?t1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v76 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @"??$twice@V<lambda_1>@?1??t1@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t1@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %m2, i8 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v76, ptr align 1 %m2, i64 1, i1 false)
  %t1 = call i32 @"lambda.28"(ptr %v76, i32 2)
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v79 = alloca i32, align 4
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v79, align 4
  store i32 %a1, ptr %v80, align 4
  %t0 = load i32, ptr %v79, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v80, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?t4@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v85 = alloca i32, align 4
  %v86 = alloca [8 x i8], align 8
  %v87 = alloca [8 x i8], align 8
  store i32 5, ptr %v85, align 4
  store ptr %v85, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v86, ptr align 8 %m0, i64 8, i1 false)
  call void @"??$byref@V<lambda_1>@?1??t4@@YAHXZ@@@YA?A_PAEAV<lambda_1>@?1??t4@@YAHXZ@@Z"(ptr sret([8 x i8]) align 8 %m1, ptr %v86)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v87, ptr align 8 %m1, i64 8, i1 false)
  %t0 = call i32 @"lambda.31"(ptr %v87)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"lambda.31"(ptr %v87)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v91 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v91, align 8
  %t0 = load ptr, ptr %v91, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v91 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v91, align 8
  %t0 = load ptr, ptr %v91, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  ret i32 7
}

define dso_local i32 @"?t9@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v95 = alloca i32, align 4
  %v96 = alloca i32, align 4
  %v97 = alloca [16 x i8], align 8
  %v98 = alloca [16 x i8], align 8
  store i32 0, ptr %v95, align 4
  %t0 = call ptr @"??0R@@QEAA@PEAH@Z"(ptr %v97, ptr %v95)
  %t1 = call ptr @"??0R@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v97)
  call void @"??$twice@V<lambda_1>@?2??t9@@YAHXZ@@@YA?A_PV<lambda_1>@?2??t9@@YAHXZ@@Z"(ptr sret([16 x i8]) align 8 %v98, ptr %m0)
  %t2 = call i32 @"lambda.33"(ptr %v98, i32 1)
  store i32 %t2, ptr %v96, align 4
  call void @"??1R@@QEAA@XZ"(ptr %v98)
  call void @"??1R@@QEAA@XZ"(ptr %v97)
  %t3 = load i32, ptr %v96, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr %v95, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?t10@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 4
  %v101 = alloca [1 x i8], align 1
  %v104 = alloca [8 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @"??$curry@V<lambda_1>@?1??t10@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t10@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %m2, i8 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v101, ptr align 1 %m2, i64 1, i1 false)
  call void @"lambda.34"(ptr %v101, ptr sret([8 x i8]) align 4 %m3, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v104, ptr align 4 %m3, i64 8, i1 false)
  %t1 = call i32 @"lambda.35"(ptr %v104, i32 2)
  %t2 = call i32 @"lambda.35"(ptr %v104, i32 3)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?t20@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v106 = alloca i32, align 4
  %v107 = alloca [4 x i8], align 4
  store i32 4, ptr %v106, align 4
  %t0 = load i32, ptr %v106, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v107, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v107, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  call void @"??$wrap@V<lambda_1>@?1??t20@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t20@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %m2, i32 %t1)
  %t2 = call i32 @"lambda.36"(ptr %m2)
  ret i32 %t2
}

define internal i32 @"lambda.12"(ptr %closure) {
L0:
  %v109 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v109, align 8
  %t0 = load ptr, ptr %v109, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?t22@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v111 = alloca i32, align 4
  %v112 = alloca [4 x i8], align 4
  %v113 = alloca [4 x i8], align 4
  store i32 4, ptr %v111, align 4
  %t0 = load i32, ptr %v111, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v112, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v112, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  call void @"??$wrap@V<lambda_1>@?1??t22@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t22@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %m2, i32 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v113, ptr align 4 %m2, i64 4, i1 false)
  %t2 = call i32 @"lambda.38"(ptr %v113)
  ret i32 %t2
}

define internal i32 @"lambda.16"(ptr %closure) {
L0:
  ret i32 3
}

define internal i32 @"lambda.18"(ptr %closure) {
L0:
  %v148 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v148, align 8
  %t0 = load ptr, ptr %v148, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"lambda.21"(ptr %closure, ptr sret([1 x i8]) align 1 %ret, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v151 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v151, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v151, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @"??$wrap@V<lambda_2>@?1??t46@@YAHXZ@@@YA?A_PV<lambda_2>@?1??t46@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %m1, i8 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m1, i64 1, i1 false)
  ret void
}

define dso_local i32 @"?t46@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v150 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v150, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m2, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @"lambda.21"(ptr %v150, ptr sret([1 x i8]) align 1 %m3, i8 %t0)
  %t1 = call i32 @"lambda.43"(ptr %m3)
  ret i32 %t1
}

define internal i32 @"lambda.24"(ptr %closure, i64 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v154 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v154, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v154, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  call void @"??$wrap@V<lambda_2>@?1??t47@@YAHXZ@@@YA?A_PV<lambda_2>@?1??t47@@YAHXZ@@Z"(ptr sret([8 x i8]) align 8 %m1, i64 %t0)
  %t1 = call i32 @"lambda.44"(ptr %m1)
  ret i32 %t1
}

define internal i32 @"lambda.53"(ptr %closure) {
L0:
  ret i32 1
}

define dso_local i32 @"?t50@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v162 = alloca i32, align 4
  %v163 = alloca i32, align 4
  %v164 = alloca [4 x i8], align 4
  store i32 0, ptr %v162, align 4
  store i32 0, ptr %v163, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v163, align 4
  %t1 = icmp slt i32 %t0, 3
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v163, align 4
  store i32 %t2, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t3 = load i32, ptr %m0, align 4
  call void @"??$wrap@V<lambda_1>@?3??t50@@YAHXZ@@@YA?A_PV<lambda_1>@?3??t50@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %m2, i32 %t3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v164, ptr align 4 %m2, i64 4, i1 false)
  %t4 = call i32 @"lambda.45"(ptr %v164)
  %t5 = load i32, ptr %v162, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v162, align 4
  br label %L3
L3:
  %t7 = load i32, ptr %v163, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v163, align 4
  br label %L1
L4:
  %t9 = load i32, ptr %v162, align 4
  ret i32 %t9
}

define internal i32 @"lambda.30"(ptr %closure, i32 %a0) {
L0:
  %v35 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v35, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v38, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %v39, align 4
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"lambda.3"(ptr %t0, i32 %t3, i32 %t1)
  ret i32 %t4
}

define internal void @"lambda.29"(ptr %closure, ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v35 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v35, align 8
  store i32 %a0, ptr %v38, align 4
  %t0 = load ptr, ptr %v35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t0, i64 1, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v38, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

define linkonce_odr dso_local void @"??$curry@V<lambda_1>@?1??t2@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t2@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v35, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v35, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"??$curry@V<lambda_1>@?1??t2@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t2@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.55"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v30, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v30, align 8
  %t2 = load i32, ptr %v33, align 4
  %t3 = call i32 @"lambda.46"(ptr %t1, i32 %t2)
  %t4 = call i32 @"lambda.46"(ptr %t0, i32 %t3)
  ret i32 %t4
}

define linkonce_odr dso_local void @"??$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v30, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v30, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@Z" = comdat any

define internal i32 @"lambda.56"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v30, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v30, align 8
  %t2 = load i32, ptr %v33, align 4
  %t3 = call i32 @"lambda.55"(ptr %t1, i32 %t2)
  %t4 = call i32 @"lambda.55"(ptr %t0, i32 %t3)
  ret i32 %t4
}

define linkonce_odr dso_local void @"??$twice@V<lambda_1>@?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@@Z@@@YA?A_PV<lambda_1>@?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV0?1???$adder@H@@YA?A_PH@Z@@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v30, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v30, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$twice@V<lambda_1>@?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@@Z@@@YA?A_PV<lambda_1>@?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV0?1???$adder@H@@YA?A_PH@Z@@Z@@Z" = comdat any

define internal i32 @"lambda.32"(ptr %closure) {
L0:
  %v169 = alloca ptr, align 8
  %v168 = alloca ptr, align 8
  %v167 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v169, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v168, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c2, ptr %v167, align 8
  %t0 = load ptr, ptr %v167, align 8
  %t1 = call i32 @"lambda.8"(ptr %t0)
  %t2 = load ptr, ptr %v168, align 8
  %t3 = call i32 @"lambda.6"(ptr %t2)
  %t4 = load ptr, ptr %v169, align 8
  %t5 = call i32 @"lambda.7"(ptr %t4)
  %t6 = add nsw i32 %t3, %t5
  %t7 = add nsw i32 %t1, %t6
  ret i32 %t7
}

define linkonce_odr dso_local void @"??$sum@V<lambda_1>@?1??t7@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@YA?A_PV<lambda_1>@?1??t7@@YAHXZ@V<lambda_2>@?1??1@YAHXZ@V<lambda_3>@?1??1@YAHXZ@@Z"(ptr sret([16 x i8]) align 8 %ret, i8 %a0, i32 %a1, i64 %a2) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v167 = alloca [1 x i8], align 1
  %v168 = alloca [4 x i8], align 4
  %v169 = alloca [8 x i8], align 8
  store i8 %a0, ptr %v167, align 1
  store i32 %a1, ptr %v168, align 4
  store i64 %a2, ptr %v169, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v169, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v168, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 12
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t1, ptr align 1 %v167, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

$"??$sum@V<lambda_1>@?1??t7@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@YA?A_PV<lambda_1>@?1??t7@@YAHXZ@V<lambda_2>@?1??1@YAHXZ@V<lambda_3>@?1??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$compose@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@V1?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@@Z@@@YA?A_PV<lambda_1>@?1???$adder@H@@YA?A_PH@Z@V0?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_P0@Z@@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v24, align 4
  store i32 %a1, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v24, i64 4, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v25, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 8, i1 false)
  ret void
}

$"??$compose@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@V1?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@@Z@@@YA?A_PV<lambda_1>@?1???$adder@H@@YA?A_PH@Z@V0?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_P0@Z@@Z" = comdat any

define internal i32 @"lambda.37"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.12"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1??t21@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t21@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v69, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1??t21@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t21@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.58"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.47"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??t24@@YAHXZ@@@YA?A_PV1?1??t24@@YAHXZ@@Z@@@YA?A_PV<lambda_1>@?1???$wrap@V<lambda_1>@?1??t24@@YAHXZ@@@YA?A_PV0?1??t24@@YAHXZ@@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v69, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??t24@@YAHXZ@@@YA?A_PV1?1??t24@@YAHXZ@@Z@@@YA?A_PV<lambda_1>@?1???$wrap@V<lambda_1>@?1??t24@@YAHXZ@@@YA?A_PV0?1??t24@@YAHXZ@@Z@@Z" = comdat any

define internal i32 @"lambda.40"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.16"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1??t25@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t25@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v69 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v69, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1??t25@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t25@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.59"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.48"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1??ig@@YA@XZ@@@YA?A_PV<lambda_1>@?1??ig@@YA@XZ@@Z"(ptr sret([1 x i8]) align 1 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v69 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v69, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1??ig@@YA@XZ@@@YA?A_PV<lambda_1>@?1??ig@@YA@XZ@@Z" = comdat any

define internal i32 @"lambda.42"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.18"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1???R1?1??t45@@YAHXZ@QEBA@H@Z@@@YA?A_PV<lambda_1>@?1???R0?1??t45@@YAHXZ@QEBA@H@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v69, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1???R1?1??t45@@YAHXZ@QEBA@H@Z@@@YA?A_PV<lambda_1>@?1???R0?1??t45@@YAHXZ@QEBA@H@Z@@Z" = comdat any

define internal i32 @"lambda.60"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.49"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV1?1??t48@@YAHXZ@@Z@@@YA?A_PV<lambda_1>@?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV0?1??t48@@YAHXZ@@Z@@Z"(ptr sret([1 x i8]) align 1 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v69 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v69, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV1?1??t48@@YAHXZ@@Z@@@YA?A_PV<lambda_1>@?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV0?1??t48@@YAHXZ@@Z@@Z" = comdat any

define internal i32 @"lambda.61"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.50"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1???RL@?1??t49@@YAHXZ@QEBA@XZ@@@YA?A_PV<lambda_1>@?1???RL@?1??t49@@YAHXZ@QEBA@XZ@@Z"(ptr sret([1 x i8]) align 1 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v69 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v69, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1???RL@?1??t49@@YAHXZ@QEBA@XZ@@@YA?A_PV<lambda_1>@?1???RL@?1??t49@@YAHXZ@QEBA@XZ@@Z" = comdat any

define internal i32 @"lambda.62"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.51"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1??g@M@@QEAA@XZ@@@YA?A_PV<lambda_1>@?1??g@M@@QEAA@XZ@@Z"(ptr sret([8 x i8]) align 8 %ret, i64 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v69 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v69, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m0, i64 8, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1??g@M@@QEAA@XZ@@@YA?A_PV<lambda_1>@?1??g@M@@QEAA@XZ@@Z" = comdat any

define linkonce_odr dso_local void @"?ig@@YA@XZ"(ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @"??$wrap@V<lambda_1>@?1??ig@@YA@XZ@@@YA?A_PV<lambda_1>@?1??ig@@YA@XZ@@Z"(ptr sret([1 x i8]) align 1 %m2, i8 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m2, i64 1, i1 false)
  ret void
}

$"?ig@@YA@XZ" = comdat any

define linkonce_odr dso_local void @"??RL@?1??t49@@YAHXZ@QEBA@XZ"(ptr %this, ptr sret([1 x i8]) align 1 %ret) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @"??$wrap@V<lambda_1>@?1???RL@?1??t49@@YAHXZ@QEBA@XZ@@@YA?A_PV<lambda_1>@?1???RL@?1??t49@@YAHXZ@QEBA@XZ@@Z"(ptr sret([1 x i8]) align 1 %m2, i8 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m2, i64 1, i1 false)
  ret void
}

$"??RL@?1??t49@@YAHXZ@QEBA@XZ" = comdat any

define linkonce_odr dso_local void @"?g@M@@QEAA@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  call void @"??$wrap@V<lambda_1>@?1??g@M@@QEAA@XZ@@@YA?A_PV<lambda_1>@?1??g@M@@QEAA@XZ@@Z"(ptr sret([8 x i8]) align 8 %m2, i64 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %m2, i64 8, i1 false)
  ret void
}

$"?g@M@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0R@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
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
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0R@@QEAA@PEAH@Z" = comdat any

define internal i32 @"lambda.63"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.39"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??t23@@YAHXZ@@@YA?A_PV1?1??t23@@YAHXZ@@Z@@@YA?A_PV<lambda_1>@?1???$wrap@V<lambda_1>@?1??t23@@YAHXZ@@@YA?A_PV0?1??t23@@YAHXZ@@Z@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v69, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??t23@@YAHXZ@@@YA?A_PV1?1??t23@@YAHXZ@@Z@@@YA?A_PV<lambda_1>@?1???$wrap@V<lambda_1>@?1??t23@@YAHXZ@@@YA?A_PV0?1??t23@@YAHXZ@@Z@@Z" = comdat any

define internal i32 @"lambda.64"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.53"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_3>@?1??t47@@YAHXZ@@@YA?A_PV<lambda_3>@?1??t47@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %ret, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v69 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v69, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"??$wrap@V<lambda_3>@?1??t47@@YAHXZ@@@YA?A_PV<lambda_3>@?1??t47@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.65"(ptr %closure) {
L0:
  %v134 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v134, align 8
  %t0 = load ptr, ptr %v134, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"?t2@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [8 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @"??$curry@V<lambda_1>@?1??t2@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t2@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %m2, i8 %t0)
  call void @"lambda.29"(ptr %m2, ptr sret([8 x i8]) align 4 %m3, i32 3)
  %t1 = call i32 @"lambda.30"(ptr %m3, i32 4)
  ret i32 %t1
}

define dso_local i32 @"?t5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  call void @"??$adder@H@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %m1, i32 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  call void @"??$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@Z"(ptr sret([4 x i8]) align 4 %m2, i32 %t0)
  %t1 = call i32 @"lambda.55"(ptr %m2, i32 1)
  ret i32 %t1
}

define dso_local i32 @"?t6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  call void @"??$adder@H@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %m2, i32 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %m2, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  call void @"??$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@Z"(ptr sret([4 x i8]) align 4 %m3, i32 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m3, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  call void @"??$twice@V<lambda_1>@?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@@Z@@@YA?A_PV<lambda_1>@?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV0?1???$adder@H@@YA?A_PH@Z@@Z@@Z"(ptr sret([4 x i8]) align 4 %m4, i32 %t1)
  %t2 = call i32 @"lambda.56"(ptr %m4, i32 1)
  ret i32 %t2
}

define dso_local i32 @"?t7@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [16 x i8], align 8
  %v91 = alloca i32, align 4
  store i32 1, ptr %v91, align 4
  store ptr %v91, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = load i32, ptr %v91, align 4
  store i32 %t1, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %m3, i64 4, i1 false)
  %t2 = load i32, ptr %m2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 %m5, i64 1, i1 false)
  %t3 = load i8, ptr %m4, align 1
  call void @"??$sum@V<lambda_1>@?1??t7@@YAHXZ@V<lambda_2>@?1??2@YAHXZ@V<lambda_3>@?1??2@YAHXZ@@@YA?A_PV<lambda_1>@?1??t7@@YAHXZ@V<lambda_2>@?1??1@YAHXZ@V<lambda_3>@?1??1@YAHXZ@@Z"(ptr sret([16 x i8]) align 8 %m6, i8 %t3, i32 %t2, i64 %t0)
  %t4 = call i32 @"lambda.32"(ptr %m6)
  ret i32 %t4
}

define internal i32 @"lambda.66"(ptr %closure, i32 %a0) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v24, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v25, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = load i32, ptr %v28, align 4
  %t3 = call i32 @"lambda.55"(ptr %t1, i32 %t2)
  %t4 = call i32 @"lambda.46"(ptr %t0, i32 %t3)
  ret i32 %t4
}

define dso_local i32 @"?t21@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v109 = alloca i32, align 4
  store i32 4, ptr %v109, align 4
  %t0 = load i32, ptr %v109, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  call void @"??$wrap@V<lambda_1>@?1??t21@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t21@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %m2, i32 %t1)
  %t2 = call i32 @"lambda.37"(ptr %m2)
  ret i32 %t2
}

define dso_local i32 @"?t23@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %v115 = alloca i32, align 4
  %v116 = alloca [4 x i8], align 4
  %v117 = alloca [4 x i8], align 4
  %v118 = alloca [4 x i8], align 4
  store i32 4, ptr %v115, align 4
  %t0 = load i32, ptr %v115, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v116, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v116, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  call void @"??$wrap@V<lambda_1>@?1??t23@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t23@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %m2, i32 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v117, ptr align 4 %m2, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v117, i64 4, i1 false)
  %t2 = load i32, ptr %m3, align 4
  call void @"??$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??t23@@YAHXZ@@@YA?A_PV1?1??t23@@YAHXZ@@Z@@@YA?A_PV<lambda_1>@?1???$wrap@V<lambda_1>@?1??t23@@YAHXZ@@@YA?A_PV0?1??t23@@YAHXZ@@Z@@Z"(ptr sret([4 x i8]) align 4 %m4, i32 %t2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v118, ptr align 4 %m4, i64 4, i1 false)
  %t3 = call i32 @"lambda.63"(ptr %v118)
  ret i32 %t3
}

define dso_local i32 @"?t24@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %v120 = alloca i32, align 4
  %v121 = alloca [4 x i8], align 4
  store i32 4, ptr %v120, align 4
  %t0 = load i32, ptr %v120, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v121, ptr align 4 %m0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v121, i64 4, i1 false)
  %t1 = load i32, ptr %m2, align 4
  call void @"??$wrap@V<lambda_1>@?1??t24@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t24@@YAHXZ@@Z"(ptr sret([4 x i8]) align 4 %m3, i32 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %m3, i64 4, i1 false)
  %t2 = load i32, ptr %m1, align 4
  call void @"??$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??t24@@YAHXZ@@@YA?A_PV1?1??t24@@YAHXZ@@Z@@@YA?A_PV<lambda_1>@?1???$wrap@V<lambda_1>@?1??t24@@YAHXZ@@@YA?A_PV0?1??t24@@YAHXZ@@Z@@Z"(ptr sret([4 x i8]) align 4 %m4, i32 %t2)
  %t3 = call i32 @"lambda.58"(ptr %m4)
  ret i32 %t3
}

define dso_local i32 @"?t25@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @"??$wrap@V<lambda_1>@?1??t25@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t25@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %m2, i8 %t0)
  %t1 = call i32 @"lambda.40"(ptr %m2)
  ret i32 %t1
}

define dso_local i32 @"?t41@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @"?ig@@YA@XZ"(ptr sret([1 x i8]) align 1 %m0)
  %t0 = call i32 @"lambda.59"(ptr %m0)
  ret i32 %t0
}

define internal i32 @"lambda.17"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v148 = alloca i32, align 4
  store i32 %a0, ptr %v148, align 4
  %t0 = load i32, ptr %v148, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  call void @"??$wrap@V<lambda_1>@?1???R1?1??t45@@YAHXZ@QEBA@H@Z@@@YA?A_PV<lambda_1>@?1???R0?1??t45@@YAHXZ@QEBA@H@Z@@Z"(ptr sret([4 x i8]) align 4 %m2, i32 %t1)
  %t2 = call i32 @"lambda.42"(ptr %m2)
  ret i32 %t2
}

define dso_local i32 @"?t45@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v147 = alloca ptr, align 8
  store ptr @"lambda.17.invoke", ptr %v147, align 8
  %t0 = load ptr, ptr %v147, align 8
  %t1 = call i32 %t0(i32 3)
  ret i32 %t1
}

define internal i32 @"lambda.54"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v154 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v154, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v154, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  call void @"??$wrap@V<lambda_3>@?1??t47@@YAHXZ@@@YA?A_PV<lambda_3>@?1??t47@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %m1, i8 %t0)
  %t1 = call i32 @"lambda.64"(ptr %m1)
  ret i32 %t1
}

define dso_local i32 @"?t47@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v153 = alloca [1 x i8], align 1
  %v155 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v153, ptr align 1 %m0, i64 1, i1 false)
  store i32 9, ptr %v155, align 4
  store ptr %v155, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m2, i64 8, i1 false)
  %t0 = load i64, ptr %m1, align 8
  %t1 = call i32 @"lambda.24"(ptr %v153, i64 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 %m4, i64 1, i1 false)
  %t2 = load i8, ptr %m3, align 1
  %t3 = call i32 @"lambda.54"(ptr %v153, i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?t48@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t0 = load i8, ptr %m2, align 1
  call void @"??$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV<lambda_1>@?1??t48@@YAHXZ@@Z"(ptr sret([1 x i8]) align 1 %m4, i8 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m4, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  call void @"??$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV1?1??t48@@YAHXZ@@Z@@@YA?A_PV<lambda_1>@?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV0?1??t48@@YAHXZ@@Z@@Z"(ptr sret([1 x i8]) align 1 %m5, i8 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m5, i64 1, i1 false)
  %t2 = load i8, ptr %m0, align 1
  %t3 = call i32 @"??$run2@V<lambda_1>@?1???$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV1?1??t48@@YAHXZ@@Z@@@YA?A_PV1?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV1?1??t48@@YAHXZ@@Z@@Z@@@YAHV<lambda_1>@?1???$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV1?1??t48@@YAHXZ@@Z@@@YA?A_PV0?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV0?1??t48@@YAHXZ@@Z@@Z@@Z"(i8 %t2)
  ret i32 %t3
}

define dso_local i32 @"?t49@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  call void @"??RL@?1??t49@@YAHXZ@QEBA@XZ"(ptr %m0, ptr sret([1 x i8]) align 1 %m1)
  %t0 = call i32 @"lambda.61"(ptr %m1)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?h@M@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?g@M@@QEAA@XZ"(ptr %t0, ptr sret([8 x i8]) align 8 %m0)
  %t1 = call i32 @"lambda.62"(ptr %m0)
  ret i32 %t1
}

$"?h@M@@QEAAHXZ" = comdat any

define internal i32 @"lambda.67"(ptr %closure) {
L0:
  %v69 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = call i32 @"lambda.65"(ptr %t0)
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

define linkonce_odr dso_local void @"??$wrap@V<lambda_1>@?1??w@?$Q@H@@QEAA@XZ@@@YA?A_PV<lambda_1>@?1??w@?$Q@H@@QEAA@XZ@@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v69 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v69, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v69, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 4, i1 false)
  ret void
}

$"??$wrap@V<lambda_1>@?1??w@?$Q@H@@QEAA@XZ@@@YA?A_PV<lambda_1>@?1??w@?$Q@H@@QEAA@XZ@@Z" = comdat any

define linkonce_odr dso_local void @"?w@?$Q@H@@QEAA@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  call void @"??$wrap@V<lambda_1>@?1??w@?$Q@H@@QEAA@XZ@@@YA?A_PV<lambda_1>@?1??w@?$Q@H@@QEAA@XZ@@Z"(ptr sret([4 x i8]) align 4 %m2, i32 %t2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m2, i64 4, i1 false)
  ret void
}

$"?w@?$Q@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$compose@V<lambda_1>@?1???$compose@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@V1?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@V1?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_P0@Z@@Z@V1?1???$compose@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@V1?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@@Z@@@YA?A_P01@Z@@@YA?A_PV<lambda_1>@?1???$compose@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@V1?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@@Z@@@YA?A_PV0?1???$adder@H@@YA?A_PH@Z@V0?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_P0@Z@@Z@2@Z"(ptr sret([16 x i8]) align 4 %ret, i64 %a0, i64 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 4
  %v24 = alloca [8 x i8], align 4
  %v25 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v24, align 4
  store i64 %a1, ptr %v25, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v24, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v25, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %m0, i64 16, i1 false)
  ret void
}

$"??$compose@V<lambda_1>@?1???$compose@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@V1?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@V1?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_P0@Z@@Z@V1?1???$compose@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@V1?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@@Z@@@YA?A_P01@Z@@@YA?A_PV<lambda_1>@?1???$compose@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@V1?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@@Z@@@YA?A_PV0?1???$adder@H@@YA?A_PH@Z@V0?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_P0@Z@@Z@2@Z" = comdat any

define linkonce_odr dso_local i32 @"??$run2@V<lambda_1>@?1???$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV1?1??t48@@YAHXZ@@Z@@@YA?A_PV1?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV1?1??t48@@YAHXZ@@Z@@Z@@@YAHV<lambda_1>@?1???$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV1?1??t48@@YAHXZ@@Z@@@YA?A_PV0?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV0?1??t48@@YAHXZ@@Z@@Z@@Z"(i8 %a0) comdat {
L0:
  %v124 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v124, align 1
  %t0 = call i32 @"lambda.60"(ptr %v124)
  ret i32 %t0
}

$"??$run2@V<lambda_1>@?1???$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV1?1??t48@@YAHXZ@@Z@@@YA?A_PV1?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV1?1??t48@@YAHXZ@@Z@@Z@@@YAHV<lambda_1>@?1???$wrap@V<lambda_1>@?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV1?1??t48@@YAHXZ@@Z@@@YA?A_PV0?1???$wrap@V<lambda_1>@?1??t48@@YAHXZ@@@YA?A_PV0?1??t48@@YAHXZ@@Z@@Z@@Z" = comdat any

define internal i32 @"lambda.69"(ptr %closure, i32 %a0) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v24, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v25, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v25, align 8
  %t2 = load i32, ptr %v28, align 4
  %t3 = call i32 @"lambda.66"(ptr %t1, i32 %t2)
  %t4 = call i32 @"lambda.66"(ptr %t0, i32 %t3)
  ret i32 %t4
}

define dso_local i32 @"?t8@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [8 x i8], align 4
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [16 x i8], align 4
  %v93 = alloca [8 x i8], align 4
  call void @"??$adder@H@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %m2, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %m2, i64 4, i1 false)
  %t0 = load i32, ptr %m1, align 4
  call void @"??$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@Z"(ptr sret([4 x i8]) align 4 %m3, i32 %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m3, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  call void @"??$adder@H@@YA?A_PH@Z"(ptr sret([4 x i8]) align 4 %m5, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %m5, i64 4, i1 false)
  %t2 = load i32, ptr %m4, align 4
  call void @"??$compose@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@V1?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@@Z@@@YA?A_PV<lambda_1>@?1???$adder@H@@YA?A_PH@Z@V0?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_P0@Z@@Z"(ptr sret([8 x i8]) align 4 %m6, i32 %t2, i32 %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v93, ptr align 4 %m6, i64 8, i1 false)
  %t3 = call i32 @"lambda.66"(ptr %v93, i32 3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m7, ptr align 4 %v93, i64 8, i1 false)
  %t4 = load i64, ptr %m7, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m8, ptr align 4 %v93, i64 8, i1 false)
  %t5 = load i64, ptr %m8, align 4
  call void @"??$compose@V<lambda_1>@?1???$compose@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@V1?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@V1?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_P0@Z@@Z@V1?1???$compose@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@V1?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@@Z@@@YA?A_P01@Z@@@YA?A_PV<lambda_1>@?1???$compose@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@V1?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_PV1?1???$adder@H@@YA?A_PH@Z@@Z@@@YA?A_PV0?1???$adder@H@@YA?A_PH@Z@V0?1???$twice@V<lambda_1>@?1???$adder@H@@YA?A_PH@Z@@@YA?A_P0@Z@@Z@2@Z"(ptr sret([16 x i8]) align 4 %m9, i64 %t5, i64 %t4)
  %t6 = call i32 @"lambda.69"(ptr %m9, i32 1)
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?t43@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v144 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v144, i8 0, i64 4, i1 false)
  store i32 5, ptr %v144, align 4
  call void @"?get@?$Q@H@@QEAA@XZ"(ptr %v144, ptr sret([8 x i8]) align 8 %m0)
  %t0 = call i32 @"lambda.41"(ptr %m0)
  %t1 = mul nsw i32 %t0, 10000
  call void @"?w@?$Q@H@@QEAA@XZ"(ptr %v144, ptr sret([4 x i8]) align 4 %m1)
  %t2 = call i32 @"lambda.67"(ptr %m1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.17.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.17"(ptr null, i32 %a0)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

