target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?fo@@YAHH@Z"(i32 %a0) {
L0:
  %v84 = alloca i32, align 4
  store i32 %a0, ptr %v84, align 4
  %t0 = load i32, ptr %v84, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?fo@@YAH_J@Z"(i64 %a0) {
L0:
  %v86 = alloca i64, align 8
  store i64 %a0, ptr %v86, align 8
  %t0 = sub nsw i32 0, 1
  ret i32 %t0
}

define dso_local i32 @"?fm@@YAHH@Z"(i32 %a0) {
L0:
  %v88 = alloca i32, align 4
  store i32 %a0, ptr %v88, align 4
  %t0 = load i32, ptr %v88, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define dso_local i16 @"?one@@YAFD@Z"(i8 %a0) {
L0:
  %v94 = alloca i8, align 1
  store i8 %a0, ptr %v94, align 1
  %t0 = trunc i32 0 to i16
  ret i16 %t0
}

define dso_local i32 @"?check@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v96 = alloca i32, align 4
  %v97 = alloca i32, align 4
  store i32 %a0, ptr %v96, align 4
  store i32 %a1, ptr %v97, align 4
  %t0 = load i32, ptr %v96, align 4
  %t1 = load i32, ptr %v97, align 4
  %t2 = icmp eq i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  ret i32 %t3
}

