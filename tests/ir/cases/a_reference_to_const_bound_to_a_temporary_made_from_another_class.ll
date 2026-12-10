target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?dtors@@3HA" = dso_local global i32 0, align 4

@"?order@@3HA" = dso_local global i32 0, align 4

define dso_local i64 @"?pick@@YA?AU?$Ref@H@@AEBUTmp@@PEAU1@@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load ptr, ptr %v34, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t5, i64 8, i1 false)
  %t6 = load i64, ptr %m0, align 8
  ret i64 %t6
}

define dso_local void @"?make@@YA?AU?$Ptr@H@@PEAH@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = call ptr @"??0?$Ptr@H@@QEAA@PEAH@Z"(ptr %ret, ptr %t0)
  ret void
}

define dso_local i32 @"?a@@YAHPEAH@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v39 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  call void @"?make@@YA?AU?$Ptr@H@@PEAH@Z"(ptr sret([8 x i8]) align 8 %m0, ptr %t0)
  store ptr %m0, ptr %v41, align 8
  %t1 = load ptr, ptr %v41, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  call void @"??1?$Ptr@H@@QEAA@XZ"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?b@@YAHPEAU?$Ref@H@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v42 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = call ptr @"??$?0H@?$Ptr@H@@QEAA@AEBU?$Ref@H@@@Z"(ptr %m0, ptr %t3)
  store ptr %m0, ptr %v44, align 8
  %t5 = load ptr, ptr %v44, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr @"?dtors@@3HA", align 4
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t7, %t9
  call void @"??1?$Ptr@H@@QEAA@XZ"(ptr %m0)
  ret i32 %t10
}

define dso_local i32 @"?c@@YAHPEAU?$Ref@H@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v45 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  store i32 0, ptr %v47, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 0, ptr %m1, align 4
  %t0 = load ptr, ptr %v45, align 8
  %t1 = call i64 @"?pick@@YA?AU?$Ref@H@@AEBUTmp@@PEAU1@@Z"(ptr %m1, ptr %t0)
  store i64 %t1, ptr %m2, align 8
  %t2 = call ptr @"??$?0H@?$Ptr@H@@QEAA@AEBU?$Ref@H@@@Z"(ptr %m0, ptr %m2)
  store ptr %m0, ptr %v48, align 8
  call void @"??1Tmp@@QEAA@XZ"(ptr %m1)
  %t3 = load i32, ptr @"?order@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t4, 3
  store i32 %t5, ptr @"?order@@3HA", align 4
  %t6 = load ptr, ptr %v48, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %v47, align 4
  call void @"??1?$Ptr@H@@QEAA@XZ"(ptr %m0)
  %t9 = load i32, ptr %v47, align 4
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca i32, align 4
  %v51 = alloca [8 x i8], align 8
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  store i32 4, ptr %v50, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v51, i8 0, i64 8, i1 false)
  store ptr %v50, ptr %v51, align 8
  %t0 = call i32 @"?a@@YAHPEAH@Z"(ptr %v50)
  store i32 %t0, ptr %v52, align 4
  %t1 = call i32 @"?b@@YAHPEAU?$Ref@H@@@Z"(ptr %v51)
  store i32 %t1, ptr %v53, align 4
  %t2 = call i32 @"?c@@YAHPEAU?$Ref@H@@@Z"(ptr %v51)
  store i32 %t2, ptr %v54, align 4
  %t3 = load i32, ptr %v52, align 4
  %t4 = load i32, ptr %v53, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v54, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr @"?dtors@@3HA", align 4
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr @"?order@@3HA", align 4
  %t14 = mul nsw i32 %t13, 10000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0?$Ptr@H@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Ptr@H@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Ptr@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?dtors@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?dtors@@3HA", align 4
  %t2 = load i32, ptr @"?order@@3HA", align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?order@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Ptr@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@?$Ptr@H@@QEAA@AEBU?$Ref@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0H@?$Ptr@H@@QEAA@AEBU?$Ref@H@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Tmp@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?order@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?order@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Tmp@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

