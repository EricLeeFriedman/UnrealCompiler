target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store i32 1, ptr %v30, align 4
  store i32 2, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v30, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v31, align 4
  store i32 %t2, ptr %t1, align 4
  call void @"?push@V@@QEAAX$$QEAU?$arr@H$01@@@Z"(ptr %v29, ptr %m0)
  %t3 = load i32, ptr %v29, align 4
  store i32 %t3, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  %t4 = load i32, ptr %v30, align 4
  store i32 %t4, ptr %m1, align 4
  %t5 = getelementptr inbounds i8, ptr %m1, i64 4
  %t6 = load i32, ptr %v31, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 7, ptr %t7, align 4
  call void @"?put@V@@QEAAXAEBU?$arr@H$02@@@Z"(ptr %v29, ptr %m1)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 3, ptr %m2, align 4
  call void @"?push@V@@QEAAX$$QEAU?$arr@H$01@@@Z"(ptr %v29, ptr %m2)
  %t8 = load i32, ptr %v32, align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = load i32, ptr %v29, align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define linkonce_odr dso_local void @"?push@V@@QEAAX$$QEAU?$arr@H$01@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v22, align 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t5, %t10
  %t12 = add nsw i32 %t11, 100
  %t13 = load ptr, ptr %this.addr, align 8
  store i32 %t12, ptr %t13, align 4
  ret void
}

$"?push@V@@QEAAX$$QEAU?$arr@H$01@@@Z" = comdat any

define linkonce_odr dso_local void @"?put@V@@QEAAXAEBU?$arr@H$02@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, %t4
  store i32 %t7, ptr %t5, align 4
  ret void
}

$"?put@V@@QEAAXAEBU?$arr@H$02@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