define dso_local i32 @"?assigned@@YAHXZ"() {
L0:
  %v100 = alloca [4 x i8], align 4
  %v101 = alloca [4 x i8], align 4
  %v102 = alloca [4 x i8], align 4
  %v103 = alloca [4 x i8], align 4
  %v104 = alloca [4 x i8], align 4
  %v105 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v100, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v101, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v102, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v103, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v104, i8 0, i64 4, i1 false)
  store i32 0, ptr %v105, align 4
  call void @"??4A@@QEAAXP6AHH@Z@Z"(ptr %v100, ptr @"??$tf@H@@YAHH@Z")
  %t0 = load i32, ptr %v100, align 4
  %t1 = call i32 @"?check@@YAHHH@Z"(i32 %t0, i32 8)
  %t2 = load i32, ptr %v105, align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr %v105, align 4
  call void @"??4A@@QEAAXP6AHH@Z@Z"(ptr %v100, ptr @"??$tf@H@@YAHH@Z")
  %t4 = load i32, ptr %v100, align 4
  %t5 = call i32 @"?check@@YAHHH@Z"(i32 %t4, i32 8)
  %t6 = load i32, ptr %v105, align 4
  %t7 = add nsw i32 %t6, %t5
  store i32 %t7, ptr %v105, align 4
  call void @"??4A@@QEAAXP6AHH@Z@Z"(ptr %v100, ptr @"??$tf@H@@YAHH@Z")
  %t8 = load i32, ptr %v100, align 4
  %t9 = call i32 @"?check@@YAHHH@Z"(i32 %t8, i32 8)
  %t10 = load i32, ptr %v105, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v105, align 4
  call void @"??4A@@QEAAXP6AHH@Z@Z"(ptr %v100, ptr @"??$tf@H@@YAHH@Z")
  %t12 = load i32, ptr %v100, align 4
  %t13 = call i32 @"?check@@YAHHH@Z"(i32 %t12, i32 8)
  %t14 = load i32, ptr %v105, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v105, align 4
  call void @"??4A@@QEAAXP6AHH@Z@Z"(ptr %v100, ptr @"?fo@@YAHH@Z")
  %t16 = load i32, ptr %v100, align 4
  %t17 = call i32 @"?check@@YAHHH@Z"(i32 %t16, i32 6)
  %t18 = load i32, ptr %v105, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v105, align 4
  call void @"??4A@@QEAAXP6AHH@Z@Z"(ptr %v100, ptr @"?fo@@YAHH@Z")
  %t20 = load i32, ptr %v100, align 4
  %t21 = call i32 @"?check@@YAHHH@Z"(i32 %t20, i32 6)
  %t22 = load i32, ptr %v105, align 4
  %t23 = add nsw i32 %t22, %t21
  store i32 %t23, ptr %v105, align 4
  call void @"??4A@@QEAAXP6AHH@Z@Z"(ptr %v100, ptr @"?fm@@YAHH@Z")
  %t24 = load i32, ptr %v100, align 4
  %t25 = call i32 @"?check@@YAHHH@Z"(i32 %t24, i32 9)
  %t26 = load i32, ptr %v105, align 4
  %t27 = add nsw i32 %t26, %t25
  store i32 %t27, ptr %v105, align 4
  %t28 = call ptr @"??4B@@QEAAAEAU0@P6AHH@Z@Z"(ptr %v101, ptr @"??$tf@H@@YAHH@Z")
  %t29 = load i32, ptr %v101, align 4
  %t30 = call i32 @"?check@@YAHHH@Z"(i32 %t29, i32 8)
  %t31 = load i32, ptr %v105, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v105, align 4
  %t33 = call ptr @"??4B@@QEAAAEAU0@P6AHH@Z@Z"(ptr %v101, ptr @"?fo@@YAHH@Z")
  %t34 = load i32, ptr %v101, align 4
  %t35 = call i32 @"?check@@YAHHH@Z"(i32 %t34, i32 6)
  %t36 = load i32, ptr %v105, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v105, align 4
  %t38 = call ptr @"??4C@@QEAAAEAU0@A6AHH@Z@Z"(ptr %v102, ptr @"??$tf@H@@YAHH@Z")
  %t39 = load i32, ptr %v102, align 4
  %t40 = call i32 @"?check@@YAHHH@Z"(i32 %t39, i32 9)
  %t41 = load i32, ptr %v105, align 4
  %t42 = add nsw i32 %t41, %t40
  store i32 %t42, ptr %v105, align 4
  %t43 = call ptr @"??4C@@QEAAAEAU0@A6AHH@Z@Z"(ptr %v102, ptr @"?fo@@YAHH@Z")
  %t44 = load i32, ptr %v102, align 4
  %t45 = call i32 @"?check@@YAHHH@Z"(i32 %t44, i32 8)
  %t46 = load i32, ptr %v105, align 4
  %t47 = add nsw i32 %t46, %t45
  store i32 %t47, ptr %v105, align 4
  %t48 = call ptr @"??4C@@QEAAAEAU0@A6AHH@Z@Z"(ptr %v102, ptr @"?fm@@YAHH@Z")
  %t49 = load i32, ptr %v102, align 4
  %t50 = call i32 @"?check@@YAHHH@Z"(i32 %t49, i32 12)
  %t51 = load i32, ptr %v105, align 4
  %t52 = add nsw i32 %t51, %t50
  store i32 %t52, ptr %v105, align 4
  %t53 = call ptr @"??$?4F@D@@QEAAAEAU0@P6AFD@Z@Z"(ptr %v103, ptr @"?one@@YAFD@Z")
  %t54 = load i32, ptr %v103, align 4
  %t55 = call i32 @"?check@@YAHHH@Z"(i32 %t54, i32 2)
  %t56 = load i32, ptr %v105, align 4
  %t57 = add nsw i32 %t56, %t55
  store i32 %t57, ptr %v105, align 4
  %t58 = call ptr @"??4E@@QEAAAEAU0@P8M@@EAAHH@Z@Z"(ptr %v104, ptr @"?m@M@@QEAAHH@Z")
  %t59 = load i32, ptr %v104, align 4
  %t60 = call i32 @"?check@@YAHHH@Z"(i32 %t59, i32 9)
  %t61 = load i32, ptr %v105, align 4
  %t62 = add nsw i32 %t61, %t60
  store i32 %t62, ptr %v105, align 4
  %t63 = call ptr @"??4E@@QEAAAEAU0@P8M@@EAAHH@Z@Z"(ptr %v104, ptr @"??$tm@H@M@@QEAAHH@Z")
  %t64 = load i32, ptr %v104, align 4
  %t65 = call i32 @"?check@@YAHHH@Z"(i32 %t64, i32 14)
  %t66 = load i32, ptr %v105, align 4
  %t67 = add nsw i32 %t66, %t65
  store i32 %t67, ptr %v105, align 4
  %t68 = load i32, ptr %v105, align 4
  ret i32 %t68
}

