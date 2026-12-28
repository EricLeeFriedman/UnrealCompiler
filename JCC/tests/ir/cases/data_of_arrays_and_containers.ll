target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?p1@@YAHAEAY03H@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  store ptr %t0, ptr %v47, align 8
  %t1 = load ptr, ptr %v47, align 8
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?p2@@YAHAEAY03$$CBE@Z"(ptr %a0) {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = call ptr @"??$data1@AEAY03$$CBE$0A@@@YA?A_PAEAY03$$CBE@Z"(ptr %t0)
  %t2 = load i8, ptr %t1, align 1
  %t3 = zext i8 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?p3@@YAHAEAY03$$CBE@Z"(ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = call ptr @"??$data@AEAY03$$CBE@@YAPEBEAEAY03$$CBE@Z"(ptr %t0)
  %t2 = sext i32 2 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = zext i8 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?p4@@YAHAEBUVec@@@Z"(ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = call ptr @"??$data@AEBUVec@@@@YAPEBHAEBUVec@@@Z"(ptr %t0)
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

define dso_local i32 @"?p5@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v57 = alloca [4 x i32], align 4
  %v58 = alloca [4 x i8], align 1
  %v59 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v57, i8 0, i64 16, i1 false)
  store i32 1, ptr %v57, align 4
  %t0 = getelementptr inbounds i8, ptr %v57, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v57, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v57, i64 12
  store i32 4, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %v58, i8 0, i64 4, i1 false)
  %t3 = trunc i32 5 to i8
  store i8 %t3, ptr %v58, align 1
  %t4 = getelementptr inbounds i8, ptr %v58, i64 1
  %t5 = trunc i32 6 to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = getelementptr inbounds i8, ptr %v58, i64 2
  %t7 = trunc i32 7 to i8
  store i8 %t7, ptr %t6, align 1
  %t8 = getelementptr inbounds i8, ptr %v58, i64 3
  %t9 = trunc i32 8 to i8
  store i8 %t9, ptr %t8, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 12, i1 false)
  store i32 9, ptr %v59, align 4
  %t10 = getelementptr inbounds i8, ptr %v59, i64 4
  store i32 10, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v59, i64 8
  store i32 11, ptr %t11, align 4
  %t12 = call i32 @"?p1@@YAHAEAY03H@Z"(ptr %v57)
  %t13 = call i32 @"?p2@@YAHAEAY03$$CBE@Z"(ptr %v58)
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"?p3@@YAHAEAY03$$CBE@Z"(ptr %v58)
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"?p4@@YAHAEBUVec@@@Z"(ptr %v59)
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"?p5@@YAHPEAH@Z"(ptr %v57)
  %t23 = add nsw i32 %t21, %t22
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??$data1@AEAY03$$CBE$0A@@@YA?A_PAEAY03$$CBE@Z"(ptr %a0) comdat {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  ret ptr %t0
}

$"??$data1@AEAY03$$CBE$0A@@@YA?A_PAEAY03$$CBE@Z" = comdat any

define linkonce_odr dso_local ptr @"??$data@AEAY03$$CBE@@YAPEBEAEAY03$$CBE@Z"(ptr %a0) comdat {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call ptr @"??$data1@AEAY03$$CBE$0A@@@YA?A_PAEAY03$$CBE@Z"(ptr %t0)
  ret ptr %t1
}

$"??$data@AEAY03$$CBE@@YAPEBEAEAY03$$CBE@Z" = comdat any

define linkonce_odr dso_local ptr @"??$data@AEBUVec@@@@YAPEBHAEBUVec@@@Z"(ptr %a0) comdat {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = call ptr @"??$data1@AEBUVec@@@@YAPEBHAEBUVec@@@Z"(ptr %t0)
  ret ptr %t1
}

$"??$data@AEBUVec@@@@YAPEBHAEBUVec@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$data1@AEBUVec@@@@YAPEBHAEBUVec@@@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = call ptr @"?data@Vec@@QEBAPEBHXZ"(ptr %t0)
  ret ptr %t1
}

$"??$data1@AEBUVec@@@@YAPEBHAEBUVec@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?data@Vec@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?data@Vec@@QEBAPEBHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

