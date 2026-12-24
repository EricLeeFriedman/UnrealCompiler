target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?two@@YAHQEAY0BA@$$CBE@Z"(ptr %a0) {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 16
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = zext i8 %t6 to i32
  ret i32 %t7
}

define dso_local i32 @"?rows@@YAHQEAY0BA@E@Z"(ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 16
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = sext i32 4 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = zext i8 %t6 to i32
  ret i32 %t7
}

define dso_local i32 @"?whole@@YAHPEAY0BA@E@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = sext i32 5 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = zext i8 %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"?plain@@YAHQEAH@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  ret i32 1
}

define dso_local i32 @"?bound@@YAHQEBH@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  ret i32 2
}

define dso_local i32 @"?inner@@YAHP6AHQEAE@Z@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  ret i32 3
}

define dso_local i32 @"?inner_int@@YAHP6AHQEBH@Z@Z"(ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  ret i32 4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v51 = alloca [2 x [16 x i8]], align 1
  %v52 = alloca [4 x i32], align 4
  %v53 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %v51, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v51, i8 0, i64 16, i1 false)
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v51, align 1
  %t1 = getelementptr inbounds i8, ptr %v51, i64 1
  %t2 = trunc i32 2 to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v51, i64 2
  %t4 = trunc i32 3 to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = getelementptr inbounds i8, ptr %v51, i64 3
  %t6 = trunc i32 4 to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v51, i64 4
  %t8 = trunc i32 5 to i8
  store i8 %t8, ptr %t7, align 1
  %t9 = getelementptr inbounds i8, ptr %v51, i64 5
  %t10 = trunc i32 6 to i8
  store i8 %t10, ptr %t9, align 1
  %t11 = getelementptr inbounds i8, ptr %v51, i64 16
  call void @llvm.memset.p0.i64(ptr align 1 %t11, i8 0, i64 16, i1 false)
  %t12 = trunc i32 7 to i8
  store i8 %t12, ptr %t11, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 16, i1 false)
  store i32 8, ptr %v52, align 4
  %t13 = getelementptr inbounds i8, ptr %v52, i64 4
  store i32 9, ptr %t13, align 4
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 16
  %t16 = getelementptr inbounds i8, ptr %v51, i64 %t15
  %t17 = call i32 @"?w@Out@@QEAAHQEBE@Z"(ptr %v53, ptr %t16)
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 16
  %t20 = getelementptr inbounds i8, ptr %v51, i64 %t19
  %t21 = call i32 @"?w2@Out@@QEAAHQEAE@Z"(ptr %v53, ptr %t20)
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t17, %t22
  %t24 = sext i32 0 to i64
  %t25 = mul i64 %t24, 16
  %t26 = getelementptr inbounds i8, ptr %v51, i64 %t25
  %t27 = call i32 @"?w3@Out@@QEAAHQEBE@Z"(ptr %v53, ptr %t26)
  %t28 = mul nsw i32 %t27, 100
  %t29 = add nsw i32 %t23, %t28
  %t30 = sext i32 0 to i64
  %t31 = mul i64 %t30, 16
  %t32 = getelementptr inbounds i8, ptr %v51, i64 %t31
  %t33 = call i32 @"?w5@Out@@QEAAHAEAY0BA@$$CBE@Z"(ptr %v53, ptr %t32)
  %t34 = mul nsw i32 %t33, 1000
  %t35 = add nsw i32 %t29, %t34
  %t36 = call i32 @"?two@@YAHQEAY0BA@$$CBE@Z"(ptr %v51)
  %t37 = mul nsw i32 %t36, 10000
  %t38 = add nsw i32 %t35, %t37
  %t39 = call i32 @"?rows@@YAHQEAY0BA@E@Z"(ptr %v51)
  %t40 = mul nsw i32 %t39, 100000
  %t41 = add nsw i32 %t38, %t40
  %t42 = call i32 @"?whole@@YAHPEAY0BA@E@Z"(ptr %v51)
  %t43 = mul nsw i32 %t42, 1000000
  %t44 = add nsw i32 %t41, %t43
  %t45 = call i32 @"?plain@@YAHQEAH@Z"(ptr %v52)
  %t46 = add nsw i32 %t44, %t45
  %t47 = call i32 @"?bound@@YAHQEBH@Z"(ptr %v52)
  %t48 = add nsw i32 %t46, %t47
  %t49 = call i32 @"?inner@@YAHP6AHQEAE@Z@Z"(ptr null)
  %t50 = add nsw i32 %t48, %t49
  %t51 = call i32 @"?inner_int@@YAHP6AHQEBH@Z@Z"(ptr null)
  %t52 = add nsw i32 %t50, %t51
  %t53 = call i32 @"??$member@UT4@@@@YAHQEAH@Z"(ptr %v52)
  %t54 = add nsw i32 %t52, %t53
  %t55 = call i32 @"??$given@$$BY03H@@YAHQEAH@Z"(ptr %v52)
  %t56 = add nsw i32 %t54, %t55
  ret i32 %t56
}

define linkonce_odr dso_local i32 @"?w@Out@@QEAAHQEBE@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = zext i8 %t3 to i32
  ret i32 %t4
}

$"?w@Out@@QEAAHQEBE@Z" = comdat any

define linkonce_odr dso_local i32 @"?w2@Out@@QEAAHQEAE@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %v17, align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = zext i8 %t3 to i32
  ret i32 %t4
}

$"?w2@Out@@QEAAHQEAE@Z" = comdat any

define linkonce_odr dso_local i32 @"?w3@Out@@QEAAHQEBE@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = sext i32 2 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = zext i8 %t3 to i32
  ret i32 %t4
}

$"?w3@Out@@QEAAHQEBE@Z" = comdat any

define linkonce_odr dso_local i32 @"?w5@Out@@QEAAHAEAY0BA@$$CBE@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = sext i32 3 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = zext i8 %t3 to i32
  ret i32 %t4
}

$"?w5@Out@@QEAAHAEAY0BA@$$CBE@Z" = comdat any

define linkonce_odr dso_local i32 @"??$member@UT4@@@@YAHQEAH@Z"(ptr %a0) comdat {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$member@UT4@@@@YAHQEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$given@$$BY03H@@YAHQEAH@Z"(ptr %a0) comdat {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$given@$$BY03H@@YAHQEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

