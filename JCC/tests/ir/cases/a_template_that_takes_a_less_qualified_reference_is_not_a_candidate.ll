target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHAEAU?$Set@H@@AEBU?$Arr@HH@@@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load ptr, ptr %v45, align 8
  %t2 = call ptr @"??$?0H@?$View@H@@QEAA@AEBU?$Arr@HH@@@Z"(ptr %m0, ptr %t1)
  call void @"?Append@?$Set@H@@QEAAXU?$View@H@@@Z"(ptr %t0, ptr %m0)
  %t3 = load ptr, ptr %v44, align 8
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?f2@@YAHAEAU?$Set@H@@AEAU?$Arr@HH@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load ptr, ptr %v48, align 8
  call void @"??$Append@H@?$Set@H@@QEAAX$$QEAU?$Arr@HH@@@Z"(ptr %t0, ptr %t1)
  %t2 = load ptr, ptr %v47, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca [20 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 4, i1 false)
  store i32 0, ptr %v51, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 16, i1 false)
  store i32 1, ptr %v52, align 4
  %t0 = getelementptr inbounds i8, ptr %v52, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v52, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v52, i64 12
  store i32 0, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v52, i64 16
  store i32 3, ptr %t3, align 4
  %t4 = call i32 @"?f1@@YAHAEAU?$Set@H@@AEBU?$Arr@HH@@@Z"(ptr %v51, ptr %v52)
  %t5 = mul nsw i32 %t4, 10000
  %t6 = call i32 @"?f2@@YAHAEAU?$Set@H@@AEAU?$Arr@HH@@@Z"(ptr %v51, ptr %v52)
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??$?0H@?$View@H@@QEAA@AEBU?$Arr@HH@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v28, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t3, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0H@?$View@H@@QEAA@AEBU?$Arr@HH@@@Z" = comdat any

define linkonce_odr dso_local void @"?Append@?$Set@H@@QEAAXU?$View@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  store i32 0, ptr %v42, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v42, align 4
  %t1 = load ptr, ptr %v36, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %v36, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load i32, ptr %v42, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t13, %t11
  store i32 %t14, ptr %t12, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v42, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v42, align 4
  br label %L1
L4:
  ret void
}

$"?Append@?$Set@H@@QEAAXU?$View@H@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Append@H@?$Set@H@@QEAAX$$QEAU?$Arr@HH@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1000
  store i32 %t2, ptr %t0, align 4
  store i32 0, ptr %v43, align 4
  br label %L1
L1:
  %t3 = load i32, ptr %v43, align 4
  %t4 = load ptr, ptr %v39, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp slt i32 %t3, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load ptr, ptr %v39, align 8
  %t9 = load i32, ptr %v43, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, %t13
  store i32 %t16, ptr %t14, align 4
  br label %L3
L3:
  %t17 = load i32, ptr %v43, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v43, align 4
  br label %L1
L4:
  ret void
}

$"??$Append@H@?$Set@H@@QEAAX$$QEAU?$Arr@HH@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

