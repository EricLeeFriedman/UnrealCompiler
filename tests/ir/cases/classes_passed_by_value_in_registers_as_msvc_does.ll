target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?t1@@YAHUS1@@@Z"(i8 %a0) {
L0:
  %v123 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v123, align 1
  %t0 = load i8, ptr %v123, align 1
  %t1 = sext i8 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?t2@@YAHUS2@@@Z"(i16 %a0) {
L0:
  %v125 = alloca [2 x i8], align 2
  store i16 %a0, ptr %v125, align 2
  %t0 = load i16, ptr %v125, align 2
  %t1 = sext i16 %t0 to i32
  call void @"??1S2@@QEAA@XZ"(ptr %v125)
  ret i32 %t1
}

define dso_local i32 @"?t4@@YAHUS4@@@Z"(ptr %a0) {
L0:
  %v127 = alloca ptr, align 8
  store ptr %a0, ptr %v127, align 8
  %t0 = load ptr, ptr %v127, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?t8@@YAHUS8@@@Z"(i64 %a0) {
L0:
  %v129 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v129, align 4
  %t0 = load i32, ptr %v129, align 4
  %t1 = getelementptr inbounds i8, ptr %v129, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  call void @"??1S8@@QEAA@XZ"(ptr %v129)
  ret i32 %t3
}

define dso_local i32 @"?t8d@@YAHUS8d@@@Z"(i64 %a0) {
L0:
  %v131 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v131, align 4
  %t0 = load i32, ptr %v131, align 4
  %t1 = getelementptr inbounds i8, ptr %v131, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t0, %t2
  call void @"??1S8d@@QEAA@XZ"(ptr %v131)
  ret i32 %t3
}

define dso_local i32 @"?tm@@YAHUMove@@@Z"(ptr %a0) {
L0:
  %v133 = alloca ptr, align 8
  store ptr %a0, ptr %v133, align 8
  %t0 = load ptr, ptr %v133, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v133, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sub nsw i32 %t1, %t4
  call void @"??1Move@@QEAA@XZ"(ptr %a0)
  ret i32 %t5
}

define dso_local i32 @"?tp@@YAHVPriv@@@Z"(ptr %a0) {
L0:
  %v135 = alloca ptr, align 8
  store ptr %a0, ptr %v135, align 8
  %t0 = load ptr, ptr %v135, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?tr@@YAHURef@@@Z"(i64 %a0) {
L0:
  %v137 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v137, align 8
  %t0 = load ptr, ptr %v137, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?tc@@YAHUConsts@@@Z"(i64 %a0) {
L0:
  %v139 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v139, align 4
  %t0 = load i32, ptr %v139, align 4
  %t1 = getelementptr inbounds i8, ptr %v139, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?te@@YAHUEmpty@@H@Z"(i8 %a0, i32 %a1) {
L0:
  %v141 = alloca [1 x i8], align 1
  %v142 = alloca i32, align 4
  store i8 %a0, ptr %v141, align 1
  store i32 %a1, ptr %v142, align 4
  %t0 = load i32, ptr %v142, align 4
  ret i32 %t0
}

define dso_local i32 @"?tb@@YAHUBig@@@Z"(ptr %a0) {
L0:
  %v144 = alloca ptr, align 8
  store ptr %a0, ptr %v144, align 8
  %t0 = load ptr, ptr %v144, align 8
  %t1 = sext i32 3 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  call void @"??1Big@@QEAA@XZ"(ptr %a0)
  ret i32 %t4
}

define dso_local i32 @"?tbp@@YAHUBigPlain@@@Z"(ptr %a0) {
L0:
  %v146 = alloca ptr, align 8
  store ptr %a0, ptr %v146, align 8
  %t0 = load ptr, ptr %v146, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?td@@YAHUD@@@Z"(i64 %a0) {
L0:
  %v148 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v148, align 4
  %t0 = load i32, ptr %v148, align 4
  %t1 = getelementptr inbounds i8, ptr %v148, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  call void @"??1B@@QEAA@XZ"(ptr %v148)
  ret i32 %t3
}

