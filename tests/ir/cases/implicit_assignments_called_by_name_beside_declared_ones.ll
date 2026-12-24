target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v71 = alloca [2 x i32], align 4
  %v72 = alloca [16 x i8], align 8
  %v73 = alloca [16 x i8], align 8
  %v74 = alloca [4 x i8], align 4
  %v75 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v71, i8 0, i64 8, i1 false)
  store i32 5, ptr %v71, align 4
  %t0 = getelementptr inbounds i8, ptr %v71, i64 4
  store i32 7, ptr %t0, align 4
  %t1 = call ptr @"??0?$OW@H@@QEAA@PEAHH@Z"(ptr %v72, ptr %v71, i32 2)
  %t2 = call ptr @"??0?$OW@H@@QEAA@XZ"(ptr %v73)
  %t3 = call ptr @"??4?$OW@H@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v73, ptr %v72)
  %t4 = call ptr @"??0Pl@@QEAA@XZ"(ptr %v74)
  %t5 = call ptr @"??0Pl@@QEAA@XZ"(ptr %m0)
  call void @"??$set@UPl@@@?$St@UPl@@@@QEAAXAEBUPl@@@Z"(ptr %v74, ptr %m0)
  store i32 4, ptr %m1, align 4
  call void @"??$set@H@?$St@UPl@@@@QEAAXAEBH@Z"(ptr %v74, ptr %m1)
  %t6 = call ptr @"??0Op@@QEAA@XZ"(ptr %v75)
  %t7 = call ptr @"??0Op@@QEAA@H@Z"(ptr %m2, i32 9)
  call void @"??$set@UOp@@@?$St@UOp@@@@QEAAXAEBUOp@@@Z"(ptr %v75, ptr %m2)
  %t8 = load ptr, ptr %v73, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v73, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t12, %t15
  %t17 = getelementptr inbounds i8, ptr %v72, i64 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = mul nsw i32 %t18, 100
  %t20 = add nsw i32 %t16, %t19
  %t21 = load i32, ptr %v74, align 4
  %t22 = add nsw i32 %t20, %t21
  %t23 = getelementptr inbounds i8, ptr %v75, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 1000
  %t26 = add nsw i32 %t22, %t25
  %t27 = load i32, ptr %v75, align 4
  %t28 = mul nsw i32 %t27, 100000
  %t29 = add nsw i32 %t26, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0?$OW@H@@QEAA@PEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  store i32 %a1, ptr %v35, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v35, align 4
  %t2 = load ptr, ptr %v34, align 8
  %t3 = call ptr @"??0?$MR@H@@QEAA@PEAHH@Z"(ptr %t0, ptr %t2, i32 %t1)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$OW@H@@QEAA@PEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$OW@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$MR@H@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$OW@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4?$OW@H@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v39, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t0, ptr align 8 %t1, i64 16, i1 false)
  %t2 = load ptr, ptr %v39, align 8
  %t3 = call ptr @"??0?$MR@H@@QEAA@XZ"(ptr %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4?$OW@H@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Pl@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Pl@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$set@UPl@@@?$St@UPl@@@@QEAAXAEBUPl@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v52, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t0, ptr align 4 %t1, i64 4, i1 false)
  ret void
}

$"??$set@UPl@@@?$St@UPl@@@@QEAAXAEBUPl@@@Z" = comdat any

define linkonce_odr dso_local void @"??$set@H@?$St@UPl@@@@QEAAXAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v52, align 8
  call void @"??4Pl@@QEAAXAEBH@Z"(ptr %t0, ptr %t1)
  ret void
}

$"??$set@H@?$St@UPl@@@@QEAAXAEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Op@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Op@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Op@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v60, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %v60, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Op@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$set@UOp@@@?$St@UOp@@@@QEAAXAEBUOp@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v52, align 8
  %t2 = call ptr @"??4Op@@QEAAAEAU0@AEBU0@@Z"(ptr %t0, ptr %t1)
  ret void
}

$"??$set@UOp@@@?$St@UOp@@@@QEAAXAEBUOp@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$MR@H@@QEAA@PEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  store i32 %a1, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v27, align 4
  %t2 = load ptr, ptr %v26, align 8
  %t3 = call ptr @"??0?$AR@$$CBH@@QEAA@PEBHH@Z"(ptr %t0, ptr %t2, i32 %t1)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$MR@H@@QEAA@PEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$MR@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$AR@$$CBH@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$MR@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??4Pl@@QEAAXAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  ret void
}

$"??4Pl@@QEAAXAEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Op@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t0, i64 8, i1 false)
  ret ptr %t1
}

$"??4Op@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$AR@$$CBH@@QEAA@PEBHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  store i32 %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v19, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$AR@$$CBH@@QEAA@PEBHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$AR@$$CBH@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$AR@$$CBH@@QEAA@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

