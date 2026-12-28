target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?one@@YAHAEBUQ@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v26 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v26, align 8
  store i32 0, ptr %v28, align 4
  %t0 = load ptr, ptr %v26, align 8
  %t1 = call ptr @"?begin@Q@@QEBAPEAHXZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@Q@@QEBAPEAHXZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v29, align 4
  %t8 = load i32, ptr %v28, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load i32, ptr %v29, align 4
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v28, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  %t14 = load i32, ptr %v28, align 4
  ret i32 %t14
}

define dso_local i32 @"?two@@YAHAEBUL@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v30 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  store i32 0, ptr %v32, align 4
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"?begin@L@@QEBAPEBUP@@XZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@L@@QEBAPEBUP@@XZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  store ptr %t6, ptr %v33, align 8
  %t7 = load ptr, ptr %v33, align 8
  store ptr %t7, ptr %v34, align 8
  %t8 = load ptr, ptr %v33, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  store ptr %t9, ptr %v35, align 8
  %t10 = load i32, ptr %v32, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load ptr, ptr %v34, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  store i32 %t14, ptr %v32, align 4
  br label %L3
L3:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  store ptr %t16, ptr %m0, align 8
  br label %L1
L4:
  %t17 = load i32, ptr %v32, align 4
  ret i32 %t17
}

define dso_local i32 @"?three@@YAHPEAUL@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v36 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v39 = alloca [8 x i8], align 4
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store i32 0, ptr %v38, align 4
  %t0 = load ptr, ptr %v36, align 8
  %t1 = call ptr @"?begin@L@@QEBAPEBUP@@XZ"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@L@@QEBAPEBUP@@XZ"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v39, ptr align 4 %t6, i64 8, i1 false)
  store ptr %v39, ptr %v40, align 8
  %t7 = getelementptr inbounds i8, ptr %v39, i64 4
  store ptr %t7, ptr %v41, align 8
  %t8 = load i32, ptr %v38, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load ptr, ptr %v41, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v38, align 4
  br label %L3
L3:
  %t13 = load ptr, ptr %m0, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 8
  store ptr %t14, ptr %m0, align 8
  br label %L1
L4:
  %t15 = load i32, ptr %v38, align 4
  ret i32 %t15
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [3 x i32], align 4
  %v44 = alloca [16 x i8], align 8
  %v45 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 12, i1 false)
  store i32 1, ptr %v43, align 4
  %t0 = getelementptr inbounds i8, ptr %v43, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v43, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v44, i8 0, i64 16, i1 false)
  store ptr %v43, ptr %v44, align 8
  %t2 = getelementptr inbounds i8, ptr %v44, i64 8
  store i32 3, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 8, i1 false)
  store i32 4, ptr %v45, align 4
  %t3 = getelementptr inbounds i8, ptr %v45, i64 4
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v45, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  store i32 6, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 7, ptr %t5, align 4
  %t6 = call i32 @"?one@@YAHAEBUQ@@@Z"(ptr %v44)
  %t7 = mul nsw i32 %t6, 10000
  %t8 = call i32 @"?two@@YAHAEBUL@@@Z"(ptr %v45)
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?three@@YAHPEAUL@@@Z"(ptr %v45)
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"?begin@Q@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@Q@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@Q@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 %t6
  ret ptr %t7
}

$"?end@Q@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@L@@QEBAPEBUP@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?begin@L@@QEBAPEBUP@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@L@@QEBAPEBUP@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"?end@L@@QEBAPEBUP@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