define dso_local i32 @"?operated@@YAHXZ"() {
L0:
  %v107 = alloca [4 x i8], align 4
  %v108 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v107, i8 0, i64 4, i1 false)
  store i32 0, ptr %v108, align 4
  %t0 = call ptr @"??YA@@QEAAAEAU0@P6AHH@Z@Z"(ptr %v107, ptr @"??$tf@H@@YAHH@Z")
  %t1 = load i32, ptr %v107, align 4
  %t2 = call i32 @"?check@@YAHHH@Z"(i32 %t1, i32 8)
  %t3 = load i32, ptr %v108, align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr %v108, align 4
  %t5 = call ptr @"??YA@@QEAAAEAU0@P6AHH@Z@Z"(ptr %v107, ptr @"?fo@@YAHH@Z")
  %t6 = load i32, ptr %v107, align 4
  %t7 = call i32 @"?check@@YAHHH@Z"(i32 %t6, i32 14)
  %t8 = load i32, ptr %v108, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v108, align 4
  %t10 = call ptr @"??YA@@QEAAAEAU0@P6AHH@Z@Z"(ptr %v107, ptr @"?fo@@YAHH@Z")
  %t11 = load i32, ptr %v107, align 4
  %t12 = call i32 @"?check@@YAHHH@Z"(i32 %t11, i32 20)
  %t13 = load i32, ptr %v108, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v108, align 4
  %t15 = call i32 @"??AA@@QEAAHP6AHH@Z@Z"(ptr %v107, ptr @"??$tf@H@@YAHH@Z")
  %t16 = call i32 @"?check@@YAHHH@Z"(i32 %t15, i32 6)
  %t17 = call i32 @"??AA@@QEAAHP6AHH@Z@Z"(ptr %v107, ptr @"?fo@@YAHH@Z")
  %t18 = call i32 @"?check@@YAHHH@Z"(i32 %t17, i32 2)
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"??AA@@QEAAHP6AHH@Z@Z"(ptr %v107, ptr @"?fo@@YAHH@Z")
  %t21 = call i32 @"?check@@YAHHH@Z"(i32 %t20, i32 2)
  %t22 = add nsw i32 %t19, %t21
  %t23 = load i32, ptr %v108, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v108, align 4
  %t25 = call i32 @"??HA@@QEAAHP6AHH@Z@Z"(ptr %v107, ptr @"??$tf@H@@YAHH@Z")
  %t26 = call i32 @"?check@@YAHHH@Z"(i32 %t25, i32 7)
  %t27 = call i32 @"??HA@@QEAAHP6AHH@Z@Z"(ptr %v107, ptr @"?fo@@YAHH@Z")
  %t28 = call i32 @"?check@@YAHHH@Z"(i32 %t27, i32 4)
  %t29 = add nsw i32 %t26, %t28
  %t30 = call i32 @"??HA@@QEAAHP6AHH@Z@Z"(ptr %v107, ptr @"?fo@@YAHH@Z")
  %t31 = call i32 @"?check@@YAHHH@Z"(i32 %t30, i32 4)
  %t32 = add nsw i32 %t29, %t31
  %t33 = call i32 @"??HA@@QEAAHP6AHH@Z@Z"(ptr %v107, ptr @"??$tf@H@@YAHH@Z")
  %t34 = call i32 @"?check@@YAHHH@Z"(i32 %t33, i32 7)
  %t35 = add nsw i32 %t32, %t34
  %t36 = load i32, ptr %v108, align 4
  %t37 = add nsw i32 %t36, %t35
  store i32 %t37, ptr %v108, align 4
  %t38 = call ptr @"??6A@@QEAAAEAU0@A6AHH@Z@Z"(ptr %v107, ptr @"??$tf@H@@YAHH@Z")
  %t39 = load i32, ptr %v107, align 4
  %t40 = call i32 @"?check@@YAHHH@Z"(i32 %t39, i32 14)
  %t41 = load i32, ptr %v108, align 4
  %t42 = add nsw i32 %t41, %t40
  store i32 %t42, ptr %v108, align 4
  %t43 = call ptr @"??6A@@QEAAAEAU0@A6AHH@Z@Z"(ptr %v107, ptr @"?fo@@YAHH@Z")
  %t44 = load i32, ptr %v107, align 4
  %t45 = call i32 @"?check@@YAHHH@Z"(i32 %t44, i32 18)
  %t46 = load i32, ptr %v108, align 4
  %t47 = add nsw i32 %t46, %t45
  store i32 %t47, ptr %v108, align 4
  store i32 2, ptr %v107, align 4
  %t48 = call zeroext i1 @"??8A@@QEBA_NP6AHH@Z@Z"(ptr %v107, ptr @"?fo@@YAHH@Z")
  %t49 = zext i1 %t48 to i32
  %t50 = call i32 @"?check@@YAHHH@Z"(i32 %t49, i32 1)
  %t51 = call zeroext i1 @"??8A@@QEBA_NP6AHH@Z@Z"(ptr %v107, ptr @"??$tf@H@@YAHH@Z")
  %t52 = zext i1 %t51 to i32
  %t53 = call i32 @"?check@@YAHHH@Z"(i32 %t52, i32 0)
  %t54 = add nsw i32 %t50, %t53
  %t55 = call zeroext i1 @"??8A@@QEBA_NP6AHH@Z@Z"(ptr %v107, ptr @"?fo@@YAHH@Z")
  %t56 = xor i1 %t55, true
  %t57 = zext i1 %t56 to i32
  %t58 = call i32 @"?check@@YAHHH@Z"(i32 %t57, i32 0)
  %t59 = add nsw i32 %t54, %t58
  %t60 = load i32, ptr %v108, align 4
  %t61 = add nsw i32 %t60, %t59
  store i32 %t61, ptr %v108, align 4
  %t62 = load i32, ptr %v108, align 4
  ret i32 %t62
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?assigned@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?operated@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$tf@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v76 = alloca i32, align 4
  store i32 %a0, ptr %v76, align 4
  %t0 = load i32, ptr %v76, align 4
  %t1 = add nsw i32 %t0, 5
  ret i32 %t1
}

