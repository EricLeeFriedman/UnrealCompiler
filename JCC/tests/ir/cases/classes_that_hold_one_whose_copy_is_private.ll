target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHUMember@@@Z"(ptr %a0) {
L0:
  %v89 = alloca ptr, align 8
  store ptr %a0, ptr %v89, align 8
  %t0 = load ptr, ptr %v89, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?take@@YAHUConstant@@@Z"(ptr %a0) {
L0:
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v91, align 8
  %t0 = load ptr, ptr %v91, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?take@@YAHUDerived@@@Z"(ptr %a0) {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load ptr, ptr %v93, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?take@@YAHUArray@@@Z"(ptr %a0) {
L0:
  %v95 = alloca ptr, align 8
  store ptr %a0, ptr %v95, align 8
  %t0 = load ptr, ptr %v95, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?take@@YAHUDefaulted@@@Z"(ptr %a0) {
L0:
  %v97 = alloca ptr, align 8
  store ptr %a0, ptr %v97, align 8
  %t0 = load ptr, ptr %v97, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?take@@YAHUFriend@@@Z"(i32 %a0) {
L0:
  %v99 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v99, align 4
  %t0 = load i32, ptr %v99, align 4
  ret i32 %t0
}

define dso_local i32 @"?take@@YAHUNested@Key@@@Z"(i32 %a0) {
L0:
  %v101 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v101, align 4
  %t0 = load i32, ptr %v101, align 4
  ret i32 %t0
}

define dso_local i32 @"?take@@YAHUMoveHidden@@@Z"(i32 %a0) {
L0:
  %v103 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v103, align 4
  %t0 = load i32, ptr %v103, align 4
  ret i32 %t0
}

define dso_local i32 @"?take@@YAHUHoldsMoveHidden@@@Z"(i32 %a0) {
L0:
  %v105 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v105, align 4
  %t0 = load i32, ptr %v105, align 4
  ret i32 %t0
}

define dso_local i32 @"?take@@YAHUOfProtected@@@Z"(i32 %a0) {
L0:
  %v107 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v107, align 4
  %t0 = load i32, ptr %v107, align 4
  ret i32 %t0
}

