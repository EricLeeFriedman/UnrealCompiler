target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca i32, align 4
  %v34 = alloca [12 x i8], align 4
  store i32 7, ptr %v33, align 4
  %t0 = call ptr @"??$?0AEAH@?$Arr@H$02@@QEAA@HAEAH@Z"(ptr %v34, i32 0, ptr %v33)
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %v34, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 2 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %v34, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t4, %t9
  %t11 = call i32 @"?run2@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  store i32 1, ptr %v46, align 4
  store i32 2, ptr %v47, align 4
  %t0 = call i32 @"??$sum_by_copy@HHH@@YAHHHH@Z"(i32 3, i32 4, i32 5)
  %t1 = call i32 @"??$bump@HH@@YAHAEAH0@Z"(ptr %v46, ptr %v47)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v46, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v49 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v49, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v29, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??$?0AEAH@?$Arr@H$02@@QEAA@HAEAH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  store ptr %a1, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v49, align 8
  store ptr %t1, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  %t3 = call ptr @"??$?0V<lambda_1>@?0???$?0AEAH@?$Arr@H$02@@QEAA@HAEAH@Z@@?$Arr@H$02@@QEAA@HHV<lambda_1>@?0???$?0AEAH@0@QEAA@HAEAH@Z@@Z"(ptr %t0, i32 0, i32 0, i64 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0AEAH@?$Arr@H$02@@QEAA@HAEAH@Z" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v49, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v50, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v51, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 0, %t1
  %t3 = load ptr, ptr %v50, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load ptr, ptr %v51, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$sum_by_copy@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  %v39 = alloca [12 x i8], align 4
  store i32 %a0, ptr %v49, align 4
  store i32 %a1, ptr %v50, align 4
  store i32 %a2, ptr %v51, align 4
  %t0 = load i32, ptr %v49, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v50, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v51, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v39, ptr align 4 %m0, i64 12, i1 false)
  %t5 = call i32 @"lambda.1"(ptr %v39)
  ret i32 %t5
}

$"??$sum_by_copy@HHH@@YAHHHH@Z" = comdat any

define internal void @"lambda.2"(ptr %closure) {
L0:
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v49, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v50, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v50, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$bump@HH@@YAHAEAH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v44 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v49, align 8
  store ptr %a1, ptr %v50, align 8
  %t0 = load ptr, ptr %v49, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v50, align 8
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v44, ptr align 8 %m0, i64 16, i1 false)
  call void @"lambda.2"(ptr %v44)
  %t3 = load ptr, ptr %v49, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 0, %t4
  %t6 = load ptr, ptr %v50, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

$"??$bump@HH@@YAHAEAH0@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?0???$?0AEAH@?$Arr@H$02@@QEAA@HAEAH@Z@@?$Arr@H$02@@QEAA@HHV<lambda_1>@?0???$?0AEAH@0@QEAA@HAEAH@Z@@Z"(ptr %this, i32 %a0, i32 %a1, i64 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  %v26 = alloca [8 x i8], align 8
  %v30 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  store i32 %a1, ptr %v25, align 4
  store i64 %a2, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %v30, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v30, align 4
  %t3 = icmp slt i32 %t2, 3
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v30, align 4
  %t5 = call i32 @"lambda.0"(ptr %v26, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %v30, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  store i32 %t5, ptr %t10, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v30, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v30, align 4
  br label %L1
L4:
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??$?0V<lambda_1>@?0???$?0AEAH@?$Arr@H$02@@QEAA@HAEAH@Z@@?$Arr@H$02@@QEAA@HHV<lambda_1>@?0???$?0AEAH@0@QEAA@HAEAH@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

