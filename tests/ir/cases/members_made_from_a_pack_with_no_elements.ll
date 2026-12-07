target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca i32, align 4
  %v30 = alloca [8 x i8], align 8
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [8 x i8], align 8
  store i32 7, ptr %v29, align 4
  %t0 = call ptr @"??$?0$$V@?$Pair@UEmpty@@PEAH@@QEAA@H@Z"(ptr %v30, i32 0)
  %t1 = call ptr @"??$?0$$V@?$Pair@UEmpty@@J@@QEAA@H@Z"(ptr %v31, i32 0)
  %t2 = call ptr @"??$?0AEAH@?$Pair@UEmpty@@H@@QEAA@HAEAH@Z"(ptr %v32, i32 0, ptr %v29)
  %t3 = call ptr @"??$?0$$V@?$Pair@UEmpty@@N@@QEAA@H@Z"(ptr %v33, i32 0)
  %t4 = load ptr, ptr %v30, align 8
  %t5 = icmp eq ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t7 = load i32, ptr %v31, align 4
  %t8 = mul nsw i32 %t7, 2
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v32, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t9, %t11
  %t13 = load double, ptr %v33, align 8
  %t14 = fcmp oeq double %t13, 0x0000000000000000
  br i1 %t14, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t15 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

define linkonce_odr dso_local ptr @"??$?0$$V@?$Pair@UEmpty@@PEAH@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 1, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0$$V@?$Pair@UEmpty@@PEAH@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$$V@?$Pair@UEmpty@@J@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 1, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0$$V@?$Pair@UEmpty@@J@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAH@?$Pair@UEmpty@@H@@QEAA@HAEAH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  store ptr %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 1, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  %t3 = call ptr @"??$fwd@AEAH@@YAAEAHAEAH@Z"(ptr %t2)
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0AEAH@?$Pair@UEmpty@@H@@QEAA@HAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$$V@?$Pair@UEmpty@@N@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %t0, i8 0, i64 1, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  store double 0.0, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0$$V@?$Pair@UEmpty@@N@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@AEAH@@YAAEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$fwd@AEAH@@YAAEAHAEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

