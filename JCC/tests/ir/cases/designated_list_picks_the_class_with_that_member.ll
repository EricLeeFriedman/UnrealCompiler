target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pick@@YAHUVec@@@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?pick@@YAHUWithStructPayload@@@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 50
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [12 x i8], align 4
  %v39 = alloca [1 x i8], align 1
  %v40 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = call i32 @"??RWithStruct@@QEBAHUVec@@@Z"(ptr %v39, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 81, ptr %m1, align 4
  %t3 = call i32 @"??RWithUint@@QEBAH$$QEAUWithUintPayload@@@Z"(ptr %v40, ptr %m1)
  %t4 = add nsw i32 %t2, %t3
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 12, i1 false)
  store i32 4, ptr %m2, align 4
  %t5 = getelementptr inbounds i8, ptr %m2, i64 8
  store i32 7, ptr %t5, align 4
  %t6 = call i32 @"?pick@@YAHUVec@@@Z"(ptr %m2)
  %t7 = add nsw i32 %t4, %t6
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 12, i1 false)
  store i32 1, ptr %m3, align 4
  %t8 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %m3, i64 8
  store i32 3, ptr %t9, align 4
  %t10 = call i32 @"?pick@@YAHUWithStructPayload@@@Z"(ptr %m3)
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??RWithStruct@@QEBAHUVec@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  %t1 = load ptr, ptr %v24, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t1, i64 12, i1 false)
  %t2 = call i32 @"??RWithStruct@@QEBAH$$QEAUWithStructPayload@@@Z"(ptr %t0, ptr %m0)
  ret i32 %t2
}

$"??RWithStruct@@QEBAHUVec@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??RWithUint@@QEBAH$$QEAUWithUintPayload@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1000
  ret i32 %t2
}

$"??RWithUint@@QEBAH$$QEAUWithUintPayload@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??RWithStruct@@QEBAH$$QEAUWithStructPayload@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %v26, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t2, %t6
  %t8 = load ptr, ptr %v26, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

$"??RWithStruct@@QEBAH$$QEAUWithStructPayload@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