define dso_local i32 @"?take@@YAHUHoldsProtected@@@Z"(ptr %a0) {
L0:
  %v109 = alloca ptr, align 8
  store ptr %a0, ptr %v109, align 8
  %t0 = load ptr, ptr %v109, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?take@@YAHUOwner@@@Z"(ptr %a0) {
L0:
  %v111 = alloca ptr, align 8
  store ptr %a0, ptr %v111, align 8
  %t0 = load ptr, ptr %v111, align 8
  %t1 = call i16 @"?get@?$Handle@F@@QEBAFXZ"(ptr %t0)
  %t2 = sext i16 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?take@@YAHTEither@@@Z"(ptr %a0) {
L0:
  %v113 = alloca ptr, align 8
  store ptr %a0, ptr %v113, align 8
  %t0 = load ptr, ptr %v113, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?of_traits@@YAHXZ"() {
L0:
  %v116 = alloca i32, align 4
  store i32 0, ptr %v116, align 4
  %t0 = load i32, ptr %v116, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v116, align 4
  %t4 = load i32, ptr %v116, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = zext i1 true to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v116, align 4
  %t8 = load i32, ptr %v116, align 4
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 false to i32
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v116, align 4
  %t12 = load i32, ptr %v116, align 4
  %t13 = mul nsw i32 %t12, 2
  %t14 = zext i1 true to i32
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v116, align 4
  %t16 = load i32, ptr %v116, align 4
  %t17 = mul nsw i32 %t16, 2
  %t18 = zext i1 false to i32
  %t19 = add nsw i32 %t17, %t18
  store i32 %t19, ptr %v116, align 4
  %t20 = load i32, ptr %v116, align 4
  %t21 = mul nsw i32 %t20, 2
  %t22 = zext i1 true to i32
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v116, align 4
  %t24 = load i32, ptr %v116, align 4
  %t25 = mul nsw i32 %t24, 2
  %t26 = zext i1 true to i32
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v116, align 4
  %t28 = load i32, ptr %v116, align 4
  ret i32 %t28
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [2 x i8], align 2
  %m12 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0Key@@QEAA@H@Z"(ptr %m0, i32 1)
  %t1 = call i32 @"?take@@YAHUMember@@@Z"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t2 = call ptr @"??0Key@@QEAA@H@Z"(ptr %m1, i32 2)
  %t3 = call i32 @"?take@@YAHUConstant@@@Z"(ptr %m1)
  %t4 = mul nsw i32 %t3, 2
  %t5 = add nsw i32 %t1, %t4
  %t6 = call ptr @"??0Key@@QEAA@H@Z"(ptr %m2, i32 3)
  %t7 = call i32 @"?take@@YAHUDerived@@@Z"(ptr %m2)
  %t8 = mul nsw i32 %t7, 3
  %t9 = add nsw i32 %t5, %t8
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  %t10 = call ptr @"??0Key@@QEAA@H@Z"(ptr %m3, i32 4)
  %t11 = call i32 @"?take@@YAHUArray@@@Z"(ptr %m3)
  %t12 = mul nsw i32 %t11, 4
  %t13 = add nsw i32 %t9, %t12
  %t14 = call ptr @"??0Defaulted@@QEAA@H@Z"(ptr %m4, i32 5)
  %t15 = call i32 @"?take@@YAHUDefaulted@@@Z"(ptr %m4)
  %t16 = mul nsw i32 %t15, 5
  %t17 = add nsw i32 %t13, %t16
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  %t18 = call ptr @"??0Key@@QEAA@H@Z"(ptr %m5, i32 6)
  %t19 = load i32, ptr %m5, align 4
  %t20 = call i32 @"?take@@YAHUFriend@@@Z"(i32 %t19)
  %t21 = mul nsw i32 %t20, 6
  %t22 = add nsw i32 %t17, %t21
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 4, i1 false)
  %t23 = call ptr @"??0Key@@QEAA@H@Z"(ptr %m6, i32 7)
  %t24 = load i32, ptr %m6, align 4
  %t25 = call i32 @"?take@@YAHUNested@Key@@@Z"(i32 %t24)
  %t26 = mul nsw i32 %t25, 7
  %t27 = add nsw i32 %t22, %t26
  %t28 = call ptr @"??0MoveHidden@@QEAA@H@Z"(ptr %m7, i32 8)
  %t29 = load i32, ptr %m7, align 4
  %t30 = call i32 @"?take@@YAHUMoveHidden@@@Z"(i32 %t29)
  %t31 = mul nsw i32 %t30, 8
  %t32 = add nsw i32 %t27, %t31
  call void @llvm.memset.p0.i64(ptr align 4 %m8, i8 0, i64 4, i1 false)
  %t33 = call ptr @"??0MoveHidden@@QEAA@H@Z"(ptr %m8, i32 9)
  %t34 = load i32, ptr %m8, align 4
  %t35 = call i32 @"?take@@YAHUHoldsMoveHidden@@@Z"(i32 %t34)
  %t36 = mul nsw i32 %t35, 9
  %t37 = add nsw i32 %t32, %t36
  %t38 = call ptr @"??0Protected@@QEAA@H@Z"(ptr %m9, i32 10)
  %t39 = load i32, ptr %m9, align 4
  %t40 = call i32 @"?take@@YAHUOfProtected@@@Z"(i32 %t39)
  %t41 = mul nsw i32 %t40, 10
  %t42 = add nsw i32 %t37, %t41
  call void @llvm.memset.p0.i64(ptr align 4 %m10, i8 0, i64 4, i1 false)
  %t43 = call ptr @"??0Protected@@QEAA@H@Z"(ptr %m10, i32 11)
  %t44 = call i32 @"?take@@YAHUHoldsProtected@@@Z"(ptr %m10)
  %t45 = mul nsw i32 %t44, 11
  %t46 = add nsw i32 %t42, %t45
  call void @llvm.memset.p0.i64(ptr align 2 %m11, i8 0, i64 2, i1 false)
  %t47 = trunc i32 12 to i16
  %t48 = call ptr @"??0?$Handle@F@@QEAA@F@Z"(ptr %m11, i16 %t47)
  %t49 = call i32 @"?take@@YAHUOwner@@@Z"(ptr %m11)
  %t50 = mul nsw i32 %t49, 12
  %t51 = add nsw i32 %t46, %t50
  %t52 = call ptr @"??0Either@@QEAA@H@Z"(ptr %m12, i32 13)
  %t53 = call i32 @"?take@@YAHTEither@@@Z"(ptr %m12)
  %t54 = mul nsw i32 %t53, 13
  %t55 = add nsw i32 %t51, %t54
  %t56 = call i32 @"?of_traits@@YAHXZ"()
  %t57 = mul nsw i32 %t56, 1000
  %t58 = add nsw i32 %t55, %t57
  ret i32 %t58
}

define linkonce_odr dso_local i16 @"?get@?$Handle@F@@QEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  ret i16 %t1
}

$"?get@?$Handle@F@@QEBAFXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Key@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Key@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Defaulted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v35, align 4
  %t3 = call ptr @"??0Key@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Defaulted@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0MoveHidden@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v48, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0MoveHidden@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Protected@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v60, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v60, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Protected@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Handle@F@@QEAA@F@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v77, align 2
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i16, ptr %v77, align 2
  store i16 %t2, ptr %t1, align 2
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Handle@F@@QEAA@F@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Either@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v87 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v87, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v87, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Either@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

