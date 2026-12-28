target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v49 = alloca [3 x i32], align 4
  %v50 = alloca [12 x i8], align 4
  %v51 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 12, i1 false)
  store i32 3, ptr %v49, align 4
  %t0 = getelementptr inbounds i8, ptr %v49, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v49, i64 8
  store i32 5, ptr %t1, align 4
  %t2 = load i8, ptr %m0, align 1
  %t3 = call ptr @"??$?0$0A@$00$01@?$Extents@J$02@@QEAA@PEBHU?$Seq@$0A@$00$01@@@Z"(ptr %v50, ptr %v49, i8 %t2)
  %t4 = call i64 @"??$make@HH@@YA?AUPairs@@HH@Z"(i32 7, i32 8)
  store i64 %t4, ptr %v51, align 4
  %t5 = sext i32 0 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v50, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v50, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t8, %t13
  %t15 = sext i32 2 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %v50, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 100
  %t20 = add nsw i32 %t14, %t19
  %t21 = load i32, ptr %v51, align 4
  %t22 = mul nsw i32 %t21, 1000
  %t23 = add nsw i32 %t20, %t22
  %t24 = getelementptr inbounds i8, ptr %v51, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 10000
  %t27 = add nsw i32 %t23, %t26
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??$?0$0A@$00$01@?$Extents@J$02@@QEAA@PEBHU?$Seq@$0A@$00$01@@@Z"(ptr %this, ptr %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  store i8 %a1, ptr %v34, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  %t1 = load ptr, ptr %v33, align 8
  %t2 = mul i64 0, 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 2
  store i32 %t5, ptr %t0, align 4
  %t6 = getelementptr inbounds i8, ptr %t0, i64 4
  %t7 = load ptr, ptr %v33, align 8
  %t8 = mul i64 1, 4
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 2
  store i32 %t11, ptr %t6, align 4
  %t12 = getelementptr inbounds i8, ptr %t0, i64 8
  %t13 = load ptr, ptr %v33, align 8
  %t14 = mul i64 2, 4
  %t15 = getelementptr inbounds i8, ptr %t13, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 2
  store i32 %t17, ptr %t12, align 4
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = load ptr, ptr %this.addr, align 8
  ret ptr %t19
}

$"??$?0$0A@$00$01@?$Extents@J$02@@QEAA@PEBHU?$Seq@$0A@$00$01@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$make@HH@@YA?AUPairs@@HH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  store i32 %a1, ptr %v54, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v53, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v54, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i64, ptr %m0, align 4
  ret i64 %t3
}

$"??$make@HH@@YA?AUPairs@@HH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

