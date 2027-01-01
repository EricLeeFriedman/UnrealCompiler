target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"?make@@YA?AUA@@H@Z"(i32 3)
  store i32 %t0, ptr %m1, align 4
  %t1 = call ptr @"??0B@@QEAA@$$QEAUA@@@Z"(ptr %m0, ptr %m1)
  %t2 = call i32 @"?one@@YAH$$QEAY00UB@@@Z"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  %t3 = call i32 @"?make@@YA?AUA@@H@Z"(i32 1)
  store i32 %t3, ptr %m3, align 4
  %t4 = load i32, ptr %m3, align 4
  %t5 = call ptr @"??0C@@QEAA@UA@@@Z"(ptr %m2, i32 %t4)
  %t6 = getelementptr inbounds i8, ptr %m2, i64 4
  %t7 = call i32 @"?make@@YA?AUA@@H@Z"(i32 2)
  store i32 %t7, ptr %m4, align 4
  %t8 = load i32, ptr %m4, align 4
  %t9 = call ptr @"??0C@@QEAA@UA@@@Z"(ptr %t6, i32 %t8)
  %t10 = call i32 @"?two@@YAHAEAY01$$CBUC@@@Z"(ptr %m2)
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t2, %t11
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  %t13 = call i32 @"?make@@YA?AUA@@H@Z"(i32 5)
  store i32 %t13, ptr %m6, align 4
  %t14 = call ptr @"??0B@@QEAA@$$QEAUA@@@Z"(ptr %m5, ptr %m6)
  %t15 = call i32 @"??$pick@UB@@@@YAH$$QEAY00UB@@@Z"(ptr %m5)
  %t16 = mul nsw i32 %t15, 10000
  %t17 = add nsw i32 %t12, %t16
  ret i32 %t17
}

define internal i32 @"?make@@YA?AUA@@H@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v24, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0B@@QEAA@$$QEAUA@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0B@@QEAA@$$QEAUA@@@Z" = comdat any

define internal i32 @"?one@@YAH$$QEAY00UB@@@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@UA@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  %t3 = add nsw i32 %t2, 100
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0C@@QEAA@UA@@@Z" = comdat any

define internal i32 @"?two@@YAHAEAY01$$CBUC@@@Z"(ptr %a0) {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %v28, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  ret i32 %t10
}

define internal i32 @"??$pick@UB@@@@YAH$$QEAY00UB@@@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