define dso_local i32 @"?tw@@YAHUW@@@Z"(ptr %a0) {
L0:
  %v150 = alloca ptr, align 8
  store ptr %a0, ptr %v150, align 8
  %t0 = load ptr, ptr %v150, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v150, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?t3@@YAHUS3@@@Z"(ptr %a0) {
L0:
  %v152 = alloca ptr, align 8
  store ptr %a0, ptr %v152, align 8
  %t0 = load ptr, ptr %v152, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = load ptr, ptr %v152, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 1
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t1 to i32
  %t6 = sext i8 %t4 to i32
  %t7 = add nsw i32 %t5, %t6
  %t8 = load ptr, ptr %v152, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 2
  %t10 = load i8, ptr %t9, align 1
  %t11 = sext i8 %t10 to i32
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

define dso_local i32 @"?tma@@YAHUMA@@@Z"(i32 %a0) {
L0:
  %v154 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v154, align 4
  %t0 = load i32, ptr %v154, align 4
  ret i32 %t0
}

define dso_local i32 @"?tv@@YAHUV@@@Z"(ptr %a0) {
L0:
  %v156 = alloca ptr, align 8
  store ptr %a0, ptr %v156, align 8
  %t0 = load ptr, ptr %v156, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [2 x i8], align 2
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [16 x i8], align 4
  %m11 = alloca [16 x i8], align 4
  %m12 = alloca [8 x i8], align 4
  %m13 = alloca [8 x i8], align 4
  %m14 = alloca [3 x i8], align 1
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [16 x i8], align 8
  %v159 = alloca i32, align 4
  %v160 = alloca i32, align 4
  store i32 7, ptr %v159, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %m0, align 1
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"?t1@@YAHUS1@@@Z"(i8 %t1)
  %t3 = trunc i32 2 to i16
  %t4 = call ptr @"??0S2@@QEAA@F@Z"(ptr %m1, i16 %t3)
  %t5 = load i16, ptr %m1, align 2
  %t6 = call i32 @"?t2@@YAHUS2@@@Z"(i16 %t5)
  %t7 = add nsw i32 %t2, %t6
  %t8 = call ptr @"??0S4@@QEAA@H@Z"(ptr %m2, i32 3)
  %t9 = call i32 @"?t4@@YAHUS4@@@Z"(ptr %m2)
  %t10 = add nsw i32 %t7, %t9
  %t11 = call ptr @"??0S8@@QEAA@HH@Z"(ptr %m3, i32 4, i32 5)
  %t12 = load i64, ptr %m3, align 4
  %t13 = call i32 @"?t8@@YAHUS8@@@Z"(i64 %t12)
  %t14 = add nsw i32 %t10, %t13
  %t15 = call ptr @"??0S8d@@QEAA@HH@Z"(ptr %m4, i32 2, i32 3)
  %t16 = load i64, ptr %m4, align 4
  %t17 = call i32 @"?t8d@@YAHUS8d@@@Z"(i64 %t16)
  %t18 = add nsw i32 %t14, %t17
  %t19 = call ptr @"??0Move@@QEAA@HH@Z"(ptr %m5, i32 9, i32 1)
  %t20 = call i32 @"?tm@@YAHUMove@@@Z"(ptr %m5)
  %t21 = add nsw i32 %t18, %t20
  %t22 = call ptr @"??0Priv@@QEAA@H@Z"(ptr %m6, i32 6)
  %t23 = call i32 @"?tp@@YAHVPriv@@@Z"(ptr %m6)
  %t24 = add nsw i32 %t21, %t23
  call void @llvm.memset.p0.i64(ptr align 8 %m7, i8 0, i64 8, i1 false)
  store ptr %v159, ptr %m7, align 8
  %t25 = load i64, ptr %m7, align 8
  %t26 = call i32 @"?tr@@YAHURef@@@Z"(i64 %t25)
  %t27 = add nsw i32 %t24, %t26
  call void @llvm.memset.p0.i64(ptr align 4 %m8, i8 0, i64 8, i1 false)
  store i32 1, ptr %m8, align 4
  %t28 = getelementptr inbounds i8, ptr %m8, i64 4
  store i32 2, ptr %t28, align 4
  %t29 = load i64, ptr %m8, align 4
  %t30 = call i32 @"?tc@@YAHUConsts@@@Z"(i64 %t29)
  %t31 = add nsw i32 %t27, %t30
  store i32 %t31, ptr %v160, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m9, i8 0, i64 1, i1 false)
  %t32 = load i8, ptr %m9, align 1
  %t33 = call i32 @"?te@@YAHUEmpty@@H@Z"(i8 %t32, i32 4)
  %t34 = call ptr @"??0Big@@QEAA@H@Z"(ptr %m10, i32 3)
  %t35 = call i32 @"?tb@@YAHUBig@@@Z"(ptr %m10)
  %t36 = add nsw i32 %t33, %t35
  call void @llvm.memset.p0.i64(ptr align 4 %m11, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m11, i8 0, i64 16, i1 false)
  store i32 1, ptr %m11, align 4
  %t37 = getelementptr inbounds i8, ptr %m11, i64 4
  store i32 2, ptr %t37, align 4
  %t38 = getelementptr inbounds i8, ptr %m11, i64 8
  store i32 3, ptr %t38, align 4
  %t39 = getelementptr inbounds i8, ptr %m11, i64 12
  store i32 4, ptr %t39, align 4
  %t40 = call i32 @"?tbp@@YAHUBigPlain@@@Z"(ptr %m11)
  %t41 = add nsw i32 %t36, %t40
  call void @llvm.memset.p0.i64(ptr align 4 %m12, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m12, i8 0, i64 4, i1 false)
  store i32 1, ptr %m12, align 4
  %t42 = getelementptr inbounds i8, ptr %m12, i64 4
  store i32 2, ptr %t42, align 4
  %t43 = load i64, ptr %m12, align 4
  %t44 = call i32 @"?td@@YAHUD@@@Z"(i64 %t43)
  %t45 = add nsw i32 %t41, %t44
  call void @llvm.memset.p0.i64(ptr align 4 %m13, i8 0, i64 8, i1 false)
  %t46 = call ptr @"??0M@@QEAA@H@Z"(ptr %m13, i32 3)
  %t47 = getelementptr inbounds i8, ptr %m13, i64 4
  store i32 4, ptr %t47, align 4
  %t48 = call i32 @"?tw@@YAHUW@@@Z"(ptr %m13)
  %t49 = add nsw i32 %t45, %t48
  call void @llvm.memset.p0.i64(ptr align 1 %m14, i8 0, i64 3, i1 false)
  %t50 = trunc i32 1 to i8
  store i8 %t50, ptr %m14, align 1
  %t51 = getelementptr inbounds i8, ptr %m14, i64 1
  %t52 = trunc i32 2 to i8
  store i8 %t52, ptr %t51, align 1
  %t53 = getelementptr inbounds i8, ptr %m14, i64 2
  %t54 = trunc i32 3 to i8
  store i8 %t54, ptr %t53, align 1
  %t55 = call i32 @"?t3@@YAHUS3@@@Z"(ptr %m14)
  %t56 = add nsw i32 %t49, %t55
  %t57 = call ptr @"??0MA@@QEAA@H@Z"(ptr %m15, i32 5)
  %t58 = load i32, ptr %m15, align 4
  %t59 = call i32 @"?tma@@YAHUMA@@@Z"(i32 %t58)
  %t60 = add nsw i32 %t56, %t59
  %t61 = call ptr @"??0V@@QEAA@H@Z"(ptr %m16, i32 8)
  %t62 = call i32 @"?tv@@YAHUV@@@Z"(ptr %m16)
  %t63 = add nsw i32 %t60, %t62
  %t64 = load i32, ptr %v160, align 4
  %t65 = add nsw i32 %t64, %t63
  store i32 %t65, ptr %v160, align 4
  %t66 = load i32, ptr %v160, align 4
  %t67 = load i32, ptr @"?ended@@3HA", align 4
  %t68 = add nsw i32 %t66, %t67
  ret i32 %t68
}

define linkonce_odr dso_local void @"??1S2@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S2@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1S8@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S8@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1S8d@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 100
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S8d@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Move@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1000
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Move@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Big@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 10000
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Big@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 100000
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0S2@@QEAA@F@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v18, align 2
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i16, ptr %v18, align 2
  store i16 %t2, ptr %t1, align 2
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S2@@QEAA@F@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S4@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v24, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S4@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S8@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  store i32 %a1, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v32, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v33, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0S8@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0S8d@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  store i32 %a1, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v40, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v41, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0S8d@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Move@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v50, align 4
  store i32 %a1, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v50, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v51, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Move@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Priv@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v63 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v63, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v63, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Priv@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Big@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v79, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 16, i1 false)
  %t2 = load i32, ptr %v79, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v79, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = load i32, ptr %v79, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 12
  %t8 = load i32, ptr %v79, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %t7, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Big@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v95 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v95, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v95, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0M@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0MA@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v111 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v111, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v111, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0MA@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v120 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v120, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7V@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v120, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0V@@QEAA@H@Z" = comdat any

@"??_7V@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@V@@UEAAHXZ"], comdat, align 8

$"??_7V@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@V@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@V@@UEAAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