$"??$tf@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local void @"??4A@@QEAAXP6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = call i32 %t0(i32 3)
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  ret void
}

$"??4A@@QEAAXP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??4B@@QEAAAEAU0@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call i32 %t0(i32 3)
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4B@@QEAAAEAU0@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??4C@@QEAAAEAU0@A6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = call i32 %t0(i32 4)
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4C@@QEAAAEAU0@A6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4F@D@@QEAAAEAU0@P6AFD@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = trunc i64 2 to i32
  store i32 %t1, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?4F@D@@QEAAAEAU0@P6AFD@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@M@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v60, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v60, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?m@M@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??4E@@QEAAAEAU0@P8M@@EAAHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  %v74 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v72, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v74, i8 0, i64 4, i1 false)
  store i32 7, ptr %v74, align 4
  %t0 = load ptr, ptr %v72, align 8
  %t1 = call i32 %t0(ptr %v74, i32 2)
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4E@@QEAAAEAU0@P8M@@EAAHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$tm@H@M@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v65, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v65, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$tm@H@M@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??YA@@QEAAAEAU0@P6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = call i32 %t0(i32 3)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??YA@@QEAAAEAU0@P6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??AA@@QEAAHP6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = call i32 %t0(i32 1)
  ret i32 %t1
}

$"??AA@@QEAAHP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??HA@@QEAAHP6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = call i32 %t0(i32 2)
  ret i32 %t1
}

$"??HA@@QEAAHP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??6A@@QEAAAEAU0@A6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call i32 %t0(i32 9)
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??6A@@QEAAAEAU0@A6AHH@Z@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8A@@QEBA_NP6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = call i32 %t0(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8A@@QEBA_NP6AHH@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

